
--1. Base de datos principal
USE MASTER;
GO

--2. Validando existencia de la base de datos
IF DB_ID('Turismo_TXZ') IS NULL
BEGIN
    PRINT 'La base de datos Turismo_TXZ no existe.';
    
    --3. Crear la base de datos
    CREATE DATABASE Turismo_TXZ;
    PRINT 'Base de datos Turismo_TXZ creada correctamente.';
END
ELSE
BEGIN
    PRINT 'La base de datos Turismo_TXZ ya existe.';
END
GO

--4. Poner en uso la base de datos
USE Turismo_TXZ;
PRINT 'Esta usando Turismo_TXZ';
GO