/*PRÁCTICA MODULO II PARTE 3*/
/*1. Insertar en una tabla inventada llamada CLIENTES S.L. a aquellos clientes que correspondan a este tipo de empresa, 
la tabla CLIENTES S.L. tiene las mismas columnas que la tabla clientes.*/

CREATE TABLE clientes_SL (
    num_clie INT PRIMARY KEY,
    empresa VARCHAR(45),
    rep_clie INT,
    límite_crédito INT
);

INSERT INTO CLIENTES_SL SELECT num_clie, empresa, rep_clie, límite_crédito FROM clientes WHERE empresa LIKE '%S.L.';

/*2. Elimina todos los vendedores que tengan menos de 5 pedidos.*/
DELETE FROM repventas 
WHERE
    num_empl IN (SELECT 
        r.num_empl
    FROM
        repventas AS r
    GROUP BY r.num_empl
    HAVING COUNT(p.num_pedido) < 5);

/*3. Elimina todos los vendedores que estén en una oficina de Valencia.*/

DELETE FROM repventas 
WHERE
    oficina_rep IN (SELECT 
        oficina
    FROM
        oficinas
    
    WHERE
        ciudad = 'Valencia');
        
/*4. Cambia la oficina de Madrid y trasládala a Vigo*/

UPDATE oficinas 
SET 
    ciudad = 'Vigo'
WHERE
    ciudad = 'Madrid';
    
/*5 Cambia x2 al importe de los pedidos de aquellos pedidos que su responsable este situado en Barcelona*/

UPDATE pedidos
        JOIN
    repventas ON pedidos.rep = repventas.num_empl
        JOIN
    oficinas ON repventas.oficina_rep = oficinas.oficina 
SET 
    pedidos.importe = pedidos.importe * 2
WHERE
    oficinas.ciudad = 'Barcelona';
    
/*EXTRA y OPCIONAL: Elimina todos aquellos pedidos cuyo número de existencias es menos a 1000 unidades.*/

DELETE FROM pedidos 
WHERE
    (fab , producto) IN (SELECT 
        id_fab, id_producto
    FROM
        productos
    
    WHERE
        existencias < 1000);
