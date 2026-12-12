-- Formas de INSERTAR Datos
use Turismo_TXZ;
go
--1ra Forma Larga
Select * from TXZ.Pais

--no se inserta idpais, porque es identity
IF NOT EXISTS (SELECT 1 FROM TXZ.Pais WHERE codigoiso = 'PER' OR nombrepais = 'Perú')
INSERT INTO TXZ.Pais (nombrepais, codigoiso, fecha_registro) VALUES ('Perú','PER',GETDATE())

--2da Forma Corta
IF NOT EXISTS (SELECT 1 FROM TXZ.Pais WHERE codigoiso = 'ARG' OR nombrepais = 'Argentina')
INSERT INTO TXZ.Pais VALUES ('Argentina','ARG',GETDATE())

Select * from TXZ.Pais
--3ra Forma
Select distinct
country as nombrepais
from Northwind.dbo.Customers
order by 1 asc

INSERT INTO TXZ.Pais
SELECT DISTINCT nombrepais, CodigoISO, GETDATE()
FROM (
    SELECT country AS nombrepais,
    CASE country
        WHEN 'Belgium' THEN 'BEL'
        WHEN 'Brazil' THEN 'BRA'
        WHEN 'Argentina' THEN 'ARG'
        WHEN 'France' THEN 'FRA'
        WHEN 'Germany' THEN 'DEU'
        WHEN 'Mexico' THEN 'MEX'
        WHEN 'Spain' THEN 'ESP'
        WHEN 'UK' THEN 'GBR'
        WHEN 'USA' THEN 'USA'
        WHEN 'Venezuela' THEN 'VEN'
        WHEN 'Austria' THEN 'AUT'
        WHEN 'Canada' THEN 'CAN'
        WHEN 'Denmark' THEN 'DNK'
        WHEN 'Finland' THEN 'FIN'
        WHEN 'Ireland' THEN 'IRL'
        WHEN 'Italy' THEN 'ITA'
        WHEN 'Norway' THEN 'NOR'
        WHEN 'Poland' THEN 'POL'
        WHEN 'Portugal' THEN 'PRT'
        WHEN 'Sweden' THEN 'SWE'
        WHEN 'Switzerland' THEN 'CHE'
    END AS CodigoISO
    FROM Northwind.dbo.Customers
) C
WHERE CodigoISO IS NOT NULL
AND NOT EXISTS (SELECT 1 FROM TXZ.Pais P WHERE P.codigoiso = C.CodigoISO OR P.nombrepais = C.nombrepais)
ORDER BY nombrepais ASC