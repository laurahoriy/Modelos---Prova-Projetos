create database projeto_nome_time_bd;
use projeto_nome_time_bd;

create table Produto(
ID_produto integer primary key auto_increment,
nome varchar (255),
marca varchar (255),
modelo varchar (255),
compatibilidade varchar (255),
imagem varchar (255),
precoCompra varchar (255),
precoVenda varchar (255),
quantMinima varchar (255),
ano_fabricacao integer
);

create table Estoque (
ID_estoque integer primary key auto_increment,
Id_produto integer,
quantidade integer,
data_entrada date,
data_saida date,
foreign key (ID_produto) references Produto (ID_produto)
);

create table Cliente (
ID_cadastro integer primary key auto_increment,
nome varchar (255),
senha varchar (255),
email varchar (255)
);

insert into Produto (ID_produto, nome, marca, modelo, compatibilidade, imagem, precoCompra, precoVenda, quantMinima, ano_fabricacao)
			values (1, 'Kit Embreagem', 'LUK', 'Com rolamento', 'Embreagem', 'URL', '250.00', '300.00', 1, 2024), 
				   (2, 'Kit Rodas', 'Toyota', 'Altis Premium', 'Corolla Hybrid', 'URL', '490.00', '500.00', 2, 2025),
                   (3, 'Película Repelente Retrovisor', 'Toyota', 'SRX Plus AT', 'Hilux cabine dupla','URL', '220.00', '250.00', 3, 2024);

select * from Produto;

insert into Estoque (ID_estoque, ID_produto, quantidade, data_entrada, data_saida) 
				values (1, 1, 50, '2025-11-01', '2025-12-01'),
				       (2, 2, 60, '2025-10-01', '2025-11-01'),
                       (3, 3, 70, '2025-09-01', '2025-10-01');

select * from Estoque;
				
insert into Cliente (ID_cadastro, nome, senha, email)
			values (1, 'Laura', '1234', 'laura@gmail.com'),
				   (2, 'Lucas', '1111', 'lucas@gmail.com'),
                   (3, 'Bruno', '2222', 'bruno@gmail.com');

select * from Cliente;





