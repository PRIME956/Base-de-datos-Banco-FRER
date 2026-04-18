USE Banco_FRER;

/*
Utilizando la BD desarrollada en equipo generar 2 procesos de consulta 
por cada funcion sql escrita en los que obligatoriamente se tienen que 
utilizar las siguientes sentencias:

- Funcion de agregado.
- Sentencia HAVING.
- Sentencia GROUP BY.
*/

---------------------------------------------------
-- 1. FUNCION COUNT
---------------------------------------------------

/*
1. COUNT Parte 1

Mostrar las cuentas que tienen más de 160 transacciones en total,
agrupadas por ID_Cuenta y Tipo_Cuenta.
*/

SELECT
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    COUNT(t.ID_Transaccion) AS Total_Operaciones  
FROM Transacciones t
INNER JOIN Cuentas c ON t.ID_Cuenta = c.ID_Cuenta
GROUP BY
    t.ID_Cuenta,
    c.Tipo_Cuenta
HAVING
    COUNT(t.ID_Transaccion) > 160
ORDER BY
    Total_Operaciones DESC;


/*
1. COUNT Parte 2

Consultar cuántas tarjetas tiene asociadas cada cuenta,
mostrando solo aquellas cuentas que tienen más de una tarjeta registrada.
*/

SELECT
    c.ID_Cuenta,
    c.Tipo_Cuenta,
    cl.Nombre + ' ' + cl.Apellido AS Titular,   
    COUNT(ta.ID_Tarjeta) AS Total_Tarjetas       
FROM Cuentas c
INNER JOIN Clientes cl ON c.ID_Cliente = cl.ID_Cliente
INNER JOIN Tarjetas ta ON ta.ID_Cuenta = c.ID_Cuenta
GROUP BY
    c.ID_Cuenta,
    c.Tipo_Cuenta,
    cl.Nombre,
    cl.Apellido
HAVING
    COUNT(ta.ID_Tarjeta) > 1               
ORDER BY
    Total_Tarjetas DESC;


---------------------------------------------------
-- 2. FUNCION SUM
---------------------------------------------------

/*
2. SUM Parte 1

Calcular el total de dinero en depósitos por cuenta en el periodo 2022-2023,
mostrando solo aquellas cuentas cuyo total supere los 50,000.
*/

SELECT
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    SUM(t.Monto) AS Total_Depositos            
FROM Transacciones t
INNER JOIN Cuentas c ON t.ID_Cuenta = c.ID_Cuenta
WHERE
    t.Tipo_Transaccion = 'Deposito'
    AND t.Fecha BETWEEN '2022-01-01' AND '2023-12-31'
GROUP BY
    t.ID_Cuenta,
    c.Tipo_Cuenta
HAVING
    SUM(t.Monto) > 50000
ORDER BY
    Total_Depositos DESC;


/*
2. SUM Parte 2

Calcular el total de retiros y transferencias por cliente,
mostrando solo aquellos clientes cuya suma total supere los 100,000.
*/

SELECT
    cl.ID_Cliente,
    cl.Nombre + ' ' + cl.Apellido AS Cliente,
    SUM(t.Monto) AS Total_Salidas
FROM Transacciones t
INNER JOIN Cuentas c  ON t.ID_Cuenta   = c.ID_Cuenta
INNER JOIN Clientes cl ON c.ID_Cliente = cl.ID_Cliente
WHERE
    t.Tipo_Transaccion IN ('Retiro', 'Transferencia')
GROUP BY
    cl.ID_Cliente,
    cl.Nombre,
    cl.Apellido
HAVING
    SUM(t.Monto) > 100000          
ORDER BY
    Total_Salidas DESC;


---------------------------------------------------
-- 3. FUNCION AVG
---------------------------------------------------

/*
3. AVG Parte 1

Obtener el promedio de retiros por cuenta,
mostrando aquellas cuentas cuyo promedio de retiro sea mayor a 3,000.
*/

SELECT
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    AVG(t.Monto) AS Promedio_Retiros,         
    COUNT(t.ID_Transaccion) AS Num_Operaciones
FROM Transacciones t
INNER JOIN Cuentas c ON t.ID_Cuenta = c.ID_Cuenta
WHERE
    t.Tipo_Transaccion = 'Retiro'
GROUP BY
    t.ID_Cuenta,
    c.Tipo_Cuenta
HAVING
    AVG(t.Monto) > 3000
ORDER BY
    Promedio_Retiros DESC;


/*
3. AVG Parte 2

Analizar el promedio de saldo por cliente,
mostrando solo aquellos clientes cuyo promedio de saldo supere los 20,000.
*/

SELECT
    cl.ID_Cliente,
    cl.Nombre + ' ' + cl.Apellido AS Cliente,
    AVG(c.Saldo) AS Promedio_Saldo,
    COUNT(c.ID_Cuenta) AS Num_Cuentas
FROM Cuentas c
INNER JOIN Clientes cl ON c.ID_Cliente = cl.ID_Cliente
GROUP BY
    cl.ID_Cliente,
    cl.Nombre,
    cl.Apellido
HAVING
    AVG(c.Saldo) > 20000                   
ORDER BY
    Promedio_Saldo DESC;


---------------------------------------------------
-- 4. FUNCION MAX
---------------------------------------------------

/*
4. MAX Parte 1

Encontrar el monto máximo de transacción por cuenta en el año 2024,
mostrando solo aquellas mayores a 5,000.
*/

SELECT
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    cl.Nombre + ' ' + cl.Apellido AS Titular,
    MAX(t.Monto) AS Transaccion_Maxima
FROM Transacciones t
INNER JOIN Cuentas c   ON t.ID_Cuenta   = c.ID_Cuenta
INNER JOIN Clientes cl ON c.ID_Cliente  = cl.ID_Cliente
WHERE
    YEAR(t.Fecha) = 2024                    
GROUP BY
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    cl.Nombre,
    cl.Apellido
HAVING
    MAX(t.Monto) > 5000                     
ORDER BY
    Transaccion_Maxima DESC;


/*
4. MAX Parte 2

Mostrar la fecha de expiración más lejana por tipo de tarjeta.
*/

SELECT
    ta.Tipo AS Tipo_Tarjeta,
    MAX(ta.Fecha_Expiracion) AS Expiracion_Maxima, 
    COUNT(ta.ID_Tarjeta) AS Total_Tarjetas
FROM Tarjetas ta
GROUP BY
    ta.Tipo
HAVING
    COUNT(ta.ID_Tarjeta) >= 1               
ORDER BY
    Expiracion_Maxima DESC;


---------------------------------------------------
-- 5. FUNCION MIN
---------------------------------------------------

/*
5. MIN Parte 1

Obtener el depósito mínimo por cliente en el primer trimestre de 2023,
mostrando solo aquellos depósitos menores a 500.
*/

SELECT
    cl.ID_Cliente,
    cl.Nombre + ' ' + cl.Apellido AS Cliente,
    MIN(t.Monto) AS Deposito_Minimo         
FROM Transacciones t
INNER JOIN Cuentas c   ON t.ID_Cuenta   = c.ID_Cuenta
INNER JOIN Clientes cl ON c.ID_Cliente  = cl.ID_Cliente
WHERE
    t.Tipo_Transaccion = 'Deposito'
    AND t.Fecha >= '2023-01-01'
    AND t.Fecha <  '2023-04-01'             
GROUP BY
    cl.ID_Cliente,
    cl.Nombre,
    cl.Apellido
HAVING
    MIN(t.Monto) < 500
ORDER BY
    Deposito_Minimo ASC;


/*
5. MIN Parte 2

Encontrar la primera transacción registrada por cuenta,
mostrando solo aquellas cuentas cuya primera operación fue antes de 2023.
*/

SELECT
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    cl.Nombre + ' ' + cl.Apellido AS Titular,
    MIN(t.Fecha) AS Primera_Transaccion,    
    COUNT(t.ID_Transaccion) AS Total_Operaciones
FROM Transacciones t
INNER JOIN Cuentas c   ON t.ID_Cuenta   = c.ID_Cuenta
INNER JOIN Clientes cl ON c.ID_Cliente  = cl.ID_Cliente
GROUP BY
    t.ID_Cuenta,
    c.Tipo_Cuenta,
    cl.Nombre,
    cl.Apellido
HAVING
    MIN(t.Fecha) < '2023-01-01'            
ORDER BY
    Primera_Transaccion ASC;