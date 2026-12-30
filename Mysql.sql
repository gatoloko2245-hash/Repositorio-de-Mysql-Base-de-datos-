create database Holamundo;
show databases;
use Holamundo;
create table animales(
id int,
animal varchar(250),
estado varchar(250),
primary key (id)
);

-- insert into animales (animal, estado) values ("chanchito", "feliz");
-- esta linea no sera comentada con las dos --
alter table animales modify column id int auto_increment; 

show create table animales;

CREATE TABLE `animales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `animal` varchar(250) DEFAULT NULL,
  `estado` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

insert into animales (animal, estado) values ("chanchito", "feliz");
insert into animales (animal, estado) values ("dragon", "feliz");
insert into animales (animal, estado) values ("felipe", "triste");

select * from animales; -- el from indica que cual queremos nosotros de nuestra tabla.
select * from animales where id = 6; -- el where sirve para para escoger la id con el cual queremos nosotros.
select * from animales where estado = "feliz"; -- igual forma sirve de esta forma de buscar con un string.
select * from animales where estado = "feliz" and animal = "chanchito"; -- tambien podemos ser mas especificos ala hora de buscar agragando con el and.

update animales set estado = "feliz" where id = 3; -- con update sirve para poder actualizar nuestra tabla y el set indicar en donde.

select * from animales;

delete from animales where animal = "chanchito";

delete from animales where id = 1;

create table user(
id int not null auto_increment,
name varchar (100) not null,
edad int not null,
email varchar (100) not null,
primary key (id)
);

insert into user (name, edad, email) values ("Oscar", 25, "oscar@gmail.com");
insert into user (name, edad, email) values ("lola", 26, "lola@gmail.com");
insert into user (name, edad, email) values ("chanchito", 10, "chanchito@gmail.com");

