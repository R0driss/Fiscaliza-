"""FiscalizaÊ — CRUD de pagamentos, para execução local com Panel."""
import os
from datetime import date
from pathlib import Path
from decimal import Decimal, InvalidOperation

import pandas as pd
import panel as pn
from psycopg2 import errorcodes
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL
from sqlalchemy.exc import SQLAlchemyError

pn.extension('tabulator', sizing_mode='stretch_width')

VERDE_ESCURO = "#123B36"
VERDE_MENU = "#194C43"
VERDE = "#327564"
VERDE_CLARO = "#D1E7DF"
FUNDO = "#F5F7F9"
BRANCO = "#FFFFFF"
BORDA = "#E2E8F0"
TEXTO = "#1E293B"

# Estilos locais: os widgets Bokeh usam Shadow DOM.
CSS_CAMPOS = """
:host { font-family: Arial, sans-serif; color: #1E293B; }
.bk-input-group { gap: 5px; }
.bk-input-group label, label { font-family: Arial, sans-serif; font-weight: 600; color: #1E293B; font-size: 13px; }
.bk-input, input:not([type=checkbox]), select { font-family: Arial, sans-serif; color: #1E293B; min-height: 42px; border: 1px solid #E2E8F0; border-radius: 8px; background: #FFFFFF; }
.bk-input:focus, input:focus, select:focus { border-color: #327564; outline: 2px solid #D1E7DF; }
"""

def estilo_botao(fundo, texto=BRANCO, borda=None):
    return f"""
    :host {{ font-family: Arial, sans-serif; }}
    .bk-btn, button {{ background: {fundo} !important; color: {texto} !important;
        border: 1px solid {borda or fundo} !important; border-radius: 8px !important;
        min-height: 45px; font: 600 13px Arial, sans-serif; transition: filter .15s; }}
    .bk-btn:hover, button:hover {{ filter: brightness(.94); }}
    .bk-btn:focus-visible, button:focus-visible {{ outline: 3px solid #D1E7DF; }}
    .bk-btn:disabled, button:disabled {{ opacity: .5; cursor: not-allowed; }}
    """

CSS_TABELA = """
:host { font-family: Arial, sans-serif; }
.tabulator { font: 13px Arial, sans-serif; border: 1px solid #E2E8F0; border-radius: 9px; overflow: hidden; color: #1E293B; }
.tabulator .tabulator-header, .tabulator .tabulator-header .tabulator-col { background: #194C43 !important; color: #FFFFFF !important; border-color: #327564; }
.tabulator .tabulator-header .tabulator-col .tabulator-col-content { padding: 12px 10px; }
.tabulator .tabulator-row .tabulator-cell { padding: 10px; border-right: none; }
.tabulator .tabulator-row { background: #FFFFFF; border-bottom: 1px solid #E2E8F0; }
.tabulator .tabulator-row.tabulator-row-even { background: #F5F7F9; }
.tabulator .tabulator-row:hover { background: #D1E7DF !important; }
.tabulator .tabulator-footer { background: #FFFFFF; border-color: #E2E8F0; color: #1E293B; }
.tabulator .tabulator-footer .tabulator-page.active { background: #327564; color: #FFFFFF; }
"""

def dinheiro(valor):
    valor = Decimal(str(valor))
    return 'R$ ' + f'{valor:,.2f}'.translate(str.maketrans(',.', '.,'))


def moeda_formatador():
    return {'type': 'money', 'decimal': ',', 'thousand': '.', 'symbol': 'R$ ', 'precision': 2}


# SQLAlchemy utiliza psycopg2 como driver PostgreSQL.
url = URL.create(
    'postgresql+psycopg2',
    username=os.getenv('FISCALIZA_DB_USER', 'fiscaliza_app'),
    password=os.environ['FISCALIZA_DB_PASSWORD'],
    host=os.getenv('FISCALIZA_DB_HOST', 'localhost'),
    port=int(os.getenv('FISCALIZA_DB_PORT', '5432')),
    database=os.getenv('FISCALIZA_DB_NAME', 'fiscaliza'),
)
engine = create_engine(url, pool_pre_ping=True, connect_args={"connect_timeout": 5})

# SELECTs com JOIN e uma view já definida nos scripts do projeto.
SQL_LISTAR = '''
SELECT p.id_pagamento, o.nome AS obra, p.data_pagamento,
       p.valor_pago, p.id_obra
FROM pagamento p JOIN obra_publica o ON o.id_obra = p.id_obra
ORDER BY p.id_pagamento
'''
SQL_FINANCEIRO = '''
SELECT id_obra, nome_obra, valor_total_contratado, total_pago,
       saldo_restante, percentual_financeiro
FROM vw_relatorio_financeiro ORDER BY id_obra
'''
SQL_INSERIR = '''
INSERT INTO pagamento (data_pagamento, valor_pago, id_obra)
VALUES (:data, :valor, :obra) RETURNING id_pagamento
'''
SQL_EDITAR = '''
UPDATE pagamento SET data_pagamento = :data, valor_pago = :valor,
    id_obra = :obra WHERE id_pagamento = :id AND id_obra = :obra_origem RETURNING id_pagamento
'''
SQL_EXCLUIR = '''
DELETE FROM pagamento WHERE id_pagamento = :id AND id_obra = :obra_origem RETURNING id_pagamento
'''


def consultar(sql):
    with engine.connect() as conexao:
        return pd.read_sql_query(text(sql), conexao, coerce_float=False)


def executar(sql, parametros):
    # Confirma a transação em caso de sucesso; rollback em caso de exceção.
    with engine.begin() as conexao:
        return conexao.execute(text(sql), parametros).scalar_one_or_none()


# Componentes gráficos. Os IDs continuam separados dos campos editáveis.
obra = pn.widgets.Select(name='Obra pública *', options={'Selecione uma obra': None}, stylesheets=[CSS_CAMPOS])
data_pagamento = pn.widgets.DatePicker(name='Data do pagamento *', value=date.today(), stylesheets=[CSS_CAMPOS])
valor_pago = pn.widgets.TextInput(name='Valor pago (R$) *', placeholder='Ex.: 1000,00', stylesheets=[CSS_CAMPOS])
obra_edicao = pn.widgets.Select(name='Selecione a obra pública', options={'Selecione uma obra': None}, stylesheets=[CSS_CAMPOS])
registro = pn.widgets.Select(name='Pagamento para editar ou excluir', options={'Selecione primeiro uma obra': None}, disabled=True, stylesheets=[CSS_CAMPOS])
confirmar = pn.widgets.Checkbox(name='Confirmo a exclusão do pagamento', stylesheets=[CSS_CAMPOS])


def botao(nome, fundo=VERDE, cor=BRANCO, tipo='primary', borda=None):
    return pn.widgets.Button(name=nome, button_type=tipo, height=45,
                             stylesheets=[estilo_botao(fundo, cor, borda)])


inserir = botao('Inserir pagamento')
carregar = botao('Carregar dados', BRANCO, VERDE_ESCURO, 'default', BORDA)
editar = botao('Salvar alterações', VERDE_MENU)
excluir = botao('Excluir pagamento', '#B42318', tipo='danger')
atualizar = botao('Atualizar consultas', BRANCO, VERDE_ESCURO, 'default', BORDA)
limpar = botao('Limpar formulário', BRANCO, VERDE_ESCURO, 'default', BORDA)
mensagem = pn.pane.Alert('', alert_type='info', visible=False, margin=0)
status = pn.pane.HTML('Aguardando conexão', margin=0, styles={'color': BRANCO, 'font-family': 'Arial, sans-serif', 'font-size': '12px'})
modo = pn.pane.HTML('Modo: novo pagamento', margin=0, styles={'font-size': '13px', 'color': VERDE})
obra_consulta = pn.widgets.Select(name='Selecione a obra pública', options={'Selecione uma obra': None}, stylesheets=[CSS_CAMPOS])
busca = pn.widgets.TextInput(name='Buscar pagamento nesta obra', placeholder='Digite o ID do pagamento...', stylesheets=[CSS_CAMPOS])
contador = pn.pane.HTML('Nenhum registro carregado', margin=0, styles={'color': '#64748B', 'font-size': '13px'})

COLUNAS_P = ['id_pagamento', 'obra', 'data_pagamento', 'valor_pago', 'id_obra']
COLUNAS_F = ['id_obra', 'nome_obra', 'valor_total_contratado', 'total_pago', 'saldo_restante', 'percentual_financeiro']
lista = pn.widgets.Tabulator(pd.DataFrame(columns=COLUNAS_P), disabled=True, show_index=False,
                             height=390, pagination='local', page_size=8, theme='simple',
                             hidden_columns=['id_obra'],
                             titles={'id_pagamento':'ID', 'obra':'Obra pública', 'data_pagamento':'Data', 'valor_pago':'Valor pago'},
                             formatters={'valor_pago': moeda_formatador()}, stylesheets=[CSS_TABELA])
financeiro = pn.widgets.Tabulator(pd.DataFrame(columns=COLUNAS_F), disabled=True, show_index=False,
                                  height=375, pagination='local', page_size=8, theme='simple',
                                  titles={'id_obra':'ID', 'nome_obra':'Obra pública', 'valor_total_contratado':'Contratado',
                                          'total_pago':'Total pago', 'saldo_restante':'Saldo restante', 'percentual_financeiro':'Execução financeira (%)'},
                                  formatters={c: moeda_formatador() for c in ['valor_total_contratado', 'total_pago', 'saldo_restante']},
                                  stylesheets=[CSS_TABELA])
carregado = {'id': None}
cache = {'pagamentos': pd.DataFrame(columns=COLUNAS_P),
         'resumo': pd.DataFrame(columns=COLUNAS_F)}
metricas = {nome: pn.pane.HTML('—', margin=0, styles={'font-size': '25px', 'font-weight': '700', 'color': VERDE_ESCURO})
            for nome in ('obras', 'pagamentos', 'contratado', 'pago', 'saldo')}
progresso = pn.pane.HTML('Aguardando dados financeiros.', margin=0)
metricas_obra = {nome: pn.pane.HTML('—', margin=0, styles={'font-size': '25px', 'font-weight': '700', 'color': VERDE_ESCURO})
                 for nome in ('pagamentos', 'contratado', 'pago', 'saldo')}
progresso_obra = pn.pane.HTML('Selecione uma obra para consultar a execução financeira.', margin=0)


def pagamentos_da_obra():
    dados = cache['pagamentos']
    if obra_consulta.value is None:
        return dados.iloc[0:0]
    return dados.loc[dados['id_obra'] == obra_consulta.value]


def filtrar_pagamentos(event=None):
    dados = pagamentos_da_obra()
    total = len(dados)
    termo = busca.value.strip().casefold()
    if termo:
        mascara = dados['id_pagamento'].astype(str).str.casefold().str.contains(termo, regex=False)
        dados = dados.loc[mascara]
    lista.value = dados.reset_index(drop=True)
    contador.object = (f'{len(dados)} de {total} pagamentos desta obra'
                       if obra_consulta.value is not None else 'Selecione uma obra')


def atualizar_indicadores_obra(event=None):
    resumo = cache['resumo']
    dados = resumo.loc[resumo['id_obra'] == obra_consulta.value]
    if obra_consulta.value is None or dados.empty:
        for componente in metricas_obra.values():
            componente.object = '—'
        progresso_obra.object = 'Selecione uma obra para consultar a execução financeira.'
    else:
        linha = dados.iloc[0]
        contratado = Decimal(str(linha['valor_total_contratado']))
        pago = Decimal(str(linha['total_pago']))
        saldo = Decimal(str(linha['saldo_restante']))
        metricas_obra['pagamentos'].object = str(len(pagamentos_da_obra()))
        metricas_obra['contratado'].object = dinheiro(contratado)
        metricas_obra['pago'].object = dinheiro(pago)
        metricas_obra['saldo'].object = dinheiro(saldo)
        percentual = pago * 100 / contratado if contratado else None
        largura = max(0, min(100, float(percentual))) if percentual is not None else 0
        rotulo = f'{percentual:.1f}%'.replace('.', ',') if percentual is not None else 'Sem valor contratado'
        progresso_obra.object = f"""<div style="display:flex;justify-content:space-between;gap:10px;font:600 14px Arial;color:#123B36;margin-bottom:9px">
           <span>Execução financeira da obra</span><span>{rotulo}</span></div>
           <div role="progressbar" aria-label="Execução financeira da obra" aria-valuenow="{largura:.1f}" aria-valuemin="0" aria-valuemax="100" style="height:10px;background:#D1E7DF;border-radius:20px;overflow:hidden">
           <div style="width:{largura:.2f}%;height:100%;background:#327564;border-radius:20px"></div></div>
           <div style="font:12px Arial;color:#64748B;margin-top:8px">Total pago em relação ao valor contratado da obra selecionada.</div>"""
    filtrar_pagamentos()


def trocar_obra_consulta(event):
    busca.value = ''
    atualizar_indicadores_obra()


def atualizar_indicadores(pagamentos, resumo):
    contratado = sum((Decimal(str(v)) for v in resumo['valor_total_contratado']), Decimal(0))
    pago = sum((Decimal(str(v)) for v in resumo['total_pago']), Decimal(0))
    saldo = contratado - pago
    metricas['obras'].object = str(len(resumo))
    metricas['pagamentos'].object = str(len(pagamentos))
    metricas['contratado'].object = dinheiro(contratado)
    metricas['pago'].object = dinheiro(pago)
    metricas['saldo'].object = dinheiro(saldo)
    percentual = pago * 100 / contratado if contratado else None
    largura = max(0, min(100, float(percentual))) if percentual is not None else 0
    rotulo = f'{percentual:.1f}%'.replace('.', ',') if percentual is not None else 'Sem valor contratado'
    progresso.object = f"""<div style="display:flex;justify-content:space-between;gap:10px;font:600 14px Arial;color:#123B36;margin-bottom:9px">
       <span>Execução financeira global</span><span>{rotulo}</span></div>
       <div role="progressbar" aria-label="Execução financeira global" aria-valuenow="{largura:.1f}" aria-valuemin="0" aria-valuemax="100" style="height:10px;background:#D1E7DF;border-radius:20px;overflow:hidden">
       <div style="width:{largura:.2f}%;height:100%;background:#327564;border-radius:20px"></div></div>
       <div style="font:12px Arial;color:#64748B;margin-top:8px">Total pago em relação ao valor contratado de todas as obras.</div>"""


def avisar(msg, tipo='success'):
    mensagem.object = msg
    mensagem.alert_type = tipo
    mensagem.visible = True


def tratar_erro(exc):
    if isinstance(exc, ValueError):
        avisar(str(exc), 'warning')
        return
    codigo = getattr(getattr(exc, 'orig', None), 'pgcode', None)
    erros = {
        errorcodes.FOREIGN_KEY_VIOLATION: 'A operação viola uma chave estrangeira.',
        errorcodes.NOT_NULL_VIOLATION: 'Preencha todos os campos obrigatórios.',
        errorcodes.CHECK_VIOLATION: 'O valor viola uma restrição CHECK.',
        errorcodes.UNIQUE_VIOLATION: 'O registro viola uma restrição de unicidade.',
        'P0001': 'Operação ultrapassa limite contratado para a obra.',
        '22003': 'Valor numérico fora do limite permitido.',
    }
    avisar(erros.get(codigo, 'Erro de banco de dados. Verifique a conexão, a senha, as permissões e os scripts SQL.'), 'danger')


def atualizar_opcoes_edicao(preservar=True):
    # Este filtro é independente da obra do formulário e da consulta financeira.
    anterior = registro.value if preservar else None
    dados = cache['pagamentos']
    id_obra = obra_edicao.value
    if id_obra is None:
        opcoes = {'Selecione primeiro uma obra': None}
    else:
        dados = dados.loc[dados['id_obra'] == id_obra]
        if dados.empty:
            opcoes = {'Nenhum pagamento cadastrado nesta obra': None}
        else:
            opcoes = {'Selecione um pagamento': None}
            opcoes.update({
                f'#{r.id_pagamento} — {r.data_pagamento} — {dinheiro(r.valor_pago)}': int(r.id_pagamento)
                for r in dados.itertuples(index=False)
            })
    registro.options = opcoes
    registro.value = anterior if anterior in opcoes.values() else None
    registro.disabled = len(opcoes) == 1


def trocar_obra_edicao(event):
    # Não reutiliza uma seleção ou confirmação de outra obra.
    registro.value = None
    confirmar.value = False
    atualizar_opcoes_edicao(preservar=False)


def atualizar_tabelas():
    obras = consultar('SELECT id_obra, nome FROM obra_publica ORDER BY id_obra')
    pagamentos = consultar(SQL_LISTAR)
    resumo = consultar(SQL_FINANCEIRO)

    obra_anterior = obra.value
    op_obras = {'Selecione uma obra': None}
    op_obras.update({f'{r.id_obra} — {r.nome}': int(r.id_obra)
                     for r in obras.itertuples(index=False)})
    obra.options = op_obras
    obra.value = obra_anterior if obra_anterior in op_obras.values() else None

    # Exibição de datas como texto; o banco continua usando DATE.
    pagamentos['data_pagamento'] = pagamentos['data_pagamento'].astype(str)
    atualizar_indicadores(pagamentos, resumo)
    # Mantém os valores Decimal da view para os cards da obra selecionada.
    cache['resumo'] = resumo.copy()
    # Tabulator recebe números nativos; cálculos dos cards preservam Decimal.
    pagamentos['valor_pago'] = pd.to_numeric(pagamentos['valor_pago'])
    for coluna in ('valor_total_contratado', 'total_pago', 'saldo_restante', 'percentual_financeiro'):
        resumo[coluna] = pd.to_numeric(resumo[coluna])
    cache['pagamentos'] = pagamentos
    obra_edicao_anterior = obra_edicao.value
    obra_edicao.options = op_obras.copy()
    obra_edicao.value = (obra_edicao_anterior if obra_edicao_anterior in op_obras.values() else None)
    atualizar_opcoes_edicao()
    # A seleção da consulta é independente do formulário CRUD.
    obra_consulta_anterior = obra_consulta.value
    op_consulta = {rotulo: id_obra for rotulo, id_obra in op_obras.items() if id_obra is not None}
    if not op_consulta:
        op_consulta = {'Nenhuma obra cadastrada': None}
    obra_consulta.options = op_consulta
    obra_consulta.value = (obra_consulta_anterior if obra_consulta_anterior in op_consulta.values()
                          else next(iter(op_consulta.values())))
    atualizar_indicadores_obra()
    financeiro.value = resumo
    status.object = '<span style="display:inline-block;width:8px;height:8px;border-radius:50%;background:#D1E7DF;margin-right:6px"></span> PostgreSQL conectado' 


def dados_formulario():
    if obra.value is None or data_pagamento.value is None or not valor_pago.value.strip():
        raise ValueError('Informe a obra, a data e o valor do pagamento.')
    entrada = valor_pago.value.strip().replace(',', '.')
    try:
        valor = Decimal(entrada)
        if not valor.is_finite() or valor < 0 or valor > Decimal('9999999999999.99'):
            raise ValueError('Informe um valor entre zero e 9999999999999,99.')
        if valor != valor.quantize(Decimal('0.01')):
            raise ValueError('Use no máximo duas casas decimais.')
    except InvalidOperation as exc:
        raise ValueError('Informe um valor numérico válido, sem separador de milhares.') from exc
    return {'data': data_pagamento.value, 'valor': valor, 'obra': obra.value}


def limpar_formulario(event=None):
    obra.value = None
    data_pagamento.value = date.today()
    valor_pago.value = ''
    registro.value = None
    confirmar.value = False
    carregado['id'] = None
    modo.object = 'Modo: novo pagamento'


def apos_mutacao(msg):
    limpar_formulario()
    try:
        atualizar_tabelas()
        avisar(msg)
    except SQLAlchemyError:
        status.object = 'Consultas desatualizadas'
        avisar(msg + ' O banco foi alterado, mas a consulta não foi atualizada. Use Atualizar consultas.', 'warning')


def inserir_pagamento(event):
    try:
        if carregado['id'] is not None or registro.value is not None:
            raise ValueError('Limpe o formulário antes de inserir um novo pagamento.')
        novo = executar(SQL_INSERIR, dados_formulario())
    except (ValueError, SQLAlchemyError) as exc:
        tratar_erro(exc)
        return
    apos_mutacao(f'Pagamento #{novo} cadastrado com sucesso!')


def carregar_pagamento(event):
    try:
        if obra_edicao.value is None or registro.value is None:
            raise ValueError('Selecione a obra e o pagamento que deseja editar.')
        with engine.connect() as conexao:
            linha = conexao.execute(text('''SELECT id_pagamento, id_obra,
                data_pagamento, valor_pago FROM pagamento WHERE id_pagamento = :id AND id_obra = :obra_origem'''),
                {'id': registro.value, 'obra_origem': obra_edicao.value}).mappings().one_or_none()
        if linha is None:
            raise ValueError('Pagamento não encontrado. Atualize as consultas.')
        if linha['id_obra'] not in obra.options.values():
            atualizar_tabelas()
        obra.value = linha['id_obra']
        data_pagamento.value = linha['data_pagamento']
        valor_pago.value = str(linha['valor_pago'])
        carregado['id'] = linha['id_pagamento']
        confirmar.value = False
        modo.object = f'Modo: editando pagamento #{carregado["id"]}'
        avisar(f'Pagamento #{carregado["id"]} carregado. Edite os campos e salve.', 'info')
    except (ValueError, SQLAlchemyError) as exc:
        tratar_erro(exc)


def editar_pagamento(event):
    try:
        if carregado['id'] is None or registro.value != carregado['id']:
            raise ValueError('Selecione e carregue o pagamento antes de editar.')
        parametros = dados_formulario()
        parametros['id'] = carregado['id']
        parametros['obra_origem'] = obra_edicao.value
        alterado = executar(SQL_EDITAR, parametros)
        if alterado is None:
            raise ValueError('Pagamento não encontrado. Atualize as consultas.')
    except (ValueError, SQLAlchemyError) as exc:
        tratar_erro(exc)
        return
    apos_mutacao(f'Pagamento #{alterado} atualizado com sucesso!')


def excluir_pagamento(event):
    try:
        if obra_edicao.value is None or registro.value is None or not confirmar.value:
            raise ValueError('Selecione a obra, o pagamento e marque a confirmação de exclusão.')
        removido = executar(SQL_EXCLUIR, {'id': registro.value, 'obra_origem': obra_edicao.value})
        if removido is None:
            raise ValueError('Pagamento não encontrado. Atualize as consultas.')
    except (ValueError, SQLAlchemyError) as exc:
        tratar_erro(exc)
        return
    apos_mutacao(f'Pagamento #{removido} excluído com sucesso!')


def atualizar_consultas(event=None):
    try:
        atualizar_tabelas()
        if event is not None:
            avisar('Consultas atualizadas com sucesso.', 'info')
    except SQLAlchemyError as exc:
        status.object = 'Não foi possível consultar o banco'
        tratar_erro(exc)


def trocar_registro(event):
    confirmar.value = False
    if event.new != carregado['id']:
        # Descartar os campos carregados evita reutilizá-los por engano.
        if carregado['id'] is not None:
            obra.value = None
            data_pagamento.value = date.today()
            valor_pago.value = ''
        carregado['id'] = None
        modo.object = 'Modo: selecione Carregar dados para editar' if event.new is not None else 'Modo: novo pagamento'


registro.param.watch(trocar_registro, 'value')
obra_edicao.param.watch(trocar_obra_edicao, 'value')
inserir.on_click(inserir_pagamento)
carregar.on_click(carregar_pagamento)
editar.on_click(editar_pagamento)
excluir.on_click(excluir_pagamento)
atualizar.on_click(atualizar_consultas)
limpar.on_click(limpar_formulario)

# value_input é atualizado durante a digitação; sincroniza o filtro com o texto.
def busca_digitada(event):
    if busca.value != event.new:
        busca.value = event.new
busca.param.watch(busca_digitada, 'value_input')
busca.param.watch(filtrar_pagamentos, 'value')
obra_consulta.param.watch(trocar_obra_consulta, 'value')

# HTML/CSS separado: mantém a identidade visual fácil de compartilhar com a equipe.
template_html = (Path(__file__).parent / 'layout.html').read_text(encoding='utf-8')
app = pn.Template(template_html)
for nome, componente in {
    'status': status, 'mensagem': mensagem, 'modo': modo, 'obra': obra,
    'data': data_pagamento, 'valor': valor_pago, 'inserir': inserir, 'limpar': limpar,
    'obra_edicao': obra_edicao, 'registro': registro, 'carregar': carregar, 'editar': editar, 'confirmar': confirmar,
    'excluir': excluir, 'atualizar': atualizar, 'busca': busca, 'contador': contador,
    'lista': lista, 'financeiro': financeiro, 'progresso': progresso, **metricas,
    'obra_consulta': obra_consulta, 'progresso_obra': progresso_obra,
    **{f'obra_{nome}': componente for nome, componente in metricas_obra.items()}
}.items():
    app.add_panel(nome, componente)

# A interface continua acessível mesmo se a consulta inicial falhar.
atualizar_consultas()
app.servable(title='FiscalizaÊ | Gestão financeira')
