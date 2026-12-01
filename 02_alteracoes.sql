-- Projeto Final de Banco de Dados I
-- Alterações estruturais (executar uma vez após 01_estrutura.sql)

-- 1. Adiciona tipo_circuito na tabela circuito
ALTER TABLE circuito
    ADD COLUMN tipo_circuito VARCHAR(20) NOT NULL DEFAULT 'Permanente';

ALTER TABLE circuito
    ADD CONSTRAINT ck_circuito_tipo
    CHECK (tipo_circuito IN ('Permanente', 'Rua', 'Hibrido'));

-- 2. Altera o tipo de pontos na tabela resultado para permitir decimais
ALTER TABLE resultado
    ALTER COLUMN pontos TYPE NUMERIC(5,1);

-- 3. Impede dois pilotos na mesma posição de largada na mesma corrida
ALTER TABLE resultado
    ADD CONSTRAINT uq_resultado_corrida_largada
    UNIQUE (id_corrida, posicao_largada);
