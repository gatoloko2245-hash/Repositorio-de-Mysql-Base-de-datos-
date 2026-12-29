
/* 
TEMA 3 DISEÑO FÍSICO DE LA BASE DE DATOS
*/

-- //////////////////////////////////////////////////////// CREACIÓN DE UNA DDBB

/*
	CREATE {DATABASE | SCHEMA} [IF NOT EXISTS] db_name
		[create_option] ...

	create_option: [DEFAULT] {
		CHARACTER SET [=] charset_name
	  | COLLATE [=] collation_name
	  | ENCRYPTION [=] {'Y' | 'N'}
	}
*/ 

-- Ver los posible Conjuntos de Carácteres y su Collate por defecto
SHOW CHARACTER SET ;

-- Creación de una DDBB para almacenar carácteres en español
CREATE DATABASE Ejemplo
CHARACTER SET 'utf8mb4'
COLLATE 'utf8mb4_0900_ai_ci';

-- //////////////////////////////////////////////////////// MODIFICACIÓN DE UNA DDBB

/*
	ALTER {DATABASE | SCHEMA} [db_name]
		alter_option ...

	alter_option: {
		[DEFAULT] CHARACTER SET [=] charset_name
	  | [DEFAULT] COLLATE [=] collation_name
	  | [DEFAULT] ENCRYPTION [=] {'Y' | 'N'}
	  | READ ONLY [=] {DEFAULT | 0 | 1}
	}
*/

ALTER DATABASE Ejemplo
COLLATE 'utf8mb4_spanish_ci';  

-- //////////////////////////////////////////////////////// BORRADO DE UNA DDBB

/*
DROP {DATABASE | SCHEMA} [IF EXISTS] db_name
*/
DROP DATABASE IF exists EJEMPLO; 

-- //////////////////////////////////////////////////////// ACTIVACIÓN DE UNA DDBB

-- Activación de la DDBB
-- 		a partir de este momento, los SQL se lanzan contra la DDBB 'activa'

USE Ejemplo; 

-- //////////////////////////////////////////////////////// CREACIÓN DE TABLAS 

/*
CREATE TABLE <identificador>(
	<atributo_1><tipo_dato>[DEFAULT <valor>][NOT NULL],
	<atributo_2><tipo_dato>[DEFAULT <valor>][NOT NULL],
	…
	<atributo_N><tipo_dato>[DEFAULT <valor>][NOT NULL],
	<restricciones a nivel de tabla>
);

-- Restricción a nivel de tabla
CONSTRAINT <identificador> PRIMARY KEY (atributos)

CONSTRAINT <identificador> FOREIGN KEY (atributos)
	REFERENCES <tabla_referenciada>(atributos)
	[ON DELETE CASCADE | ON DELETE SET NULL]


*/

/*
-- Modelo Relacional Normalizado 
CLIENTES (email* , Nombre, Ap1, Ap2, Ciudad, Dirección, Fec_Alta)
TIPOSPRODUCTOS (Tipo* , Descripcion) 
PRODUCTOS (CodProducto* , Nombre, Marca, Descripcion , Stock, Precio, #Tipo)
VENTAS (#email*, #CodProducto*, Fecha*, Cantidad)
*/
use ejemplo; 
create table Clientes (
	e_mail			varchar(20),  -- String de tamaño variable con un máximo de 20 carácteres
	Nombre			varchar(25) not null, -- No se admiten valores vacíos (El número "0" y los espacio en blanco no se consideran vacíos) 
	Ap1				varchar(25) not null, 
    Ap2				varchar(25), 
    Ciudad			varchar(50) not null,
    Direccion		varchar(150) not null,
    Fec_Alta 		date, -- Almacenará una fecha 
    constraint PK_Clientes primary key (e_mail) -- Clave primaria de esta tabla
); 

/*
Y si miramos la DDL vemos que ha añadido elementos por defecto
*/ 

-- Creamos la tabla de Tipos de Producto
create table Tipos_Productos (
	Tipo 		varchar(25),
    Descripcion varchar(100),
    constraint PK_Tipos_Productos primary key (Tipo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci; 


-- Creamos la tabla de Productos
-- Al contener FK's, se deberá crear después de la/s tabla/s a la/s que referencia la/s FK's
-- 		entonces existe un orden de creación del modelo físico impuesto por las FK's

create table Productos (
	Cod_Producto		numeric(7,0), -- Número de 7 dígitos sin decimales
    Nombre					varchar(25) not null,
    Marca					varchar(25) not null,
    Descripcion				varchar(150),
    Stock					numeric(8,0) not null,
    Precio					decimal(8,2) not null, -- Número de 8 dígitos de los cuales 2 son decimales
    Tipo 					varchar(25), 
    constraint PK_Productos primary key (Cod_Producto),
    constraint FK_Productos_Tipo foreign key (Tipo)
		references Tipos_Productos(Tipo) 
        on delete cascade -- Si se elimina la tupla "padre", también se eliminan todas las hijas
        on update cascade -- Si se actualiza la tuple "padre", también se actualizan todas las hijas
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci; 


-- Creamos la tabla de Ventas
create table Ventas (
	e_mail			varchar(20), 
	Cod_Producto	numeric(7,0),
    Fecha 			date,
    Cantidad 		decimal(7,0) default 1 not null, -- Valor por defecto si no se informa 
	constraint PK_Ventas primary key (e_mail, Cod_Producto, Fecha),
    constraint FK_Venta_Cliente foreign key (e_mail) 
		references Clientes(e_mail)
        on delete cascade -- Si se elimina la tupla "padre" se eliminarán automáticamente todas la hijas
        on update cascade, -- Si se actualiza la PK de la tupla "padre" también se actualizan todas las hijas
	constraint FK_Venta_Producto foreign key (Cod_Producto)
		references Productos(Cod_Producto) 
        on delete cascade
        on update cascade, 
	constraint CH_Venta_Cantidad check (Cantidad > 0) -- Restricción // es redundante por el "default" definido
); 

-- Se anima al alumno a que utilice la "Ingeniería Inversa" para obtener el diagrama del diseño físico 

-- //////////////////////////////////////////////////////// MODIFICACIÓN DE TABLAS 

-- Para analizar una tabla existente
show create table productos; 

-- Añadir un atributo
/*
ALTER TABLE <identificador_tabla>
ADD <definición del atributo>
[FIRST| AFTER <atributo>];
*/

-- Añadir un nuevo campo
alter table Clientes
add CP varchar(5) after Ciudad; 

-- Añadir varios campos a la vez
alter table Clientes
add (
	Fec_Nacimiento date,
	NIF 	varchar(10)
);

-- Añadir una Constraint
/*
ALTER TABLE <identificador_tabla>
ADD <definición de constraint>;
*/

-- Añadimos una constraint de tipo CHECK
alter table Productos
add constraint CH_Precio check ( Precio > 0); 

-- Cambiar el identificador de un atributo 
/*
ALTER TABLE <identificador_tabla>
CHANGE <ident_viejo> <definición atributo>
[FIRST|AFTER <atributo>];
*/

-- Cambio de AP1 por Apellido_1
alter table Clientes
change Ap1 Apellido1 varchar(25) not null;

-- Cambiar la definición de un atributo
/*
ALTER TABLE <identificador_tabla>
MODIFY <definición atributo> [FIRST|AFTER <atributo>];
*/ 

-- Cambio de  Stock numeric(8,0)  a numeric(9,0)
alter table Productos
modify Stock numeric (9,0) not null;

-- Eliminación de Atributos
/*
ALTER TABLE <identificador_tabla>
DROP COLUMN <atributo>;
*/

-- Eliminación del atributo CP de la tabla Clientes
alter table Clientes
drop column CP; 

-- Eliminación de una FK
-- ¡¡¡ ATENCIÓN !!! se elimina la "constraint FK" en ningún caso el campo 
/*
ALTER TABLE <identificador_tabla>
DROP FOREIGN KEY <identificador_constraint>;
*/

-- Eliminación de la FK de Productos sobre Tipos_Productos
alter table Productos
drop foreign key  FK_Productos_Tipo; 

-- Eliminació de las PK de una tabla
--		¡¡¡ ATENCION !!! se elimina la "constraint PK" en  ningún caso el campo 
-- 		si alguna tupla la referencia como FK, el intento de eliminación genera un error
/*
ALTER TABLE <identificador_tabla>
DROP PRIMARY KEY;
*/

-- Ejemplo de eliminació de la PK de Tipos_Productos
alter table Tipos_Productos
drop primary key; 

-- Ejercicio
/*
   La tabla Ventas tiene el siguiente campo
    Fecha 				date
    Modifica la tabla con ALTER TABLE tal que este campo sea automático
    se deberá leer la fecha del sistema 
*/

-- La modificación de una estructura física de una DDBB, a veces, requiere de cierta planificación
-- Imagina que es necesario modificar la PK de una tabla que a la vez es FK y forma parte de la PK
-- de otra tabla. 
-- Mi consejo es planificar la actuación
/*
	a. Desconectar a los usuarios de manera temporal
 	b. Hacer una copia de seguridad de toda la DDBB
	c. Hacer una copia de trabajo de toda la DDBB
	d. Aplicar el script/s de modificación sobre la copia de trabajo
	e. Si ha sido un éxito
		f. Aplicar el mismo script de modificación sobre la DDBB real 
		g. Si falla algo recuperar el backup 
        h. Analizar el error
	i. Si no ha sido un éxtio
        j. Analizar el error 
 k. Activar al DDBB para que los usuario puedan seguir trabajando
*/ 

-- //////////////////////////////////////////////////////// ELIMINACIÓN DE TABLAS 

-- Eliminación de una tabla (su contenido)
-- no se puede eliminar una tabla si otra la referencia 
-- se debe seguir el orden inverso a la creación 
/*
DROP TABLE <identificador_tabla>;
*/ 

-- ejemplo de eliminación de la tabla Tipos_Productos
drop table Tipos_Productos; 

-- Si una tabla tiene constraints del tipo FK hacia la tabla que deseas borrar
-- Entonces NO se permite el borrado, primero deberías eliminar la constraint



-- //////////////////////////////////////////////////////// RENOMBRADO DE TABLAS 

-- Renombrado de Tablas 

/*
RENAME TABLE <ident_old1> TO <ident_new1>,
<ident_old2> TO <ident_new2>,
… ;
*/
-- Ejemplo de renombrado 
rename table Ventas to Ventas_Clientes; 

