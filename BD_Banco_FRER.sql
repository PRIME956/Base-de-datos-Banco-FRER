-- ======================================
-- CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE Banco_FRER;
GO

USE Banco_FRER;
GO

-- ======================================
-- TABLA CLIENTES
CREATE TABLE Clientes (
    ID_Cliente INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Apellido VARCHAR(100) NOT NULL,
    Correo VARCHAR(150) UNIQUE,
    Direccion VARCHAR(200),
    Fecha_Registro DATE DEFAULT GETDATE()
);

-- ======================================
-- TABLA CUENTAS
CREATE TABLE Cuentas (
    ID_Cuenta INT PRIMARY KEY IDENTITY(1,1),
    Tipo_Cuenta VARCHAR(50) NOT NULL CHECK (Tipo_Cuenta IN('Cuenta Corriente', 'Cuenta de ahorro', 'Cuenta nomina', 'Cuenta remunerada', 'Cuenta infantil')),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0),
    Fecha_Apertura DATE DEFAULT GETDATE(),
    ID_Cliente INT NOT NULL,

    CONSTRAINT FK_Cuentas_Clientes
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- ======================================
-- TABLA TRANSACCIONES
CREATE TABLE Transacciones (
    ID_Transaccion INT PRIMARY KEY IDENTITY(1,1),
    Tipo_Transaccion VARCHAR(50) NOT NULL,
    Monto DECIMAL(10,2) CHECK (Monto > 0),
    Fecha DATE DEFAULT GETDATE(),
    ID_Cuenta INT NOT NULL,

    CONSTRAINT FK_Transacciones_Cuentas
    FOREIGN KEY (ID_Cuenta) REFERENCES Cuentas(ID_Cuenta),

    CONSTRAINT CHK_Tipo_Transaccion
    CHECK (Tipo_Transaccion IN ('Deposito', 'Retiro', 'Transferencia'))
);

-- ======================================
-- TABLA TARJETAS
CREATE TABLE Tarjetas (
    ID_Tarjeta INT PRIMARY KEY IDENTITY(1,1),
    Numero_Tarjeta VARCHAR(20) UNIQUE NOT NULL,
    Tipo VARCHAR(50) NOT NULL CHECK (Tipo IN('Debito','Credito', 'Prepago', 'Virtual')),
    Fecha_Expiracion DATE NOT NULL,
    ID_Cuenta INT NOT NULL,

    CONSTRAINT FK_Tarjetas_Cuentas
    FOREIGN KEY (ID_Cuenta) REFERENCES Cuentas(ID_Cuenta)
);