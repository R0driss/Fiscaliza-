
-- ==============================================================================
-- FiscalizaÊ - Sistema de Fiscalização de Obras Públicas
-- Universidade Federal do Ceará - Campus Quixadá
-- RECURSOS AVANÇADOS: TRIGGERS, VIEWS E ÍNDICES
-- ==============================================================================

BEGIN;

-- ------------------------------------------------------------------------------
-- 1. TRIGGERS (Automação e Integridade)
-- ------------------------------------------------------------------------------

-- TRIGGER 01 - Atualização automática do percentual da obra

CREATE OR REPLACE FUNCTION atualizar_percentual_obra()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE obra_publica
    SET percentual_execucao = (
        SELECT percentual_executado
        FROM medicao
        WHERE id_obra = NEW.id_obra
        ORDER BY data_medicao DESC, id_medicao DESC
        LIMIT 1
    )
    WHERE id_obra = NEW.id_obra;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_atualizar_percentual_obra
AFTER INSERT ON medicao
FOR EACH ROW
EXECUTE FUNCTION atualizar_percentual_obra();


-- TRIGGER 02 - Controle do limite de pagamentos

CREATE OR REPLACE FUNCTION verificar_limite_pagamento()
RETURNS TRIGGER AS $$
DECLARE
    total_pago NUMERIC;
    valor_contratado NUMERIC;
BEGIN
    SELECT valor_total_contratado
    INTO valor_contratado
    FROM obra_publica
    WHERE id_obra = NEW.id_obra
    FOR UPDATE;

    SELECT COALESCE(SUM(valor_pago), 0)
    INTO total_pago
    FROM pagamento
    WHERE id_obra = NEW.id_obra
      AND id_pagamento IS DISTINCT FROM NEW.id_pagamento;

    IF total_pago + NEW.valor_pago > valor_contratado THEN
        RAISE EXCEPTION
            'O pagamento ultrapassa o valor total contratado da obra.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_verificar_limite_pagamento
BEFORE INSERT OR UPDATE ON pagamento
FOR EACH ROW
EXECUTE FUNCTION verificar_limite_pagamento();


-- TRIGGER 03 - Justificativa obrigatória para atrasos e paralisações

CREATE OR REPLACE FUNCTION verificar_justificativa_obra()
RETURNS TRIGGER AS $$
BEGIN
    IF LOWER(NEW.situacao_atual) IN ('atrasada', 'paralisada')
       AND (
           NEW.justificativa_atraso_paralisacao IS NULL
           OR TRIM(NEW.justificativa_atraso_paralisacao) = ''
       )
    THEN
        RAISE EXCEPTION
            'Obras atrasadas ou paralisadas devem possuir justificativa.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_verificar_justificativa_obra
BEFORE INSERT OR UPDATE ON obra_publica
FOR EACH ROW
EXECUTE FUNCTION verificar_justificativa_obra();


-- ------------------------------------------------------------------------------
-- 2. VIEWS (Relatórios Virtuais)
-- ------------------------------------------------------------------------------

-- VIEW 01 - Relatório geral das obras públicas

CREATE OR REPLACE VIEW vw_relatorio_obras AS
SELECT
    o.id_obra,
    o.nome AS nome_obra,
    o.descricao,
    o.municipio,
    o.endereco,
    o.situacao_atual,
    o.data_inicio,
    o.previsao_conclusao,
    o.valor_total_contratado,
    o.percentual_execucao,
    e.nome_empresa,
    op.nome AS orgao_responsavel,
    a.nome AS administrador_responsavel
FROM obra_publica o
JOIN empresa e
    ON o.id_empresa = e.id_empresa
JOIN orgao_publico op
    ON o.id_orgao = op.id_orgao
JOIN administrador a
    ON o.id_admin = a.id_admin;


-- VIEW 02 - Relatório financeiro das obras públicas

CREATE OR REPLACE VIEW vw_relatorio_financeiro AS
SELECT
    o.id_obra,
    o.nome AS nome_obra,
    o.municipio,
    o.valor_total_contratado,
    COALESCE(SUM(p.valor_pago), 0) AS total_pago,
    o.valor_total_contratado -
        COALESCE(SUM(p.valor_pago), 0) AS saldo_restante,
    ROUND(
        COALESCE(SUM(p.valor_pago), 0) * 100 /
        NULLIF(o.valor_total_contratado, 0),
        2
    ) AS percentual_financeiro
FROM obra_publica o
LEFT JOIN pagamento p
    ON o.id_obra = p.id_obra
GROUP BY
    o.id_obra,
    o.nome,
    o.municipio,
    o.valor_total_contratado;


-- VIEW 03 - Relatório de obras atrasadas e paralisadas

CREATE OR REPLACE VIEW vw_obras_irregulares AS
SELECT
    o.id_obra,
    o.nome AS nome_obra,
    o.municipio,
    o.situacao_atual,
    o.previsao_conclusao,
    o.percentual_execucao,
    o.justificativa_atraso_paralisacao,
    e.nome_empresa,
    op.nome AS orgao_responsavel
FROM obra_publica o
JOIN empresa e
    ON o.id_empresa = e.id_empresa
JOIN orgao_publico op
    ON o.id_orgao = op.id_orgao
WHERE LOWER(o.situacao_atual)
    IN ('atrasada', 'paralisada');


-- ------------------------------------------------------------------------------
-- 3. INDEXES (Otimização de Performance)
-- ------------------------------------------------------------------------------

-- Índices para acelerar pesquisas de obras públicas

CREATE INDEX idx_obra_nome
ON obra_publica(nome);

CREATE INDEX idx_obra_municipio
ON obra_publica(municipio);

CREATE INDEX idx_obra_situacao
ON obra_publica(situacao_atual);

-- Índices para acelerar consultas por empresa e órgão público

CREATE INDEX idx_obra_empresa_fk
ON obra_publica(id_empresa);

CREATE INDEX idx_obra_orgao_fk
ON obra_publica(id_orgao);

-- Índices para acelerar consultas financeiras

CREATE INDEX idx_pagamento_obra_fk
ON pagamento(id_obra);

CREATE INDEX idx_medicao_obra_fk
ON medicao(id_obra);

-- Índices para acelerar consultas de contratos e fotos

CREATE INDEX idx_contrato_obra_fk
ON contrato(id_obra);

CREATE INDEX idx_foto_obra_fk
ON foto_obra(id_obra);

-- Índice para acelerar consultas ao histórico de pesquisa

CREATE INDEX idx_historico_cidadao_fk
ON historico_pesquisa(id_cidadao);

COMMIT;
