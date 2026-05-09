create database manutencao_industrial;
use manutencao_industrial;

CREATE TABLE MAQUINAS (
    id_maq INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome VARCHAR(64) NOT NULL,
    setor VARCHAR(64) NOT NULL,
    data_adiquirido DATE NOT NULL
);

CREATE TABLE TECNICOS (
    cpf CHAR(11) PRIMARY KEY NOT NULL,
    nome VARCHAR(128) NOT NULL,
    especialidade VARCHAR(256) DEFAULT 'não há'
);

CREATE TABLE ORDEM_SERVICO (
    id_os INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    fk_maq INT NOT NULL,
    fk_tec INT NOT NULL,
    data_aberto DATE NOT NULL,
    data_fechado DATE,
    situacao VARCHAR(256) NOT NULL
);

CREATE TABLE REGISTRO_MANUTENCAO (
    id_rm INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    tempo_horas FLOAT NOT NULL,
    descricao TEXT,
    fk_os INT NOT NULL,
    FOREIGN KEY (fk_os)
        REFERENCES ORDEM_SERVICO (id_os)
);

CREATE TABLE ESTOQUE (
    id_stq INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome_peca VARCHAR(32) NOT NULL,
    qtd_disponivel INT NOT NULL,
    qtd_min INT NOT NULL
);

CREATE TABLE PECA_ATUAL (
    fk_os INT NOT NULL,
    fk_stq INT NOT NULL,
    qtd_pecas INT NOT NULL,
    preco_pecas DECIMAL(19 , 4 ) NOT NULL,
    PRIMARY KEY (fk_os , fk_stq)
);