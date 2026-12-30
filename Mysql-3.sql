use Holamundo;
create table products(
id int not null auto_increment,
name varchar (50) not null,
create_by int not null,
marca varchar (50) not null,
primary key (id),
foreign key (create_by) references user (id)
);
 -- esto nos sirve para poder unir tablas con las llaves foreanas y la primary key por como etsa asi escrito "foreign key (create_by) references user (id)"
 
 rename table products to product; -- esto sirve para poder renombrar las tablas que queremos
 
 -- la forma de poder escribir de la manera mas eficas y de poder agregar a nuestra tablas se puede de hacer de esta forma.
 
 insert into product (name, create_by, marca)
 values
	("ipad", 1, "apple"),
    ("iphone", 1, "apple"),
    ("watch", 2, "apple"),
    ("macbock", 1, "apple"),
    ("imac", 3, "apple"),
    ("ipad mini", 2, "apple");
select * from product;
-- para asginar un nuevo nombre a nuesta tabla se puede hacer de esta manera.

select u.id , u.email, p.name from user u left join product p on u.id = p.create_by; 
-- esta forma es usada para unir tablas con un left join
-- y para la asignacion de la nueva palabra es solo de poner el nombre de la tabla y al lado lo que se va a cambiar ejemplo con user u

select u.id , u.email, p.name from user u right join product p on u.id = p.create_by;
-- esto lo que hara lo mismo que el primero oero en caso que en nuestra tabla no hubiera alguno datos relacionados simplemente no lo traera o los omite

select u.id , u.email, p.name from user u inner join product p on u.id = p.create_by;
-- con inner lo que hara sera de traer lo de en medio de las dos tablas quee sten relacionadas
select u.id, u.name, p.id, p.name from user u cross join product p;
-- nos va estregar el punto carteciano de la tabla que une todo con todos y esto se debe de tener cuidado ala hora de aplicar.
    
    select count(p. id), u.name from product p left join user u on u.id = p.create_by group by p.create_by;
    
    -- esto sirve para sabe o contar las cosas que queremos saber que se fueren repitiendo es como un sumador automatico.
    
        select count(p. id), u.name from product p left join user u on 
        u.id = p.create_by group by p.create_by
        having count(p.id) >= 2;
	-- y de esta forma podemos buscar pero indicando el numero que donde debe de partir para buscar.
    
    drop table product;
    -- es la forma mas directa de borrar tablas.  
        
    