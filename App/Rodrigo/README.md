# FiscalizaÊ — Interface de Gerenciamento

## Identificação

- Desenvolvedor: Rodrigo dos Santos Albuquerque
- Universidade Federal do Ceará — Campus Quixadá
- Curso: Engenharia de Computação
- Disciplina: Fundamentos de Bancos de Dados

## Sobre o projeto

O FiscalizaÊ é um sistema de gerenciamento e transparência
de obras públicas, desenvolvido para facilitar a consulta
e a administração das informações cadastradas.

## Funcionalidades

- Dashboard com indicadores.
- CRUD de empresas.
- CRUD de órgãos públicos.
- CRUD de obras públicas.
- Consulta de obras públicas.
- Pesquisa e filtragem de registros.
- Gráficos de obras e valores contratados.
- Validação de regras de negócio.
- Tratamento de restrições de integridade.
- Interface visual integrada ao PostgreSQL.

## Tecnologias utilizadas

- Python 3.12
- PostgreSQL
- Jupyter Notebook
- Panel
- Pandas
- Psycopg2
- SQLAlchemy
- Matplotlib
- Python-dotenv

## Instalação

Crie um ambiente virtual:

```bash
python3 -m venv venv
source venv/bin/activate
```

Instale as dependências:

```bash
pip install -r requirements.txt
```

## Configuração do banco de dados

Crie um banco PostgreSQL chamado fiscaliza.

Execute os scripts disponíveis na pasta SQL do
repositório, na seguinte ordem:

1. Fiscaliza(tabelas).sql
2. Fiscaliza(inserts).sql
3. Fiscaliza_Triggers.sql

Crie o arquivo de configuração:

```bash
cp .env-example .env
```

Configure as credenciais do PostgreSQL no arquivo .env.

## Execução

Execute o comando:

```bash
panel serve Fiscaliza.ipynb --show
```

A aplicação será aberta no navegador.

## Segurança

As credenciais do banco de dados são armazenadas
localmente no arquivo .env, que não deve ser
publicado no GitHub.

## Situação da implementação

Os módulos CRUD de empresas, órgãos públicos e obras
públicas foram implementados e testados.

O controle de acesso por autenticação ainda não está
finalizado. Esta versão destina-se à demonstração
acadêmica em ambiente local.
