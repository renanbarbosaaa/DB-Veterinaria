drop database if exists Veterinaria;
create database Veterinaria;
use Veterinaria;

create table login(
IdLogin int primary key auto_increment,
loginUser varchar(50) not null,
senha varchar(10) not null,
tipo varchar(10) not null
);

create table cliente(
idCli int primary key auto_increment,
nomeCli varchar(50) not null,
telCli varchar(13) not null,
emailCli varchar(50) not null
);

create table tipoAnimal(
idTipo int primary key auto_increment,
nomeTipo varchar(10) not null
);

create table racaAnimal(
idRaca int primary key auto_increment,
idTipo int not null,
nomeRaca varchar(10) not null,
foreign key (idTipo) references tipoAnimal(idTipo)
);

create table animal(
IdAni int primary key auto_increment,
nomeAni varchar(50) not null,
IdRaca int not null,
IdCli int not null,
foreign key (IdRaca) references racaAnimal(idRaca),
foreign key (IdCli) references cliente(idCli)
);

insert into login(loginUser, senha, tipo)
	values("Admin", "1234", "Admin"),
		  ("Colaborador", "654321", "Comum"),
          ("Gerente", "123456", "Comum");
          
 select * from login;

select * from login where idLogin = 3;

update login set loginUser = "Colaborador", 
senha = "654321", 
tipo = "comum" 
where idLogin = 3;

delete from login where idLogin = 2;

insert into cliente(nomeCli, telCli, emailCli)
			values("Renan", "11933992283", "renan@gmail.com"),
				  ("Luiz", "11934522334", "luiz@gmail.com"),
                  ("Carlos", "11933667890", "carlos@gmail.com");
                  
select * from cliente;

insert into tipoAnimal(nomeTipo)
		values("Cachorro"),("Gato"),
         ("Pássaro"),("Cabra");
         
select * from tipoAnimal;

insert into racaAnimal(IdTipo, nomeRaca)
			values(2, "Angora"), (2, "Persa"),
            (1, "Pincher"),(1, "Vira-lata");
            
            
update tipoAnimal set nomeTipo = "Iguana" where IdTipo = 5;

-- INSERT (Create) 
insert into animal(nomeAni, IdRaca, IdCli)
	values("thor", 3, 1),
		  ("floquinho", 1, 2),
          ("bixano", 4, 3),
          ("tob", 3, 1);

-- SELECT 
select * from animal;

-- SELECT por ID 
select * from animal where IdAni = 3;

-- UPDATE (Update) 
update animal set 
    nomeAni = "xuxu"
where IdAni = 2;

-- DELETE (Delete) 
delete from animal where IdAni = 4;

select t1.IdAni as 'Código', t2.nomeCli as 'Cliente',
t1.nomeAni as 'Animal',
t4.nomeTipo as 'Tipo de Animal',
t3.nomeRaca as 'Raça'
from animal as t1
inner join Cliente as t2 on t1.IdCli = t2.IdCli
inner join racaAnimal as t3 on t1.IdRaca = t3.IdRaca
inner join TipoAnimal as t4 on t4.IdTipo = t3.IdTipo;