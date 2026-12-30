use Holamundo;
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

select * from user;
select * from user limit 1; -- esto lo que hara sera de limitar lo debe de buscar en este caso es de 1 
select * from user where edad > 15 ; -- esto indica que lo la condicion del where hara que la edad mayor a 15 aparezca
select * from user where edad >= 10; -- es el mismo caso que el del primero pero aqui indicamos que sea mayor o igual que 10.
select * from user where edad > 15 and email = "oscar@gmail.com"; -- este mas especifico
select * from user where edad > 15 or email = "lola@gmail.com"; -- Esta parte es trabajo de que si es mayor a 15 de una respuesta o que email es igual a lola
select * from user where email != "lola@gmail.com"; -- esto es de diferente a que el email diferen de lola me aparezca lo demas.and
select * from user where edad between 15 and 30; -- el between se usa de una maner aque indica que lo que esta dentro de los valores que damos que es el 15 y 30 nos de el resultado que esta cerca de esos numeros.alter
select * from user where email like "%gmail%"; -- esto lo que va indicar que es lo que no importa con que comienze o como termine pero lo que tenga dentro el gmail sea buscado
select * from user where email like "%gmail"; -- esto indica que no importa como empieze pero debe de acabar con gmail al final
select * from user where email like "oscar%"; -- esto indica que debe de comenzar de con gmail y debe de no importa de como acaba
-- lo importante es que el % el porcentaje indica que es una variacion es como que indica que da igual de como empieza o acabe.
select * from user order by edad asc; -- esto indica que el order lo ordene y asc que sea de la forma ascendente.
select * from user order by edad desc; -- esto es lo mismo que el primero pero que sera en forma de descendente.

select max(edad) as mayor from user; -- esto indica que busquemos el mayor numero.
select min(edad) as menor from user; -- esto indica que debemos de buscar el menor numero.

-- Las alternativas de poder llamar alas columnas de nuestro interes se hace de esta manera;
select id, name from user;
select id, name as Nombre from user; -- Sirve `para poder cambiar las etiquetas de nuestras columnas ala hora de trabajar.


