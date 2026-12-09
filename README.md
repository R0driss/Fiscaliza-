# FiscalizaÊ — FBD 2026.2

# 🏗️ FiscalizaÊ — Sistema de Gestão e Transparência de Obras Públicas

Projeto final da disciplina de **Fundamentos de Bancos de Dados (2026.2)**, do curso de Engenharia de Computação da Universidade Federal do Ceará (UFC), Campus Quixadá.

O objetivo do FiscalizaÊ é modelar e implementar um sistema voltado ao gerenciamento, acompanhamento e transparência de obras públicas, permitindo a organização das informações sobre empresas contratadas, órgãos públicos, contratos, pagamentos e execução das obras.

## 👥 Equipe

| Integrante |
|---|
| Rodrigo dos Santos Albuquerque |
| Davylla Maria Lima Oliveira |

**Instituição:** Universidade Federal do Ceará — Campus Quixadá  
**Curso:** Engenharia de Computação  
**Disciplina:** Fundamentos de Bancos de Dados  
**Turma:** 04A  
**Semestre:** 2026.2  

---

## Estado Atual

O repositório está organizado como uma solução de demonstração acadêmica, reunindo a modelagem conceitual, o modelo relacional, scripts SQL, relatórios técnicos e interfaces gráficas integradas ao PostgreSQL.

A modelagem do sistema está distribuída em quatro módulos de negócio:

1. Acesso e Usuários.
2. Obras e Contratos.
3. Execução e Financeiro.
4. Pesquisa e Consultas.

A implementação individual de Rodrigo contempla três módulos CRUD completos, além de funcionalidades de pesquisa, indicadores e visualização gráfica dos dados.

## Estrutura do Projeto

O repositório está organizado da seguinte forma:

1. [README.md](README.md): visão geral do projeto e instruções de execução.

2. [App/Rodrigo](App/Rodrigo): implementação individual da interface desenvolvida por Rodrigo.

3. [App/Davylla](App/Davylla): implementação individual da interface de gerenciamento de pagamentos e acompanhamento financeiro das obras públicas, desenvolvida por Davylla.

4. [Fiscaliza.ipynb](App/Rodrigo/Fiscaliza.ipynb): notebook principal da interface gráfica desenvolvida em Panel.

5. [.env-example](App/Rodrigo/.env-example): modelo de configuração das credenciais do banco de dados.

6. [requirements.txt](App/Rodrigo/requirements.txt): dependências necessárias para execução da aplicação.

7. [Módulos/Modelo ER](M%C3%B3dulos/Modelo%20ER): diagramas conceituais e divisão dos módulos de negócio.

8. [Módulos/Modelos Relacionais](M%C3%B3dulos/Modelos%20Relacionais): esquema relacional do banco de dados.

9. [Relatórios](Relat%C3%B3rios): documentação técnica das etapas de modelagem e implementação.

10. [Fiscaliza(tabelas).sql](SQL/Fiscaliza%28tabelas%29.sql): criação das tabelas, chaves primárias, chaves estrangeiras e restrições de integridade.

11. [Fiscaliza(inserts).sql](SQL/Fiscaliza%28inserts%29.sql): inserção dos dados iniciais.

12. [Fiscaliza_Triggers.sql](SQL/Fiscaliza_Triggers.sql): triggers, views, índices e regras automatizadas do banco de dados.

### Organização dos Diretórios

```text
Fiscaliza-/
│
├── App/
│   ├── Rodrigo/
│   │   ├── Fiscaliza.ipynb
│   │   ├── requirements.txt
│   │   ├── .env-example
│   │   ├── .gitignore
│   │   └── README.md
│   │
│   └── Davylla/
│       ├── pagamentos.py
│       ├── layout.html
│       ├── requirements.txt
│       ├── .gitignore
│       └── README.md
|
├── Módulos/
│   ├── Modelo ER/
│   │   ├── Módulo 01 — Acesso e Usuários
│   │   ├── Módulo 02 — Obras e Contratos
│   │   ├── Módulo 03 — Execução e Financeiro
│   │   ├── Módulo 04 — Pesquisa e Consultas
│   │   └── Módulo Completo
│   │
│   ├── Modelos Relacionais/
│   │   ├── Modelo_relacional.png
│   │   └── README.md
│   │
│   └── README.md
│
├── Relatórios/
│   ├── Relatorio_Modelo_relacional.pdf
│   ├── Relatório_Módulo_ER.pdf
│   ├── relatorio_SQL.pdf
│   └── README.md
│
├── SQL/
│   ├── Fiscaliza(tabelas).sql
│   ├── Fiscaliza(inserts).sql
│   └── Fiscaliza_Triggers.sql
│
└── README.md
```

## Tecnologias Utilizadas

| Tecnologia | Finalidade |
|---|---|
| Python 3.12 | Desenvolvimento da aplicação |
| PostgreSQL | Gerenciamento do banco de dados |
| Pandas | Manipulação e apresentação de dados |
| Psycopg2 | Execução de comandos SQL e transações |
| SQLAlchemy | Conexão e consultas ao banco de dados |
| Panel | Desenvolvimento da interface gráfica |
| Jupyter Notebook | Organização do código-fonte |
| Matplotlib | Construção de gráficos |
| Python-dotenv | Configuração de variáveis de ambiente |
| Git | Controle de versão |
| GitHub | Hospedagem e documentação do projeto |

## Requisitos Funcionais

O escopo do sistema contempla funcionalidades relacionadas aos seguintes módulos de negócio.

### Módulo 01 — Acesso e Usuários

- Cadastro de cidadãos.
- Cadastro de empresas.
- Gerenciamento de administradores.
- Controle de acesso administrativo.

### Módulo 02 — Obras e Contratos

- Cadastro e gerenciamento de obras públicas.
- Gerenciamento de órgãos públicos.
- Associação de empresas responsáveis às obras.
- Registro de contratos.
- Acompanhamento da situação das obras.

### Módulo 03 — Execução e Financeiro

- Registro de pagamentos.
- Registro de medições.
- Acompanhamento do percentual de execução.
- Controle dos valores contratados.
- Consulta de informações financeiras.
- Registro de fotografias das obras.

### Módulo 04 — Pesquisa e Consultas

- Pesquisa de obras públicas.
- Filtragem de informações.
- Consulta de informações sobre empresas e órgãos responsáveis.
- Histórico de pesquisas.
- Visualização de indicadores e relatórios.

Os itens acima representam o escopo da modelagem do projeto, não necessariamente funcionalidades já implementadas nas interfaces gráficas.

## Modelagem do Banco de Dados

### Modelo Conceitual

O modelo conceitual foi desenvolvido utilizando o Modelo Entidade-Relacionamento (ER), representando as entidades, atributos, relacionamentos e cardinalidades do sistema.

A modelagem está disponível em:

[Módulos/Modelo ER](M%C3%B3dulos/Modelo%20ER)

### Modelo Relacional

O modelo relacional foi desenvolvido a partir do modelo conceitual, considerando as regras de transformação para bancos de dados relacionais.

A estrutura contempla chaves primárias, chaves estrangeiras, atributos obrigatórios e restrições de integridade.

[Visualizar modelo relacional](M%C3%B3dulos/Modelos%20Relacionais/Modelo_relacional.png)

![Modelo Relacional](M%C3%B3dulos/Modelos%20Relacionais/Modelo_relacional.png)

### Modelo Físico

A implementação física foi realizada utilizando PostgreSQL e contempla:

- 12 tabelas relacionais.
- Chaves primárias simples e compostas.
- Chaves estrangeiras.
- Restrições de unicidade.
- Restrições CHECK e NOT NULL.
- Triggers.
- Views.
- Índices.
- Dados iniciais para demonstração.

## Interfaces da Aplicação

### Implementação Individual — Rodrigo

A interface foi desenvolvida utilizando Python, Panel e PostgreSQL, permitindo realizar operações diretamente sobre os registros armazenados no banco de dados.

A implementação está disponível em:

[App/Rodrigo](App/Rodrigo)

#### Funcionalidades Implementadas

| Funcionalidade | Situação |
|---|---|
| Página inicial e dashboard | Implementado |
| Indicadores do banco de dados | Implementado |
| CRUD de empresas | Implementado |
| CRUD de órgãos públicos | Implementado |
| CRUD de obras públicas | Implementado |
| Pesquisa de obras públicas | Implementado |
| Filtragem por situação da obra | Implementado |
| Visualização gráfica dos dados | Implementado |
| Validação de formulários | Implementado |
| Tratamento de erros e transações | Implementado |

#### Operações CRUD

| Módulo | Create | Read | Update | Delete |
|---|:---:|:---:|:---:|:---:|
| Empresas | ✅ | ✅ | ✅ | ✅ |
| Órgãos públicos | ✅ | ✅ | ✅ | ✅ |
| Obras públicas | ✅ | ✅ | ✅ | ✅ |

As operações são realizadas diretamente no PostgreSQL, utilizando consultas SQL parametrizadas e mecanismos de controle de transações.

### Dashboard e Indicadores

A página inicial apresenta informações obtidas diretamente do banco de dados, incluindo:

- Quantidade de empresas cadastradas.
- Quantidade de obras públicas cadastradas.
- Quantidade de órgãos públicos cadastrados.

O módulo de gráficos apresenta:

- Quantidade de obras por empresa.
- Valor total contratado por empresa.

## Pré-requisitos

Para executar a aplicação e recriar o banco de dados, é necessário possuir:

1. Python 3.12.
2. PostgreSQL instalado e em execução.
3. Git.
4. Terminal de comandos.
5. Jupyter Notebook, JupyterLab ou VS Code, caso deseje editar o notebook.

## Configuração do Ambiente

### 1. Clonagem do Repositório

```bash
git clone https://github.com/R0driss/Fiscaliza-.git

cd Fiscaliza-
```

### 2. Criação do Banco de Dados

Crie um banco de dados denominado `fiscaliza` no PostgreSQL.

```sql
CREATE DATABASE fiscaliza;
```

### 3. Execução dos Scripts SQL

Execute os scripts na seguinte ordem:

1. [Fiscaliza(tabelas).sql](SQL/Fiscaliza%28tabelas%29.sql)
2. [Fiscaliza(inserts).sql](SQL/Fiscaliza%28inserts%29.sql)
3. [Fiscaliza_Triggers.sql](SQL/Fiscaliza_Triggers.sql)

A execução também pode ser realizada pelo terminal:

```bash
psql -U postgres -d fiscaliza -v ON_ERROR_STOP=1 -f "SQL/Fiscaliza(tabelas).sql"

psql -U postgres -d fiscaliza -v ON_ERROR_STOP=1 -f "SQL/Fiscaliza(inserts).sql"

psql -U postgres -d fiscaliza -v ON_ERROR_STOP=1 -f "SQL/Fiscaliza_Triggers.sql"
```

Os scripts são responsáveis pela criação da estrutura relacional, inserção dos dados iniciais e implementação das regras automatizadas.

### 4. Criação do Ambiente Virtual

Acesse o diretório da implementação individual:

```bash
cd App/Rodrigo
```

Crie um ambiente virtual:

```bash
python3 -m venv venv
```

Ative o ambiente no Linux:

```bash
source venv/bin/activate
```

No Windows, utilizando PowerShell:

```powershell
.\venv\Scripts\Activate.ps1
```

### 5. Instalação das Dependências

```bash
pip install --upgrade pip

pip install -r requirements.txt
```

## Configuração do `.env`

A aplicação utiliza variáveis de ambiente para realizar a conexão com o PostgreSQL.

O arquivo de exemplo está disponível em:

[App/Rodrigo/.env-example](App/Rodrigo/.env-example)

Crie uma cópia do arquivo:

```bash
cp .env-example .env
```

No Windows, utilizando PowerShell:

```powershell
Copy-Item .env-example .env
```

Configure as variáveis de acordo com seu ambiente:

```env
DB_HOST=localhost
DB_NAME=fiscaliza
DB_USER=postgres
DB_PASS=SUA_SENHA_AQUI
```

O arquivo `.env` contém informações privadas de configuração e não deve ser disponibilizado no GitHub.

## Execução do Projeto

Após configurar o banco de dados e instalar as dependências, execute:

```bash
panel serve Fiscaliza.ipynb --show
```

A aplicação será aberta automaticamente no navegador.

Caso deseje executar com atualização automática durante o desenvolvimento:

```bash
panel serve Fiscaliza.ipynb --autoreload --show
```
## Implementação Individual — Davylla

A interface individual é voltada ao gerenciamento e acompanhamento financeiro das obras públicas cadastradas no FiscalizaÊ.

### Tecnologias utilizadas

- Python
- Panel
- Pandas
- SQLAlchemy
- psycopg2
- PostgreSQL
- HTML e CSS

### Funcionalidades implementadas

- Dashboard com indicadores financeiros globais.
- Cadastro, consulta, edição e exclusão de pagamentos.
- Seleção e consulta individual de obras públicas.
- Indicadores de valor contratado, total pago e saldo restante.
- Barra de progresso da execução financeira.
- Relatório financeiro consolidado.
- Validação de campos obrigatórios.
- Tratamento de exceções e restrições de integridade.
- Confirmação de exclusão de registros.

A interface utiliza a view `vw_relatorio_financeiro` e respeita as regras de negócio estabelecidas pelo trigger `trg_verificar_limite_pagamento`.

### Operações CRUD

| Tabela | Inserir | Consultar | Editar | Excluir |
|---|---|---|---|---|
| Pagamento | ✅ | ✅ | ✅ | ✅ |

### Instalação e execução

As instruções completas para instalação das dependências, configuração do PostgreSQL, execução da aplicação e validação das funcionalidades estão disponíveis em:

[Documentação da interface de Davylla](App/Davylla/README.md)

As duas interfaces do FiscalizaÊ utilizam o mesmo banco de dados e podem ser executadas independentemente.

### Implementação Individual — Davylla

A interface foi desenvolvida utilizando Python, Panel, Pandas, SQLAlchemy e psycopg2, com personalização visual por meio de HTML e CSS.

A aplicação é destinada ao gerenciamento e acompanhamento financeiro das obras públicas cadastradas no FiscalizaÊ, mantendo a identidade visual compartilhada do projeto.

A implementação está disponível em:

[App/Davylla](App/Davylla)

#### Funcionalidades Implementadas

| Funcionalidade | Situação |
|---|---|
| Dashboard financeiro global | Implementado |
| CRUD de pagamentos | Implementado |
| Consulta de pagamentos por obra | Implementado |
| Indicadores financeiros individuais | Implementado |
| Barra de progresso da execução financeira | Implementado |
| Filtros de pagamentos | Implementado |
| Relatório financeiro consolidado | Implementado |
| Validação de formulários | Implementado |
| Tratamento de restrições de integridade | Implementado |
| Confirmação de exclusão | Implementado |

#### Operações CRUD

| Tabela | Create | Read | Update | Delete |
|---|---|---|---|---|
| Pagamento | ✅ | ✅ | ✅ | ✅ |

As operações são realizadas diretamente no PostgreSQL, utilizando consultas parametrizadas e controle de transações.

#### Dashboard e Indicadores Financeiros

A interface apresenta indicadores globais e individuais por obra pública:

- Quantidade de pagamentos registrados;
- Valor total contratado;
- Total pago;
- Saldo restante;
- Percentual de execução financeira.

A aplicação utiliza a view `vw_relatorio_financeiro` para recuperar informações consolidadas e integra-se ao trigger `trg_verificar_limite_pagamento`, responsável por impedir pagamentos que ultrapassem o valor contratado.

#### Instalação e Execução

As instruções completas para configuração do ambiente, instalação das dependências e execução da interface estão disponíveis no [README da implementação individual de Davylla](App/Davylla/README.md).

## Integridade e Segurança dos Dados

O sistema utiliza mecanismos de validação tanto na interface gráfica quanto no banco de dados.

Entre as principais verificações implementadas, destacam-se:

- Validação de campos obrigatórios.
- Verificação do formato do CNPJ.
- Verificação do formato do CEP.
- Impedimento de CNPJs duplicados.
- Validação das datas de execução.
- Impedimento de valores contratados negativos.
- Controle do percentual de execução.
- Obrigatoriedade de justificativa para obras atrasadas ou paralisadas.
- Restrições de integridade referencial.
- Consultas SQL parametrizadas.
- Controle de transações com commit e rollback.
- Armazenamento local das credenciais de conexão.

## Triggers e Views

O banco de dados possui mecanismos automatizados para auxiliar no cumprimento das regras de negócio.

### Triggers

- Atualização do percentual de execução das obras a partir da inserção de medições.
- Verificação do limite de pagamentos em relação ao valor contratado.
- Verificação da justificativa de atraso ou paralisação.

### Views

| View | Finalidade |
|---|---|
| vw_relatorio_obras | Consulta consolidada das obras públicas |
| vw_relatorio_financeiro | Acompanhamento dos valores contratados e pagos |
| vw_obras_irregulares | Consulta de obras atrasadas ou paralisadas |

## Documentação

Os relatórios técnicos estão disponíveis no diretório [Relatórios](Relat%C3%B3rios).

| Documento | Descrição |
|---|---|
| [Relatório do Modelo ER](Relat%C3%B3rios/Relat%C3%B3rio_M%C3%B3dulo_ER.pdf) | Documentação da modelagem conceitual |
| [Relatório do Modelo Relacional](Relat%C3%B3rios/Relatorio_Modelo_relacional.pdf) | Transformação do modelo conceitual para o relacional |
| [Relatório SQL](Relat%C3%B3rios/relatorio_SQL.pdf) | Implementação física, restrições e automatizações |

## Observações de Uso

1. A aplicação utiliza Psycopg2 para operações de escrita e SQLAlchemy para consultas realizadas em conjunto com Pandas.

2. A interface gráfica utiliza Panel para construção de formulários, botões, tabelas e componentes de navegação.

3. Os gráficos são desenvolvidos utilizando Matplotlib e informações recuperadas diretamente do PostgreSQL.

4. Os dados iniciais disponibilizados nos scripts são fictícios e destinados à demonstração acadêmica.

5. A implementação individual de Rodrigo foi submetida a testes funcionais manuais no ambiente local de desenvolvimento.

6. O controle de acesso por autenticação ainda não está concluído na interface de Rodrigo.

7. A instalação completa em um ambiente novo ainda necessita de validação.

## Trabalhos Futuros

- Implementação de autenticação e autorização por perfil.
- Ampliação dos mecanismos de pesquisa e filtragem.
- Desenvolvimento de perfis individuais de empresas.
- Gerenciamento de fotografias das obras.
- Integração entre os módulos da aplicação.
- Ampliação dos testes automatizados.

## Modelo do Projeto

O repositório reúne os modelos conceitual, lógico e físico do banco de dados, juntamente com a documentação técnica e as interfaces de demonstração.

A organização permite compreender o domínio do problema, analisar os relacionamentos, validar as regras de negócio e executar operações diretamente sobre o banco de dados.

O FiscalizaÊ busca demonstrar a aplicação prática dos conceitos estudados na disciplina de Fundamentos de Bancos de Dados, integrando modelagem relacional, linguagem SQL, integridade de dados e desenvolvimento de aplicações.

---

<div align="center">

### 🏗️ FiscalizaÊ

**Transparência, acompanhamento e gestão de obras públicas.**

Universidade Federal do Ceará — Campus Quixadá

Engenharia de Computação | FBD 2026.2

Desenvolvido por Rodrigo dos Santos Albuquerque e Davylla Maria Lima Oliveira.

</div>
