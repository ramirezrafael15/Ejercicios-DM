/*PRÁCTICA MODULO II PARTE 1*/
/*1. Inserta un cliente con los siguientes datos: código: 2130, nombre: Construcciones Fernández S.L., empleado asignado: 109, límite de crédito: 43000.*/

INSERT INTO clientes (num_clie, empresa, rep_clie, límite_crédito) VALUES
(2130,'Construcciones Fernández S.L.',109,43000);

/* 2. Inserta los datos de una nueva oficina abierta en Granada. El código es el 15, el director es 105. Y el objetivo es 25000. Los otros datos se desconocen.*/

INSERT INTO oficinas (oficina, dir, objetivo) VALUES
(15,105,25000);

/*3. Inserta los datos de tres productos nuevos inventados por ti. Inserta los tres a la vez.*/

INSERT INTO productos (id_fab, id_producto, descripción, precio, existencias) VALUES
('ASD','563P','Taladro',68,10),
('QWE','9891','Destornillador',10,50),
('IKE','C612','Llave inglesa',25,32);

/*4. Inserta los datos de una tabla de productos antiguos que estaban en otra tabla llamada PRODUCTOS_ANT en la tabla PRODUCTOS. Ambas tienen los mismos campos. Insértalos todos.
La tabla PRODUCTOS_ANT no existe y no hay que crearla. Ésta consulta no la vas a poder probar.*/

INSERT INTO productos (id_fab, id_producto, descripción, precio, existencias) SELECT id_fab, id_producto, descripción, precio, existencias FROM PRODUCTOS_ANT;