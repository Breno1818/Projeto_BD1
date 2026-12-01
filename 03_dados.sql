-- Projeto Final de Banco de Dados I
-- Carga inicial de dados

-- 1. Temporadas
INSERT INTO temporada (id_temporada, ano, nome) VALUES
(1, 2021, 'Campeonato Mundial F1 2021'),
(2, 2022, 'Campeonato Mundial F1 2022'),
(3, 2023, 'Campeonato Mundial F1 2023'),
(4, 2024, 'Campeonato Mundial F1 2024'),
(5, 2025, 'Campeonato Mundial F1 2025');

-- 2. Circuitos
INSERT INTO circuito (id_circuito, nome, pais, extensao_km, tipo_circuito) VALUES
(1, 'Autodromo Jose Carlos Pace', 'Brasil', 4.309, 'Permanente'),
(2, 'Circuit de Monaco', 'Monaco', 3.337, 'Rua'),
(3, 'Autodromo Nazionale Monza', 'Italia', 5.793, 'Permanente'),
(4, 'Albert Park Circuit', 'Australia', 5.278, 'Hibrido'),
(5, 'Suzuka International Racing Course', 'Japao', 5.807, 'Permanente'),
(6, 'Autodromo Internacional do Algarve', 'Portugal', 4.653, 'Permanente');

-- 3. Equipes
INSERT INTO equipe (id_equipe, nome, pais) VALUES
(1, 'Scuderia Ferrari', 'Italia'),
(2, 'McLaren', 'Reino Unido'),
(3, 'Red Bull Racing', 'Austria'),
(4, 'Mercedes-AMG Petronas', 'Alemanha'),
(5, 'Kick Sauber', 'Suica'),
(6, 'Aston Martin', 'Reino Unido');

-- 4. Pilotos
INSERT INTO piloto (id_piloto, id_equipe, nome, numero_carro, nacionalidade) VALUES
(1, 1, 'Charles Leclerc', 16, 'Monaco'),
(2, 1, 'Lewis Hamilton', 44, 'Reino Unido'),
(3, 2, 'Lando Norris', 4, 'Reino Unido'),
(4, 2, 'Oscar Piastri', 81, 'Australia'),
(5, 3, 'Max Verstappen', 1, 'Paises Baixos'),
(6, 3, 'Yuki Tsunoda', 22, 'Japao'),
(7, 4, 'George Russell', 63, 'Reino Unido'),
(8, 4, 'Kimi Antonelli', 12, 'Italia'),
(9, 5, 'Gabriel Bortoleto', 5, 'Brasil'),
(10, 5, 'Nico Hulkenberg', 27, 'Alemanha');

-- 5. Corridas
INSERT INTO corrida (id_corrida, id_temporada, id_circuito, nome_gp, data_corrida, voltas) VALUES
(1, 4, 1, 'GP do Brasil 2024', '2024-11-03', 69),
(2, 4, 2, 'GP de Monaco 2024', '2024-05-26', 78),
(3, 4, 3, 'GP da Italia 2024', '2024-09-08', 53),
(4, 5, 4, 'GP da Australia 2025', '2025-03-16', 58),
(5, 5, 5, 'GP do Japao 2025', '2025-04-06', 53),
(6, 5, 1, 'GP do Brasil 2025', '2025-11-09', 71);

-- 6. Resultados
INSERT INTO resultado (id_corrida, id_piloto, posicao_largada, posicao_chegada, pontos) VALUES
(1, 1, 1, 1, 25.0),
(1, 3, 2, 2, 18.0),
(1, 5, 3, 3, 15.0),
(1, 2, 4, NULL, 0.0),

(2, 3, 1, 1, 25.0),
(2, 1, 2, 2, 18.0),
(2, 7, 3, 3, 15.0),
(2, 8, 4, 4, 12.0),

(3, 2, 1, 1, 12.5),
(3, 1, 2, 2, 9.0),
(3, 4, 3, 3, 7.5),
(3, 6, 4, NULL, 0.0),

(4, 1, 1, 1, 25.0),
(4, 5, 2, 2, 18.0),
(4, 3, 3, 3, 15.0),

(5, 3, 1, 1, 25.0),
(5, 5, 2, 2, 18.0),
(5, 7, 3, NULL, 0.0);
