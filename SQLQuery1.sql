create database estoque;
 
USE estoque;

CREATE TABLE fornecedores(
id_fornecedor INT PRIMARY KEY IDENTITY(1,1), 
razao_social VARCHAR (100)NOT NULL,
cnpj CHAR(18) UNIQUE,
email VARCHAR(100)UNIQUE,
telefone VARCHAR(20)
);

 CREATE TABLE categorias(
 id_categoria INT PRIMARY KEY IDENTITY(1,1),
 nome_categoria VARCHAR(50) UNIQUE
 );


 CREATE TABLE  produtos(
 id_produtos INT PRIMARY KEY IDENTITY(1,1),
 nome_produto VARCHAR(100),
 codigo_barras VARCHAR(30) UNIQUE,
 preco DECIMAL(10,2),
 quantidade_estoque INT,
 id_categorias INT,
 id_fornecedor INT,
foreign key (id_categorias) references categorias (id_categoria),
foreign key (id_fornecedor) references fornecedores (id_fornecedor),
 );


 CREATE TABLE  fucionarios(
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE
);