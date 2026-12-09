# FiscalizaÊ — Interface de gerenciamento de pagamentos
## Identificação

- Desenvolvedor: Davylla Maria
- Universidade Federal do Ceará — Campus Quixadá
- Curso: Engenharia de Computação
- Disciplina: Fundamentos de Bancos de Dados

## Funcionalidades

- Visão geral financeira: quantidade de obras e pagamentos, valor contratado, total pago, saldo e execução financeira.
- Consulta de pagamentos e indicadores por obra pública.
- Inserção, edição e exclusão de pagamentos; seleção da obra e do registro para edição/exclusão.
- Validação de campos, tratamento de erros e integração com o trigger de limite de pagamentos.
- Relatório financeiro baseado na view `vw_relatorio_financeiro`.

A aplicação utiliza Python, Panel, Pandas, SQLAlchemy, psycopg2, HTML e CSS. O arquivo `layout.html` deve permanecer junto de `pagamentos.py`.

## 1. Pré-requisitos (Ubuntu/Debian)

Python 3.12 recomendado, Git e PostgreSQL em execução. No terminal:

```bash
sudo apt update
sudo apt install git python3 python3-venv python3-pip postgresql postgresql-contrib
sudo systemctl enable --now postgresql
```

## 2. Clonar o projeto

```bash
git clone https://github.com/R0driss/Fiscaliza-.git
cd Fiscaliza-
```

Os comandos a seguir pressupõem que o terminal está na raiz do repositório.

## 3. Preparar o banco de dados (somente na primeira instalação)

Se o banco já foi criado para a interface de Rodrigo e contém as tabelas, pule a criação e a carga dos scripts. Use um usuário que tenha acesso às tabelas, às views e às sequências. Não apague um banco existente.

Para uma instalação limpa, acesse o PostgreSQL:

```bash
sudo -u postgres psql
```

Dentro do psql:

```sql
CREATE ROLE fiscaliza_app WITH LOGIN;
\password fiscaliza_app
CREATE DATABASE fiscaliza OWNER fiscaliza_app;
\q
```

Escolha e confirme uma senha quando solicitado. Se o usuário já existir, reutilize-o em vez de criá-lo novamente. Se o banco existir, verifique seu conteúdo antes de prosseguir.

Execute os três scripts sobre o banco vazio, nesta ordem:

```bash
psql -h localhost -U fiscaliza_app -d fiscaliza -v ON_ERROR_STOP=1 -f 'SQL/Fiscaliza(tabelas).sql'
psql -h localhost -U fiscaliza_app -d fiscaliza -v ON_ERROR_STOP=1 -f 'SQL/Fiscaliza(inserts).sql'
psql -h localhost -U fiscaliza_app -d fiscaliza -v ON_ERROR_STOP=1 -f 'SQL/Fiscaliza_Triggers.sql'
```

Interrompa o procedimento se algum script falhar. Confira o resultado:

```bash
psql -h localhost -U fiscaliza_app -d fiscaliza -c 'SELECT COUNT(*) FROM pagamento;'
psql -h localhost -U fiscaliza_app -d fiscaliza -c 'SELECT * FROM vw_relatorio_financeiro;'
```

No povoamento original, são esperados 20 pagamentos e 10 linhas na view.

## 4. Instalar as dependências

Ainda na raiz do repositório:

```bash
python3 -m venv App/Davylla/.venv
source App/Davylla/.venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r App/Davylla/requirements.txt
```

## 5. Configurar a conexão

No mesmo terminal Bash, configure as variáveis de ambiente:

```bash
export FISCALIZA_DB_HOST=localhost
export FISCALIZA_DB_PORT=5432
export FISCALIZA_DB_NAME=fiscaliza
export FISCALIZA_DB_USER=fiscaliza_app
read -rsp 'Senha do PostgreSQL: ' FISCALIZA_DB_PASSWORD; echo
export FISCALIZA_DB_PASSWORD
```

Se estiver reutilizando o banco de Rodrigo, use as credenciais reais do usuário com acesso a ele. Os nomes das variáveis nesta interface são diferentes dos da aplicação de Rodrigo. Não publique senhas ou arquivos `.env`.

## 6. Executar

```bash
panel serve App/Davylla/pagamentos.py --address 127.0.0.1 --port 5007 --show
```

Acesse <http://localhost:5007/pagamentos> se o navegador não abrir automaticamente. A porta 5007 permite utilizar a interface ao mesmo tempo que a de Rodrigo na porta padrão 5006, se estiver livre. Para encerrar, pressione Ctrl+C.

Em execuções futuras, basta retornar à raiz do repositório, ativar o ambiente virtual, configurar as variáveis e executar o Panel. Não execute novamente os scripts SQL em um banco povoado.

## 7. Roteiro de validação

Com os dados originais, a obra Construção de Escola Municipal tem dois pagamentos, R$ 2.500.000,00 contratados, R$ 1.500.000,00 pagos e saldo de R$ 1.000.000,00.

1. Em Pagamentos cadastrados, selecione a obra e confira os indicadores.
2. Em Gerenciar pagamentos, insira um pagamento de R$ 1.000,00 para essa obra.
3. Selecione a obra e o novo pagamento, carregue os dados e edite o valor para R$ 1.500,00.
4. Confira a atualização dos indicadores e da lista de pagamentos.
5. Selecione o registro criado, confirme a exclusão e exclua-o.
6. Tente cadastrar R$ 100,00 para Reforma da Praça Central, integralmente paga no povoamento original. O trigger deve rejeitar a operação.

Realize os testes em um banco local de demonstração. Os valores podem variar se os dados já tiverem sido modificados.

## Solução de problemas

- `KeyError: FISCALIZA_DB_PASSWORD`: configure a variável de senha no terminal que inicia o Panel.
- `password authentication failed`: confirme o usuário, a senha e a porta do PostgreSQL.
- `relation does not exist`: confira o banco selecionado e se os scripts foram aplicados corretamente.
- `FileNotFoundError` relacionado a `layout.html`: mantenha o HTML ao lado de `pagamentos.py`.
- `Address already in use`: escolha outra porta livre no comando `panel serve`.
- Se a página ficar carregando, leia a saída do terminal do Panel para identificar a exceção.

## Uso junto da interface de Rodrigo

O banco deve ser criado e povoado apenas uma vez. Para a interface de Rodrigo, siga as instruções de [`App/Rodrigo`](../Rodrigo/README.md). Se utilizar o usuário `fiscaliza_app` criado neste guia, configure `DB_USER=fiscaliza_app`, `DB_NAME=fiscaliza`, `DB_HOST=localhost` e `DB_PASS` com a senha escolhida no `.env` local dele. As duas aplicações podem ser executadas em terminais e portas diferentes.

Aplicação acadêmica para demonstração local, com dados fictícios; não é uma implantação de produção.
