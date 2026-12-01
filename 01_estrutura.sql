-- Projeto Final de Banco de Dados I
-- Sistema de Gestão de Dados Desportivos do Campeonato Mundial de Fórmula 1

CREATE DATABASE SGDF1;
\c sgdf1

-- 1. Tabela temporada

CREATE TABLE temporada (
    id_temporada    INTEGER NOT NULL,
    ano INTEGER NOT NULL,
    nome    VARCHAR(100) NOT NULL,

    CONSTRAINT pk_temporada PRIMARY KEY (id_temporada),
    CONSTRAINT uq_temporada_ano UNIQUE (ano),
    CONSTRAINT ck_temporada_ano CHECK (ano >= 1950)
);


-- 2. Tabela circuito

CREATE TABLE circuito (
    id_circuito INTEGER NOT NULL,
    nome    VARCHAR(100) NOT NULL,
    pais    VARCHAR(60) NOT NULL,
    extensao_km NUMERIC(5,3) NOT NULL,

    CONSTRAINT pk_circuito PRIMARY KEY (id_circuito),
    CONSTRAINT uq_circuito_nome UNIQUE (nome),
    CONSTRAINT ck_circuito_extensao_km CHECK (extensao_km > 0)
);


-- 3. Tabela: equipe

CREATE TABLE equipe (
    id_equipe   INTEGER NOT NULL,
    nome    VARCHAR(100) NOT NULL,
    pais    VARCHAR(60) NOT NULL,

    CONSTRAINT pk_equipe PRIMARY KEY (id_equipe),
    CONSTRAINT uq_equipe_nome UNIQUE (nome),
    CONSTRAINT ck_equipe_nome_nao_vazio CHECK (TRIM(nome) <> ''),
    CONSTRAINT ck_equipe_pais_nao_vazio CHECK (TRIM(pais) <> '')
);


-- 4. Tabela: piloto

CREATE TABLE piloto (
    id_piloto   INTEGER NOT NULL,
    id_equipe   INTEGER NOT NULL,
    nome    VARCHAR(100) NOT NULL,
    numero_carro    INTEGER NOT NULL,
    nacionalidade   VARCHAR(60) NOT NULL,

    CONSTRAINT pk_piloto PRIMARY KEY (id_piloto),
    CONSTRAINT uq_piloto_numero_carro UNIQUE (numero_carro),
    CONSTRAINT ck_piloto_numero_carro CHECK (numero_carro BETWEEN 1 AND 99),
    CONSTRAINT fk_piloto_equipe FOREIGN KEY (id_equipe)
        REFERENCES equipe (id_equipe)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


-- 5. Tabela: corrida

CREATE TABLE corrida (
    id_corrida  INTEGER NOT NULL,
    id_temporada    INTEGER NOT NULL,
    id_circuito INTEGER NOT NULL,
    nome_gp VARCHAR(100) NOT NULL,
    data_corrida    DATE NOT NULL,
    voltas  INTEGER NOT NULL,

    CONSTRAINT pk_corrida PRIMARY KEY (id_corrida),
    CONSTRAINT ck_corrida_voltas CHECK (voltas > 0),
    CONSTRAINT fk_corrida_temporada FOREIGN KEY (id_temporada)
        REFERENCES temporada (id_temporada)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_corrida_circuito FOREIGN KEY (id_circuito)
        REFERENCES circuito (id_circuito)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


-- 6. Tabela: resultado

CREATE TABLE resultado (
    id_corrida  INTEGER NOT NULL,
    id_piloto   INTEGER NOT NULL,
    posicao_largada INTEGER NOT NULL,
    posicao_chegada INTEGER,
    pontos  INTEGER NOT NULL,

    CONSTRAINT pk_resultado PRIMARY KEY (id_corrida, id_piloto),
    CONSTRAINT ck_resultado_posicao_largada CHECK (posicao_largada >= 1),
    CONSTRAINT ck_resultado_posicao_chegada CHECK (posicao_chegada IS NULL OR posicao_chegada >= 1),
    CONSTRAINT ck_resultado_pontos CHECK (pontos >= 0),
    CONSTRAINT fk_resultado_corrida FOREIGN KEY (id_corrida)
        REFERENCES corrida (id_corrida)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_resultado_piloto FOREIGN KEY (id_piloto)
        REFERENCES piloto (id_piloto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
