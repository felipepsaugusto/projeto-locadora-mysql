create database locadora;
use locadora;

create table cliente(
id int not null auto_increment,
nome varchar(30) not null,
data_nascimento date not null,
primary key(id)
);

alter table cliente engine = 'InnoDB',
change column id idcliente int not null auto_increment;

create table filme(
idfilme int not null auto_increment,
titulo varchar(20) not null,
genero varchar(10),
ano_lancamento year,
primary key(idfilme)
)engine = 'InnoDB';

create table aluguel(
id_aluguel int not null auto_increment,
id_cliente int,
id_filme int,
data_aluguel date,
data_devolucao date,
primary key(id_aluguel),
foreign key(id_cliente) references cliente(idcliente),
foreign key(id_filme) references filme(idfilme)
)engine = 'InnoDB';

insert into cliente (nome, data_nascimento) values
('Roberto Augusto', '2000-12-24'),
('Gertrudes Guimarães', '1980-08-20'),
('Fabio Camargo', '1999-07-01'),
('Miguel do Carmo', '2005-01-25'),
('Roberto da Silva', '2008-08-09'),
('Felipe Moura', '2004-01-24'),
('Julio Robert', '1995-04-03'),
('Gepeto Augusto', '1991-03-28'),
('Mario Adalberto', '1992-05-29'),
('Eliana Guilia', '2001-01-28');

insert into filme (titulo, genero, ano_lancamento) values
('Crepusculo', 'Comédia', '2003'),
('Jogos Mortais', 'Suspense', '2004'),
('American Pie', 'Comédia', '2000'),
('Exterminador do Futuro', 'Ação', '1990'),
('Exterminador do Futuro 2', 'Ação', '1993'),
('O Chamado', 'Terror', '2001'),
('O Grito', 'Terror', '2002'),
('O Colecionador de Corpos', 'Suspense', '2005'),
('A Hora do Rush', 'Comédia', '2000'),
('Espiritos', 'Terror', '2002'),
('Ju-On', 'Terror', '1999');

Insert into aluguel (id_cliente, id_filme, data_aluguel, data_devolucao) values
(1, 6, '2006-03-25', '2006-03-29'),
(1, 7, '2006-03-25', '2006-03-29'),
(5, 2, '2006-04-02', '2006-04-03'),
(8, 3, '2006-05-20', '2006-05-23'),
(3, 11, '2007-01-02', NULL),
(3, 10, '2007-01-02', NULL),
(9, 10, '2006-12-25', '2007-01-02'),
(3, 9, '2007-02-01', NULL),
(3, 9, '2006-12-20', '2006-12-25'),
(1, 3, '2006-11-18', '2006-11-22'),
(1, 1, '2005-12-12', '2005-12-13'),
(3, 1, '2005-03-06', '2005-03-07'),
(10, 11, '2006-03-05', '2006-03-08'),
(10, 10, '2007-01-01', NULL);

select * from cliente;

select genero, count(*) from filme
group by genero
order by genero asc;

select c.idcliente, c.nome, a.id_aluguel, a.data_aluguel from cliente as c join aluguel as a
on c.idcliente = a.id_cliente
where a.data_aluguel > '2006-01-01';

select c.idcliente, c.nome, a.id_aluguel, a.data_aluguel, a.data_devolucao from aluguel as a join cliente as c
on c.idcliente = a.id_cliente
where a.data_devolucao is null;

select count(*), c.nome, a.id_aluguel from cliente as c join aluguel as a
on c.idcliente = a.id_cliente
group by c.nome
having count(*) > 2
order by c.nome asc;

select count(*), c.nome from cliente as c join aluguel as a
on c.idcliente = a.id_cliente
group by c.nome
order by c.nome asc; 

select f.titulo, count(*) from filme as f join aluguel as a
on f.idfilme = a.id_filme
group by f.titulo
order by count(*) desc
limit 1;

select * from aluguel right join cliente
on cliente.idcliente = aluguel.id_cliente
where aluguel.id_aluguel is null;

select c.nome, f.titulo, a.data_aluguel from cliente as c join filme as f join aluguel as a
on c.idcliente = a.id_cliente and a.id_filme = f.idfilme
order by c.nome asc;

