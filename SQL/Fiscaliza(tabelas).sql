
-- ============================================================
-- FiscalizaÊ - Sistema de Fiscalização de Obras Públicas
-- Fundamentos de Bancos de Dados
-- Universidade Federal do Ceará - Campus Quixadá
-- ============================================================

-- Criação das Tabelas Principais (Entidades Fortes)

-- Módulo 01 - Acesso e Usuários
BEGIN;
CREATE TABLE cidadao (
  id_cidadao SERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  email VARCHAR(150) NOT NULL,
  telefone VARCHAR(20) NOT NULL,
  cpf VARCHAR(11) UNIQUE NOT NULL,
  endereco VARCHAR(255) NOT NULL
);

CREATE TABLE administrador (
  id_admin SERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  senha VARCHAR(255) NOT NULL,
  nivel_acesso VARCHAR(50) NOT NULL
);

-- Módulo 02 - Obras e Contratos

CREATE TABLE empresa (
  id_empresa SERIAL PRIMARY KEY,
  nome_empresa VARCHAR(150) NOT NULL,
  cnpj VARCHAR(14) UNIQUE NOT NULL,
  email VARCHAR(150) NOT NULL,
  telefone VARCHAR(20) NOT NULL
);

CREATE TABLE orgao_publico (
  id_orgao SERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  municipio VARCHAR(100) NOT NULL
);

CREATE TABLE obra_publica (
  id_obra SERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  descricao TEXT,
  endereco VARCHAR(255) NOT NULL,
  municipio VARCHAR(100) NOT NULL,
  data_inicio DATE NOT NULL,
  previsao_conclusao DATE,
  situacao_atual VARCHAR(50) NOT NULL,
  valor_total_contratado NUMERIC(15,2) NOT NULL,
  percentual_execucao NUMERIC(5,2) NOT NULL,
  cep VARCHAR(8) NOT NULL,
  matricula_cei_cno VARCHAR(30),
  justificativa_atraso_paralisacao TEXT,
  cronograma_fisico_financeiro TEXT NOT NULL,
  id_empresa INT NOT NULL,
  id_orgao INT NOT NULL,
  id_admin INT NOT NULL
);

-- Atributo multivalorado da Obra Pública

CREATE TABLE obra_publica_art_rrt (
  numero_art_rrt VARCHAR(50) NOT NULL,
  id_obra INT NOT NULL,
  PRIMARY KEY (numero_art_rrt, id_obra)
);

CREATE TABLE contrato (
  id_contrato SERIAL PRIMARY KEY,
  numero_contrato VARCHAR(50) UNIQUE NOT NULL,
  data_emissao DATE NOT NULL,
  valor_contratado NUMERIC(15,2) NOT NULL,
  documento TEXT,
  id_obra INT NOT NULL,
  id_empresa INT NOT NULL,
  id_orgao INT NOT NULL
);

-- Módulo 03 - Execução e Financeiro

CREATE TABLE pagamento (
  id_pagamento SERIAL PRIMARY KEY,
  data_pagamento DATE NOT NULL,
  valor_pago NUMERIC(15,2) NOT NULL,
  id_obra INT NOT NULL
);

CREATE TABLE medicao (
  id_medicao SERIAL PRIMARY KEY,
  data_medicao DATE NOT NULL,
  percentual_executado NUMERIC(5,2) NOT NULL,
  valor_medido NUMERIC(15,2),
  id_obra INT NOT NULL
);

CREATE TABLE foto_obra (
  id_foto SERIAL PRIMARY KEY,
  imagem TEXT NOT NULL,
  data_registro DATE NOT NULL,
  id_obra INT NOT NULL
);

-- Módulo 04 - Pesquisa e Consultas

CREATE TABLE historico_pesquisa (
  id_historico SERIAL PRIMARY KEY,
  data_hora TIMESTAMP NOT NULL,
  termo_pesquisado VARCHAR(255) NOT NULL,
  id_cidadao INT NOT NULL
);

-- Relacionamento N:M entre Obra Pública e Histórico de Pesquisa

CREATE TABLE aparece_em (
  id_obra INT NOT NULL,
  id_historico INT NOT NULL,
  PRIMARY KEY (id_obra, id_historico)
);


-- ==========================================
-- CRIAÇÃO DAS CHAVES ESTRANGEIRAS (FOREIGN KEYS)
-- ==========================================

-- Acesso e Usuários

ALTER TABLE obra_publica ADD FOREIGN KEY (id_admin) REFERENCES administrador (id_admin);

-- Obras e Contratos

ALTER TABLE obra_publica ADD FOREIGN KEY (id_empresa) REFERENCES empresa (id_empresa);
ALTER TABLE obra_publica ADD FOREIGN KEY (id_orgao) REFERENCES orgao_publico (id_orgao);
ALTER TABLE obra_publica_art_rrt ADD FOREIGN KEY (id_obra) REFERENCES obra_publica (id_obra);
ALTER TABLE contrato ADD FOREIGN KEY (id_obra) REFERENCES obra_publica (id_obra);
ALTER TABLE contrato ADD FOREIGN KEY (id_empresa) REFERENCES empresa (id_empresa);
ALTER TABLE contrato ADD FOREIGN KEY (id_orgao) REFERENCES orgao_publico (id_orgao);

-- Execução e Financeiro

ALTER TABLE pagamento ADD FOREIGN KEY (id_obra) REFERENCES obra_publica (id_obra);
ALTER TABLE medicao ADD FOREIGN KEY (id_obra) REFERENCES obra_publica (id_obra);
ALTER TABLE foto_obra ADD FOREIGN KEY (id_obra) REFERENCES obra_publica (id_obra);

-- Pesquisa e Consultas

ALTER TABLE historico_pesquisa ADD FOREIGN KEY (id_cidadao) REFERENCES cidadao (id_cidadao);
ALTER TABLE aparece_em ADD FOREIGN KEY (id_obra) REFERENCES obra_publica (id_obra);
ALTER TABLE aparece_em ADD FOREIGN KEY (id_historico) REFERENCES historico_pesquisa (id_historico);


-- ==========================================
-- RESTRIÇÕES DE INTEGRIDADE (CHECK)
-- ==========================================

-- Validação de CPF, CNPJ e CEP

ALTER TABLE cidadao ADD CHECK (cpf ~ '^[0-9]{11}$');
ALTER TABLE empresa ADD CHECK (cnpj ~ '^[0-9]{14}$');
ALTER TABLE obra_publica ADD CHECK (cep ~ '^[0-9]{8}$');

-- Validação dos valores financeiros

ALTER TABLE obra_publica ADD CHECK (valor_total_contratado >= 0);
ALTER TABLE contrato ADD CHECK (valor_contratado >= 0);
ALTER TABLE pagamento ADD CHECK (valor_pago >= 0);
ALTER TABLE medicao ADD CHECK (valor_medido >= 0);

-- Validação dos percentuais

ALTER TABLE obra_publica ADD CHECK (percentual_execucao BETWEEN 0 AND 100);
ALTER TABLE medicao ADD CHECK (percentual_executado BETWEEN 0 AND 100);

-- Validação das datas

ALTER TABLE obra_publica ADD CHECK (previsao_conclusao >= data_inicio);
COMMIT;