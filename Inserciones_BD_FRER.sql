USE Banco_FRER;

-- ======================================
-- INSERTS: TABLA CLIENTES (10 registros)
-- ======================================
INSERT INTO Clientes (Nombre, Apellido, Correo, Direccion, Fecha_Registro) VALUES
('Carlos',    'Hernandez',  'carlos.hernandez@email.com',  'Av. Insurgentes 245, CDMX',          '2022-03-15'),
('Maria',     'Lopez',      'maria.lopez@email.com',       'Calle Reforma 12, Guadalajara',       '2022-05-20'),
('Jose',      'Martinez',   'jose.martinez@email.com',     'Blvd. Juarez 890, Monterrey',         '2022-07-08'),
('Ana',       'Ramirez',    'ana.ramirez@email.com',       'Av. Universidad 56, Puebla',          '2022-09-01'),
('Luis',      'Torres',     'luis.torres@email.com',       'Calle 5 de Mayo 334, Tijuana',        '2022-11-14'),
('Sofia',     'Gutierrez',  'sofia.gutierrez@email.com',   'Av. Hidalgo 77, Merida',              '2023-01-22'),
('Miguel',    'Sanchez',    'miguel.sanchez@email.com',    'Calle Morelos 410, Queretaro',        '2023-03-30'),
('Laura',     'Flores',     'laura.flores@email.com',      'Blvd. Diaz Ordaz 19, Leon',           '2023-06-18'),
('Ricardo',   'Vargas',     'ricardo.vargas@email.com',    'Av. Lazaro Cardenas 500, Toluca',     '2023-08-05'),
('Patricia',  'Morales',    'patricia.morales@email.com',  'Calle Independencia 63, Veracruz',    '2023-10-11');

-- ======================================
-- INSERTS: TABLA CUENTAS (10 registros)
-- ======================================
INSERT INTO Cuentas (Tipo_Cuenta, Saldo, Fecha_Apertura, ID_Cliente) VALUES
('Cuenta Corriente',   15000.00,  '2022-03-16',  1),
('Cuenta de ahorro',   32500.50,  '2022-05-21',  2),
('Cuenta nomina',      8700.75,   '2022-07-09',  3),
('Cuenta remunerada',  55000.00,  '2022-09-02',  4),
('Cuenta infantil',    1200.00,   '2022-11-15',  5),
('Cuenta Corriente',   22000.00,  '2023-01-23',  6),
('Cuenta de ahorro',   47300.25,  '2023-03-31',  7),
('Cuenta nomina',      11500.00,  '2023-06-19',  8),
('Cuenta remunerada',  63800.90,  '2023-08-06',  9),
('Cuenta de ahorro',   9400.00,   '2023-10-12',  10);

-- ======================================
-- INSERTS: TABLA TARJETAS (10 registros)
-- ======================================
INSERT INTO Tarjetas (Numero_Tarjeta, Tipo, Fecha_Expiracion, ID_Cuenta) VALUES
('4111111111111111',  'Debito',   '2026-03-31',  1),
('4222222222222222',  'Credito',  '2027-06-30',  2),
('4333333333333333',  'Debito',   '2025-12-31',  3),
('4444444444444444',  'Prepago',  '2026-09-30',  4),
('4555555555555555',  'Virtual',  '2027-01-31',  5),
('4666666666666666',  'Credito',  '2026-11-30',  6),
('4777777777777777',  'Debito',   '2028-02-28',  7),
('4888888888888888',  'Prepago',  '2025-08-31',  8),
('4999999999999999',  'Virtual',  '2027-10-31',  9),
('5000000000000000',  'Credito',  '2026-05-31',  10);

-- ======================================
-- INSERTS: TABLA TRANSACCIONES (5000 registros)
-- ======================================

-- Bloque generador usando una CTE con números del 1 al 5000
-- Compatible con SQL Server (T-SQL)

WITH Nums AS (
    SELECT TOP 5000
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM
        sys.objects a
        CROSS JOIN sys.objects b
),
Datos AS (
    SELECT
        n,
        -- Tipo de transacción rotativo: Deposito, Retiro, Transferencia
        CASE (n % 3)
            WHEN 0 THEN 'Deposito'
            WHEN 1 THEN 'Retiro'
            WHEN 2 THEN 'Transferencia'
        END AS Tipo_Transaccion,
        -- Monto aleatorio entre 50.00 y 9999.99
        CAST(
            (ABS(CHECKSUM(NEWID())) % 9950) + 50
            + CAST((ABS(CHECKSUM(NEWID())) % 100) AS DECIMAL(10,2)) / 100.0
        AS DECIMAL(10,2)) AS Monto,
        -- Fecha distribuida entre 2022-01-01 y 2025-12-31 (~1461 días)
        DATEADD(DAY, (n * 7 + n % 31) % 1461, '2022-01-01') AS Fecha,
        -- ID_Cuenta del 1 al 10 de forma rotatoria
        (n % 10) + 1 AS ID_Cuenta
    FROM Nums
)
INSERT INTO Transacciones (Tipo_Transaccion, Monto, Fecha, ID_Cuenta)
SELECT
    Tipo_Transaccion,
    Monto,
    Fecha,
    ID_Cuenta
FROM Datos;
