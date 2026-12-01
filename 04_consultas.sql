-- Projeto Final de Banco de Dados I
-- Consultas DQL (executar sobre a carga inicial de 03_dados.sql)

-- Q01: Quais circuitos permanentes possuem extensão maior que 5.0 km?
SELECT id_circuito, nome, pais, extensao_km, tipo_circuito
FROM circuito
WHERE tipo_circuito = 'Permanente'
  AND extensao_km > 5.000;

-- Q02: Quais pilotos de Brasil, Italia ou Reino Unido usam número de carro entre 1 e 25?
SELECT id_piloto, nome, numero_carro, nacionalidade
FROM piloto
WHERE nacionalidade IN ('Brasil', 'Italia', 'Reino Unido')
  AND numero_carro BETWEEN 1 AND 25;

-- Q03: Quais corridas têm 'Brasil' ou 'Italia' no nome do Grande Prêmio?
SELECT id_corrida, nome_gp, data_corrida, voltas
FROM corrida
WHERE nome_gp ILIKE '%Brasil%'
   OR nome_gp ILIKE '%Italia%';

-- Q04: Quais registros de resultado representam abandonos (posição de chegada nula)?
SELECT id_corrida, id_piloto, posicao_largada, posicao_chegada, pontos
FROM resultado
WHERE posicao_chegada IS NULL;

-- Q05: Quais são os 3 circuitos com maior extensão em quilômetros?
SELECT nome, pais, extensao_km
FROM circuito
ORDER BY extensao_km DESC
LIMIT 3;

-- Q06: Quais pilotos estão cadastrados e qual é a equipe e país-sede de cada um?
SELECT p.nome AS piloto, p.numero_carro, e.nome AS equipe, e.pais AS pais_equipe
FROM piloto p
INNER JOIN equipe e ON e.id_equipe = p.id_equipe
ORDER BY e.nome, p.nome;

-- Q07: Relatório completo dos resultados por Grande Prêmio, temporada, circuito, piloto e equipe
SELECT
    t.ano,
    c.nome_gp,
    ci.nome AS circuito,
    ci.pais,
    p.nome AS piloto,
    e.nome AS equipe,
    r.posicao_largada,
    r.posicao_chegada,
    r.pontos
FROM resultado r
INNER JOIN corrida c ON c.id_corrida = r.id_corrida
INNER JOIN temporada t ON t.id_temporada = c.id_temporada
INNER JOIN circuito ci ON ci.id_circuito = c.id_circuito
INNER JOIN piloto p ON p.id_piloto = r.id_piloto
INNER JOIN equipe e ON e.id_equipe = p.id_equipe
ORDER BY c.data_corrida, r.posicao_largada;

-- Q08: Quais circuitos cadastrados já sediaram corridas e quais ainda não possuem corridas vinculadas?
SELECT
    ci.id_circuito,
    ci.nome AS circuito,
    ci.pais,
    c.nome_gp,
    c.data_corrida
FROM circuito ci
LEFT JOIN corrida c ON c.id_circuito = ci.id_circuito
ORDER BY ci.id_circuito, c.data_corrida;

-- Q09: Classificação de pilotos com total de pontos, corridas disputadas, média de pontos e melhor chegada
SELECT
    p.nome AS piloto,
    COUNT(r.id_corrida) AS corridas_disputadas,
    SUM(r.pontos) AS total_pontos,
    ROUND(AVG(r.pontos), 2) AS media_pontos,
    MIN(r.posicao_chegada) AS melhor_chegada
FROM resultado r
INNER JOIN piloto p ON p.id_piloto = r.id_piloto
GROUP BY p.id_piloto, p.nome
ORDER BY total_pontos DESC;

-- Q10: Classificação de construtores com pontuação total, participações, média e maior pontuação por prova
SELECT
    e.nome AS equipe,
    COUNT(r.id_corrida) AS participacoes,
    SUM(r.pontos) AS total_pontos,
    ROUND(AVG(r.pontos), 2) AS media_pontos,
    MAX(r.pontos) AS maior_pontuacao
FROM resultado r
INNER JOIN piloto p ON p.id_piloto = r.id_piloto
INNER JOIN equipe e ON e.id_equipe = p.id_equipe
GROUP BY e.id_equipe, e.nome
ORDER BY total_pontos DESC;

-- Q11: Quais equipes acumularam mais de 40 pontos no total?
SELECT
    e.nome AS equipe,
    SUM(r.pontos) AS total_pontos
FROM resultado r
INNER JOIN piloto p ON p.id_piloto = r.id_piloto
INNER JOIN equipe e ON e.id_equipe = p.id_equipe
GROUP BY e.id_equipe, e.nome
HAVING SUM(r.pontos) > 40
ORDER BY total_pontos DESC;

-- Q12: Quais pilotos têm pontuação total acima da média geral de pontuação dos pilotos que correram?
SELECT
    p.nome AS piloto,
    e.nome AS equipe,
    SUM(r.pontos) AS total_pontos
FROM resultado r
INNER JOIN piloto p ON p.id_piloto = r.id_piloto
INNER JOIN equipe e ON e.id_equipe = p.id_equipe
GROUP BY p.id_piloto, p.nome, e.nome
HAVING SUM(r.pontos) > (
    SELECT AVG(pontos_piloto)
    FROM (
        SELECT SUM(pontos) AS pontos_piloto
        FROM resultado
        GROUP BY id_piloto
    ) AS totais
)
ORDER BY total_pontos DESC;
