# FiscalizaÊ — Interface de Gerenciamento Financeiro

## Identificação

- Desenvolvedora: Davylla Maria Lima Oliveira
- Universidade Federal do Ceará — Campus Quixadá
- Curso: Engenharia de Computação
- Disciplina: Fundamentos de Bancos de Dados

## Sobre o projeto

O FiscalizaÊ é um sistema de gerenciamento e transparência de obras públicas, desenvolvido para facilitar a consulta e a administração das informações cadastradas.

Esta interface é destinada ao gerenciamento de pagamentos e ao acompanhamento financeiro das obras públicas.

## Funcionalidades

- Dashboard com indicadores financeiros globais.
- CRUD de pagamentos.
- Consulta de pagamentos por obra pública.
- Pesquisa e filtragem de registros.
- Indicadores financeiros individuais por obra.
- Barra de progresso da execução financeira.
- Relatório financeiro consolidado.
- Validação de regras de negócio.
- Tratamento de restrições de integridade.
- Interface visual integrada ao PostgreSQL.

## Tecnologias utilizadas

- Python
- PostgreSQL
- Panel
- Pandas
- Psycopg2
- SQLAlchemy
- HTML
- CSS

## Instalação

Acesse o diretório da interface:

```bash
cd App/Davylla
```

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

Crie um banco PostgreSQL chamado `fiscaliza`.

Execute os scripts disponíveis na pasta SQL do repositório, na seguinte ordem:

1. Fiscaliza(tabelas).sql
2. Fiscaliza(inserts).sql
3. Fiscaliza_Triggers.sql

Caso o banco já tenha sido configurado para a outra interface do projeto, não é necessário executar novamente os scripts.

Configure as variáveis de ambiente:

```bash
export FISCALIZA_DB_HOST=localhost
export FISCALIZA_DB_PORT=5432
export FISCALIZA_DB_NAME=fiscaliza
export FISCALIZA_DB_USER=fiscaliza_app
```

Informe a senha do usuário PostgreSQL:

```bash
read -rsp 'Senha do PostgreSQL: ' FISCALIZA_DB_PASSWORD
echo
export FISCALIZA_DB_PASSWORD
```

O usuário informado deve possuir as permissões necessárias para consultar e manipular os dados do banco.

## Execução

Execute o comando:

```bash
panel serve pagamentos.py --port 5007 --show
```

A aplicação será aberta no navegador.

## Segurança

As credenciais do banco de dados são configuradas por meio de variáveis de ambiente, evitando o armazenamento de senhas diretamente no código-fonte.

As operações SQL utilizam consultas parametrizadas e controle de transações.

## Situação da implementação

As operações CRUD de pagamentos, os indicadores financeiros e as consultas individuais por obra foram implementados.

A aplicação utiliza as views e os triggers definidos no banco de dados para consultas consolidadas e validação das regras de negócio.

Esta versão destina-se à demonstração acadêmica em ambiente local.
