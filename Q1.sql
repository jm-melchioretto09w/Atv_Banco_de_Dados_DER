drop database lojinha;
create database lojinha;
use lojinha;

CREATE TABLE CLIENTES (
    cpf_cliente CHAR(11) PRIMARY KEY,
    nome VARCHAR(128) NOT NULL,
    idade TINYINT
);

CREATE TABLE FUNCIONARIOS (
    cpf_funcionario CHAR(11) PRIMARY KEY,
    nome VARCHAR(128) NOT NULL,
    salario DECIMAL(19 , 4 ) NOT NULL,
    turno CHAR(1),
    fk_depto INT
    -- não faz a reference da fk porque a tabela ainda não existe
);

create table DEPARTAMENTO(
	id_depto int primary key auto_increment,
    qtd_funcionarios int,
    salario_medio decimal(19,4),
    fk_cpf_funcionario char(11),
    foreign key (fk_cpf_funcionario) references FUNCIONARIOS (cpf_funcionario)
);

ALTER TABLE FUNCIONARIOS
ADD CONSTRAINT FK_DEPTO
FOREIGN KEY (fk_depto) REFERENCES DEPARTAMENTO (id_depto);

CREATE TABLE COMPRAS (
    id_compras INT PRIMARY KEY AUTO_INCREMENT,
    valor DECIMAL(19, 4) NOT NULL,
    data_compra DATE NOT NULL,
    fk_cpf_cliente CHAR(11) NOT NULL,
    FOREIGN KEY (fk_cpf_cliente)
        REFERENCES CLIENTES (cpf_cliente)
);

create table RESPONSAVEL(
	id_responsavel int primary key auto_increment,
    pontuacao tinyint,
    fk_cpf_funcionario char(11) NOT NULL,
    fk_cpf_cliente char(11),
    fk_compra int,
    foreign key (fk_cpf_funcionario) references FUNCIONARIOS (cpf_funcionario),
    foreign key (fk_cpf_cliente) references CLIENTES (cpf_cliente),
    foreign key (fk_compra) references COMPRAS (id_compras)

);

CREATE TABLE PRODUTO (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(128),
    preco DECIMAL(19, 4)
);

CREATE TABLE CARRINHO (
    id_carrinho INT PRIMARY KEY AUTO_INCREMENT,
    qtd_itens TINYINT,
    fk_compras INT NOT NULL,
    fk_produtos INT NOT NULL,
    FOREIGN KEY (fk_compras)
        REFERENCES COMPRAS (id_compras),
    FOREIGN KEY (fk_produtos)
        REFERENCES PRODUTO (id_produto)
);

CREATE TABLE ESTOQUE (
    id_estoque INT PRIMARY KEY AUTO_INCREMENT,
    tipo_produto VARCHAR(64) NOT NULL,
    espaco_disponivel INT NOT NULL,
    custo_armaz DECIMAL(19 , 4 ),
    fk_produto INT NOT NULL,
    FOREIGN KEY (fk_produto)
        REFERENCES PRODUTO (id_produto)
);

CREATE TABLE FORNECEDOR (
    id_fornecedor INT PRIMARY KEY AUTO_INCREMENT,
    nivel_confianca DECIMAL(5 , 2 ),
    custo DECIMAL(19 , 4 ),
    fk_cpf_funcionario CHAR(11),
    fk_estoque INT NOT NULL,
    FOREIGN KEY (fk_cpf_funcionario)
        REFERENCES FUNCIONARIOS (cpf_funcionario),
    FOREIGN KEY (fk_estoque)
        REFERENCES ESTOQUE (id_estoque)
);

CREATE TABLE FORNECIMENTO (
    id_fornecimento INT PRIMARY KEY AUTO_INCREMENT,
    qtd_itens INT,
    horario_reestoque TIMESTAMP,
    fk_fornecedor INT NOT NULL,
    fk_estoque INT NOT NULL,
    FOREIGN KEY (fk_fornecedor)
        REFERENCES FORNECEDOR (id_fornecedor),
    FOREIGN KEY (fk_estoque)
        REFERENCES ESTOQUE (id_estoque)
);