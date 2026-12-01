-- Projeto Final de Banco de Dados I
-- Testes de integridade (executar individualmente; todos devem ser rejeitados pelo PostgreSQL)

-- T01: Duplicidade de valor único (viola uq_piloto_numero_carro - número 16 já cadastrado)
INSERT INTO piloto (id_piloto, id_equipe, nome, numero_carro, nacionalidade)
VALUES (99, 1, 'Piloto Teste', 16, 'Brasil');

-- T02: Referência a registro inexistente (viola fk_piloto_equipe - equipe 999 não existe)
INSERT INTO piloto (id_piloto, id_equipe, nome, numero_carro, nacionalidade)
VALUES (98, 999, 'Piloto Sem Equipe', 99, 'Brasil');

-- T03: Ausência de valor obrigatório (viola NOT NULL na coluna pais de circuito)
INSERT INTO circuito (id_circuito, nome, pais, extensao_km, tipo_circuito)
VALUES (99, 'Circuito Teste', NULL, 4.500, 'Permanente');

-- T04: Violação de restrição CHECK (viola ck_temporada_ano - ano menor que 1950)
INSERT INTO temporada (id_temporada, ano, nome)
VALUES (99, 1940, 'Campeonato Invalido 1940');

-- T05: Restrição de exclusão com dependentes (viola ON DELETE RESTRICT em fk_piloto_equipe)
DELETE FROM equipe
WHERE id_equipe = 1;
