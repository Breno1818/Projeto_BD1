-- Projeto Final de Banco de Dados I
-- Operações DML de atualização e exclusão (executar após 04_consultas.sql)

-- UPDATE 1: Alteração individual (transferência de equipe do piloto Gabriel Bortoleto)
SELECT id_piloto, nome, id_equipe
FROM piloto
WHERE id_piloto = 9;

UPDATE piloto
SET id_equipe = 6
WHERE id_piloto = 9;

SELECT id_piloto, nome, id_equipe
FROM piloto
WHERE id_piloto = 9;

-- UPDATE 2: Alteração de vários registros por condição (ajuste de voltas nas corridas de 2025 com menos de 60 voltas)
SELECT id_corrida, nome_gp, voltas
FROM corrida
WHERE id_temporada = 5 AND voltas < 60;

UPDATE corrida
SET voltas = 55
WHERE id_temporada = 5 AND voltas < 60;

SELECT id_corrida, nome_gp, voltas
FROM corrida
WHERE id_temporada = 5 AND voltas < 60;

-- UPDATE 3: Alteração com cálculo (ponto bônus de volta mais rápida para vencedores das corridas 1 e 2)
SELECT id_corrida, id_piloto, posicao_chegada, pontos
FROM resultado
WHERE id_corrida IN (1, 2) AND posicao_chegada = 1;

UPDATE resultado
SET pontos = pontos + 1.0
WHERE id_corrida IN (1, 2) AND posicao_chegada = 1;

SELECT id_corrida, id_piloto, posicao_chegada, pontos
FROM resultado
WHERE id_corrida IN (1, 2) AND posicao_chegada = 1;

-- DELETE 1: Exclusão individual de piloto sem resultados registrados
SELECT id_piloto, nome, numero_carro
FROM piloto
WHERE id_piloto = 10;

DELETE FROM piloto
WHERE id_piloto = 10;

SELECT id_piloto, nome, numero_carro
FROM piloto
WHERE id_piloto = 10;

-- DELETE 2: Exclusão por condição de circuito sem corridas vinculadas
SELECT id_circuito, nome, pais
FROM circuito
WHERE pais = 'Portugal';

DELETE FROM circuito
WHERE pais = 'Portugal';

SELECT id_circuito, nome, pais
FROM circuito
WHERE pais = 'Portugal';

-- DELETE 3: Exclusão demonstrando tratamento de dependências (ON DELETE CASCADE de corrida para resultado)
SELECT id_corrida, nome_gp
FROM corrida
WHERE id_corrida = 3;

SELECT id_corrida, id_piloto, posicao_chegada, pontos
FROM resultado
WHERE id_corrida = 3;

DELETE FROM corrida
WHERE id_corrida = 3;

SELECT id_corrida, nome_gp
FROM corrida
WHERE id_corrida = 3;

SELECT id_corrida, id_piloto, posicao_chegada, pontos
FROM resultado
WHERE id_corrida = 3;
