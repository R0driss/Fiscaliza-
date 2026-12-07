
-- ============================================================
-- FiscalizaÊ - Sistema de Fiscalização de Obras Públicas
-- Fundamentos de Bancos de Dados
-- Universidade Federal do Ceará - Campus Quixadá
-- Povoamento do Banco de Dados
-- Todos os dados são fictícios e destinados a testes.
-- ============================================================

BEGIN;

-- ==========================================
-- MÓDULO 01 - ACESSO E USUÁRIOS
-- ==========================================

-- Inserindo Cidadãos

INSERT INTO cidadao (id_cidadao, nome, email, telefone, cpf, endereco) VALUES
(1, 'Ana Silva', 'ana@example.com', '85900000001', '11111111111', 'Rua das Flores, 100 - Quixadá'),
(2, 'Bruno Costa', 'bruno@example.com', '85900000002', '22222222222', 'Rua Central, 200 - Fortaleza'),
(3, 'Carlos Mendes', 'carlos@example.com', '85900000003', '33333333333', 'Rua do Sol, 30 - Quixadá'),
(4, 'Diana Rocha', 'diana@example.com', '85900000004', '44444444444', 'Rua da Paz, 45 - Sobral'),
(5, 'Eduardo Lima', 'eduardo@example.com', '85900000005', '55555555555', 'Rua Nova, 80 - Quixeramobim'),
(6, 'Fernanda Souza', 'fernanda@example.com', '85900000006', '66666666666', 'Rua das Palmeiras, 50 - Quixadá'),
(7, 'Gustavo Alves', 'gustavo@example.com', '85900000007', '77777777777', 'Rua Principal, 120 - Fortaleza'),
(8, 'Helena Nunes', 'helena@example.com', '85900000008', '88888888888', 'Rua do Comércio, 70 - Iguatu'),
(9, 'Igor Santos', 'igor@example.com', '85900000009', '99999999999', 'Rua Esperança, 90 - Sobral'),
(10, 'Juliana Castro', 'juliana@example.com', '85900000010', '10101010101', 'Rua Aurora, 150 - Quixadá');

-- Inserindo Administradores
-- Contas demonstrativas com autenticação desabilitada.

INSERT INTO administrador (id_admin, nome, email, senha, nivel_acesso) VALUES
(1, 'Marcos Oliveira', 'marcos.admin@example.com', '!CONTA_DESABILITADA', 'Administrador Geral'),
(2, 'Patricia Almeida', 'patricia.admin@example.com', '!CONTA_DESABILITADA', 'Gestor de Obras'),
(3, 'Ricardo Ferreira', 'ricardo.admin@example.com', '!CONTA_DESABILITADA', 'Fiscal');


-- ==========================================
-- MÓDULO 02 - OBRAS E CONTRATOS
-- ==========================================

-- Inserindo Empresas

INSERT INTO empresa (id_empresa, nome_empresa, cnpj, email, telefone) VALUES
(1, 'Construtora Sertão Exemplo', '11111111000111', 'sertao@example.com', '8530000001'),
(2, 'Engenharia Horizonte Exemplo', '22222222000122', 'horizonte@example.com', '8530000002'),
(3, 'Construtora Nova Era Exemplo', '33333333000133', 'novaera@example.com', '8530000003'),
(4, 'Infraestrutura Nordeste Exemplo', '44444444000144', 'nordeste@example.com', '8530000004'),
(5, 'Construções Ceará Exemplo', '55555555000155', 'ceara@example.com', '8530000005');

-- Inserindo Órgãos Públicos

INSERT INTO orgao_publico (id_orgao, nome, municipio) VALUES
(1, 'Secretaria Municipal de Infraestrutura', 'Quixadá'),
(2, 'Secretaria Municipal de Educação', 'Fortaleza'),
(3, 'Secretaria Municipal de Saúde', 'Sobral'),
(4, 'Secretaria Municipal de Obras', 'Quixeramobim'),
(5, 'Secretaria Municipal de Urbanismo', 'Iguatu');

-- Inserindo Obras Públicas

INSERT INTO obra_publica (
  id_obra, nome, descricao, endereco, municipio,
  data_inicio, previsao_conclusao, situacao_atual,
  valor_total_contratado, percentual_execucao, cep,
  matricula_cei_cno, justificativa_atraso_paralisacao,
  cronograma_fisico_financeiro, id_empresa, id_orgao, id_admin
) VALUES
(1, 'Reforma da Praça Central', 'Revitalização da praça pública', 'Praça Central, Centro', 'Quixadá',
 '2026-01-10', '2026-06-30', 'Concluída', 450000.00, 100.00, '63900000',
 'CNO-001', NULL, 'Reforma em três etapas', 1, 1, 1),

(2, 'Construção de Escola Municipal', 'Construção de escola com dez salas', 'Rua da Educação, 100', 'Fortaleza',
 '2026-02-01', '2027-02-01', 'Em Andamento', 2500000.00, 60.00, '60000000',
 'CNO-002', NULL, 'Fundação, estrutura e acabamento', 2, 2, 2),

(3, 'Ampliação da Unidade de Saúde', 'Ampliação de salas de atendimento', 'Rua da Saúde, 200', 'Sobral',
 '2026-03-01', '2026-10-30', 'Atrasada', 850000.00, 45.00, '62000000',
 'CNO-003', 'Atraso na entrega de materiais', 'Ampliação em quatro etapas', 3, 3, 3),

(4, 'Pavimentação de Ruas', 'Pavimentação de vias urbanas', 'Bairro Centro', 'Quixeramobim',
 '2026-01-15', '2026-08-30', 'Paralisada', 1200000.00, 30.00, '63800000',
 'CNO-004', 'Suspensão temporária do repasse financeiro', 'Pavimentação por trechos', 4, 4, 1),

(5, 'Construção de Parque Urbano', 'Implantação de área de lazer', 'Avenida Principal, 500', 'Iguatu',
 '2026-04-01', '2027-01-15', 'Em Andamento', 950000.00, 55.00, '63500000',
 'CNO-005', NULL, 'Terraplanagem e paisagismo', 5, 5, 2),

(6, 'Reforma do Mercado Público', 'Modernização da estrutura do mercado', 'Rua do Comércio, 80', 'Quixadá',
 '2026-02-10', '2026-07-30', 'Concluída', 380000.00, 100.00, '63900000',
 'CNO-006', NULL, 'Reforma estrutural e instalações', 2, 1, 3),

(7, 'Construção de Creche Municipal', 'Construção de unidade infantil', 'Rua das Crianças, 60', 'Fortaleza',
 '2026-05-01', '2027-05-01', 'Em Andamento', 1800000.00, 25.00, '60000000',
 'CNO-007', NULL, 'Execução em cinco etapas', 3, 2, 1),

(8, 'Reforma de Posto de Saúde', 'Recuperação das instalações', 'Rua Nova, 90', 'Sobral',
 '2026-01-20', '2026-05-20', 'Concluída', 280000.00, 100.00, '62000000',
 NULL, NULL, 'Reforma elétrica e hidráulica', 4, 3, 2),

(9, 'Construção de Ponte Municipal', 'Construção de ponte de acesso', 'Estrada Municipal, KM 5', 'Quixeramobim',
 '2026-03-10', '2026-11-30', 'Atrasada', 3200000.00, 40.00, '63800000',
 'CNO-009', 'Chuvas intensas prejudicaram a execução', 'Fundação, pilares e tabuleiro', 5, 4, 3),

(10, 'Revitalização de Avenida', NULL, 'Avenida Central', 'Iguatu',
 '2026-06-01', NULL, 'Em Andamento', 670000.00, 15.00, '63500000',
 NULL, NULL, 'Revitalização em três etapas', 1, 5, 1);

-- Inserindo Números ART/RRT

INSERT INTO obra_publica_art_rrt (numero_art_rrt, id_obra) VALUES
('ART-2026-001', 1),
('RRT-2026-001', 1),
('ART-2026-002', 2),
('RRT-2026-002', 2),
('ART-2026-003', 3),
('ART-2026-004', 4),
('ART-2026-005', 5),
('RRT-2026-005', 5),
('ART-2026-006', 6),
('ART-2026-007', 7),
('ART-2026-008', 8),
('ART-2026-009', 9);

-- Inserindo Contratos

INSERT INTO contrato (id_contrato, numero_contrato, data_emissao, valor_contratado, documento, id_obra, id_empresa, id_orgao) VALUES
(1, 'CT-2026-001', '2026-01-05', 450000.00, 'contratos/contrato01.pdf', 1, 1, 1),
(2, 'CT-2026-002', '2026-01-20', 2500000.00, 'contratos/contrato02.pdf', 2, 2, 2),
(3, 'CT-2026-003', '2026-02-20', 850000.00, 'contratos/contrato03.pdf', 3, 3, 3),
(4, 'CT-2026-004', '2026-01-05', 1200000.00, 'contratos/contrato04.pdf', 4, 4, 4),
(5, 'CT-2026-005', '2026-03-20', 950000.00, 'contratos/contrato05.pdf', 5, 5, 5),
(6, 'CT-2026-006', '2026-02-01', 380000.00, 'contratos/contrato06.pdf', 6, 2, 1),
(7, 'CT-2026-007', '2026-04-20', 1800000.00, 'contratos/contrato07.pdf', 7, 3, 2),
(8, 'CT-2026-008', '2026-01-10', 280000.00, 'contratos/contrato08.pdf', 8, 4, 3),
(9, 'CT-2026-009', '2026-03-01', 3200000.00, 'contratos/contrato09.pdf', 9, 5, 4),
(10, 'CT-2026-010', '2026-05-20', 670000.00, NULL, 10, 1, 5);


-- ==========================================
-- MÓDULO 03 - EXECUÇÃO E FINANCEIRO
-- ==========================================

-- Inserindo Pagamentos

INSERT INTO pagamento (id_pagamento, data_pagamento, valor_pago, id_obra) VALUES
(1, '2026-03-10', 200000.00, 1),
(2, '2026-06-30', 250000.00, 1),
(3, '2026-04-10', 500000.00, 2),
(4, '2026-09-10', 1000000.00, 2),
(5, '2026-05-15', 170000.00, 3),
(6, '2026-08-15', 212500.00, 3),
(7, '2026-03-20', 120000.00, 4),
(8, '2026-05-20', 240000.00, 4),
(9, '2026-06-10', 190000.00, 5),
(10, '2026-10-10', 332500.00, 5),
(11, '2026-04-15', 150000.00, 6),
(12, '2026-07-30', 230000.00, 6),
(13, '2026-07-10', 180000.00, 7),
(14, '2026-10-15', 270000.00, 7),
(15, '2026-03-20', 140000.00, 8),
(16, '2026-05-20', 140000.00, 8),
(17, '2026-06-15', 640000.00, 9),
(18, '2026-10-15', 640000.00, 9),
(19, '2026-08-10', 33500.00, 10),
(20, '2026-11-10', 67000.00, 10);

-- Inserindo Medições

INSERT INTO medicao (id_medicao, data_medicao, percentual_executado, valor_medido, id_obra) VALUES
(1, '2026-03-05', 50.00, 225000.00, 1),
(2, '2026-06-25', 100.00, 225000.00, 1),
(3, '2026-04-05', 20.00, 500000.00, 2),
(4, '2026-09-05', 60.00, 1000000.00, 2),
(5, '2026-05-10', 20.00, 170000.00, 3),
(6, '2026-08-10', 45.00, 212500.00, 3),
(7, '2026-03-15', 10.00, 120000.00, 4),
(8, '2026-05-15', 30.00, 240000.00, 4),
(9, '2026-06-05', 20.00, 190000.00, 5),
(10, '2026-10-05', 55.00, 332500.00, 5),
(11, '2026-04-10', 40.00, 152000.00, 6),
(12, '2026-07-25', 100.00, 228000.00, 6),
(13, '2026-07-05', 10.00, 180000.00, 7),
(14, '2026-10-10', 25.00, 270000.00, 7),
(15, '2026-03-15', 50.00, 140000.00, 8),
(16, '2026-05-15', 100.00, 140000.00, 8),
(17, '2026-06-10', 20.00, 640000.00, 9),
(18, '2026-10-10', 40.00, 640000.00, 9),
(19, '2026-08-05', 5.00, 33500.00, 10),
(20, '2026-11-05', 15.00, 67000.00, 10);

-- Inserindo Fotos das Obras

INSERT INTO foto_obra (id_foto, imagem, data_registro, id_obra) VALUES
(1, 'fotos/praca_inicio.jpg', '2026-01-10', 1),
(2, 'fotos/praca_final.jpg', '2026-06-30', 1),
(3, 'fotos/escola_fundacao.jpg', '2026-03-15', 2),
(4, 'fotos/escola_estrutura.jpg', '2026-09-05', 2),
(5, 'fotos/unidade_saude.jpg', '2026-08-10', 3),
(6, 'fotos/pavimentacao_inicio.jpg', '2026-02-10', 4),
(7, 'fotos/pavimentacao_paralisada.jpg', '2026-05-20', 4),
(8, 'fotos/parque_urbano.jpg', '2026-10-05', 5),
(9, 'fotos/mercado_inicio.jpg', '2026-02-10', 6),
(10, 'fotos/mercado_final.jpg', '2026-07-30', 6),
(11, 'fotos/creche_estrutura.jpg', '2026-10-10', 7),
(12, 'fotos/posto_saude_final.jpg', '2026-05-20', 8),
(13, 'fotos/ponte_fundacao.jpg', '2026-06-10', 9),
(14, 'fotos/ponte_andamento.jpg', '2026-10-10', 9),
(15, 'fotos/avenida_inicio.jpg', '2026-06-01', 10);


-- ==========================================
-- MÓDULO 04 - PESQUISA E CONSULTAS
-- ==========================================

-- Inserindo Histórico de Pesquisa

INSERT INTO historico_pesquisa (id_historico, data_hora, termo_pesquisado, id_cidadao) VALUES
(1, '2026-11-01 08:30:00', 'Obras em Quixadá', 1),
(2, '2026-11-02 09:15:00', 'Escolas e creches', 2),
(3, '2026-11-03 10:20:00', 'Obras concluídas', 3),
(4, '2026-11-04 14:00:00', 'Obras atrasadas', 4),
(5, '2026-11-05 15:30:00', 'Obras em Quixeramobim', 5),
(6, '2026-11-06 16:45:00', 'Obras em Sobral', 6),
(7, '2026-11-07 11:10:00', 'Obras em andamento', 7),
(8, '2026-11-08 13:20:00', 'Obras em Iguatu', 8),
(9, '2026-11-09 17:00:00', 'Obras acima de um milhão', 9),
(10, '2026-11-10 18:30:00', 'Construções municipais', 10);

-- Inserindo Relacionamento Aparece em

INSERT INTO aparece_em (id_obra, id_historico) VALUES
(1, 1),
(6, 1),
(2, 2),
(7, 2),
(1, 3),
(6, 3),
(8, 3),
(3, 4),
(9, 4),
(4, 5),
(9, 5),
(3, 6),
(8, 6),
(2, 7),
(5, 7),
(5, 8),
(10, 8),
(2, 9),
(7, 9),
(9, 9);


-- ==========================================
-- ATUALIZAÇÃO DAS SEQUÊNCIAS DOS IDs
-- ==========================================

-- Evita conflitos nas futuras inserções pelo CRUD.

SELECT setval(pg_get_serial_sequence('cidadao', 'id_cidadao'), MAX(id_cidadao)) FROM cidadao;

SELECT setval(pg_get_serial_sequence('administrador', 'id_admin'), MAX(id_admin)) FROM administrador;

SELECT setval(pg_get_serial_sequence('empresa', 'id_empresa'), MAX(id_empresa)) FROM empresa;

SELECT setval(pg_get_serial_sequence('orgao_publico', 'id_orgao'), MAX(id_orgao)) FROM orgao_publico;

SELECT setval(pg_get_serial_sequence('obra_publica', 'id_obra'), MAX(id_obra)) FROM obra_publica;

SELECT setval(pg_get_serial_sequence('contrato', 'id_contrato'), MAX(id_contrato)) FROM contrato;

SELECT setval(pg_get_serial_sequence('pagamento', 'id_pagamento'), MAX(id_pagamento)) FROM pagamento;

SELECT setval(pg_get_serial_sequence('medicao', 'id_medicao'), MAX(id_medicao)) FROM medicao;

SELECT setval(pg_get_serial_sequence('foto_obra', 'id_foto'), MAX(id_foto)) FROM foto_obra;

SELECT setval(pg_get_serial_sequence('historico_pesquisa', 'id_historico'), MAX(id_historico)) FROM historico_pesquisa;

COMMIT;


