/* Practica MODULO II Parte 2*/
SET SQL_SAFE_UPDATES = 0;

/*1. También me han comentado que elimines de la DB, a todos los clientes que hicieron
algún trato con Pedro Cruz y luego a el mismo ya que se lo ha montado por su
cuenta y se ha llevado su cartera de clientes, es un maldito desagradecido.*/

DELETE FROM pedidos 
WHERE
    rep = (SELECT 
        num_empl
    FROM
        repventas
    
    WHERE
        nombre = 'Pedro Cruz');

DELETE FROM clientes 
WHERE
    rep_clie = (SELECT 
        num_empl
    FROM
        repventas
    
    WHERE
        nombre = 'Pedro Cruz');
        
DELETE FROM repventas 
WHERE
    nombre = 'Pedro Cruz';
    
/*2. Y ya que estamos haciendo limpieza elimina a todos los empleados que hayan
vendido menos de 10.000, que no creo que nos interesen.*/

DELETE FROM pedidos 
WHERE
    rep IN (SELECT 
        num_empl
    FROM
        repventas
    
    WHERE
        ventas < 10000);
            
DELETE FROM clientes 
WHERE
    rep_clie IN (SELECT 
        num_empl
    FROM
        repventas
    
    WHERE
        ventas < 10000);

DELETE FROM repventas 
WHERE
    ventas < 10000;
    
/*3. Te comento, ahora es cuando deberías encasquetar las nuevas empresas no antes vaya a ser que se lo des a una persona despedida.*/

INSERT INTO clientes (num_clie, empresa, límite_credito, rep_clie)
VALUES (2130, 'TOMTOM S.L.', 45000,
       (SELECT rep_clie
        FROM clientes
        GROUP BY rep_clie
        ORDER BY COUNT(rep_clie)
        LIMIT 1)
);

INSERT INTO clientes (num_clie, empresa, límite_credito, rep_clie)
VALUES (2135, 'ALBARICIAS S.A.', 38000,
       (SELECT rep_clie
        FROM clientes
        GROUP BY rep_clie
        ORDER BY COUNT(rep_clie)
        LIMIT 1)
);

/*4. Por último, POR HOY, vamos a subir la cuota objetivo un 50%, ya sabes la crisis.*/

UPDATE oficinas 
SET 
    objetivo = objetivo * 1.5;