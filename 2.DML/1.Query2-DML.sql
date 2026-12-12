/*
	LENGUAJE DE MANIPULACION DE DATOS (DML)
*/
USE Turismo_TXZ;
GO
--INSERTAR DATOS MEDIANTE CONSULTA

--Insertar Datos Tabla TXZ.PAIS
Select * from TXZ.pais
select * from TURISMOPERU_JLLB.JLLB.pais
IF NOT EXISTS (SELECT 1 FROM TXZ.Pais) BEGIN SET IDENTITY_INSERT TXZ.Pais ON; INSERT INTO TXZ.Pais (idpais,nombrepais,codigoiso,fecha_registro)
SELECT id_pais,
    nombrepais,
    codigo_iso as codigoiso,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.JLLB.pais; SET IDENTITY_INSERT TXZ.Pais OFF; END
--FROM TURISMO_JLLB.JLLB.pais

-- Cargar Datos Tabla Nacionalidad
Select * from TXZ.Nacionalidad
select * from TURISMOPERU_JLLB.jllb.nacionalidad

IF NOT EXISTS (SELECT 1 FROM TXZ.Nacionalidad) BEGIN SET IDENTITY_INSERT TXZ.Nacionalidad ON; INSERT INTO TXZ.Nacionalidad (idnacionalidad,nomnacionalidad,idpais,fecha_registro)
SELECT id_nacionalidad,
    nombrenacionalidad,
    id_pais,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Nacionalidad; SET IDENTITY_INSERT TXZ.Nacionalidad OFF; END

-- Cargar Datos Tabla Region (Departamentos)
select * from TXZ.Region
Select * from TURISMOPERU_JLLB.jllb.region
IF NOT EXISTS (SELECT 1 FROM TXZ.Region) BEGIN SET IDENTITY_INSERT TXZ.Region ON; INSERT INTO TXZ.Region (idregion,nomregion,codigoubigeo,idpais,fecha_registro)
SELECT id_region,
    nombreregion as nomregion,
    codigo_ubigeo as codigoubigeo,
    id_pais as idpais,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Region; SET IDENTITY_INSERT TXZ.Region OFF; END

-- Cargar Datos Tabla Subregion (Provincias)
select * from TXZ.Subregion
Select * from TURISMOPERU_JLLB.jllb.subregion
IF NOT EXISTS (SELECT 1 FROM TXZ.Subregion) BEGIN SET IDENTITY_INSERT TXZ.Subregion ON; INSERT INTO TXZ.Subregion (idsubregion,nomsubregion,codigo_ubigeo,idregion,fecha_registro)
SELECT id_subregion,
    nombresubregion as nomsubregion,
    codigo_ubigeo,
    id_region as idregion,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Subregion; SET IDENTITY_INSERT TXZ.Subregion OFF; END

-- Cargar Datos Tabla Ciudad (distritos)
select * from TXZ.ciudad
Select * from TURISMOPERU_JLLB.jllb.ciudad
IF NOT EXISTS (SELECT 1 FROM TXZ.Ciudad) BEGIN SET IDENTITY_INSERT TXZ.Ciudad ON; INSERT INTO TXZ.Ciudad (idciudad,nomciudad,codigo_ubigeo,idsubregion,fecha_registro)
SELECT id_ciudad,
    nombreciudad as nomciudad,
    codigo_ubigeo,
    id_subregion as idsubregion,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Ciudad; SET IDENTITY_INSERT TXZ.Ciudad OFF; END

-- Cargar Datos Tabla Direccion (distritos)
--DELETE TXZ.Direccion
--dbcc CHECKIDENT ('TXZ.Direccion', reseed, 0)
--ALTER TABLE TXZ.direccion
--ALTER COLUMN altitud DECIMAL(10,2) NULL;

--ALTER TABLE TXZ.direccion
--ALTER COLUMN longitud DECIMAL(11,8) NULL;

select * from TXZ.Direccion
Select * from TURISMOPERU_JLLB.jllb.direccion

SET IDENTITY_INSERT TXZ.Direccion ON;
INSERT INTO TXZ.Direccion (iddireccion,idciudad,tipo_calle,calle,numero,referencia,codigo_postal,latitud,longitud,altitud,fecha_registro)
SELECT
    D.id_direccion,
    D.id_ciudad,
    -- Extraer tipo de vía
    LEFT(D.calle, CHARINDEX(' ', D.calle + ' ') - 1),
    -- Extraer nombre de la calle
    LTRIM(SUBSTRING(D.calle, CHARINDEX(' ', D.calle + ' ') + 1,
        LEN(D.calle))),
    D.numero,
    D.referencia,
    D.codigo_postal,
    D.latitud,
    D.longitud,
    D.altitud,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Direccion D
WHERE NOT EXISTS (SELECT 1 FROM TXZ.Direccion T WHERE T.iddireccion = D.id_direccion);
SET IDENTITY_INSERT TXZ.Direccion OFF;


--Tabla Cargo RRHH
Select * from RRHH.Cargo
Select * from turismoperu_jllb.jllb.cargo

IF NOT EXISTS (SELECT 1 FROM RRHH.Cargo) INSERT INTO RRHH.Cargo
Select
	nombre as nomcargo,
	descripcion,
	salario_base,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.cargo


--Tabla Tipo Documento
Select * from RRHH.TipoDocumento
Select * from turismoperu_jllb.jllb.tipo_documento

IF NOT EXISTS (SELECT 1 FROM RRHH.TipoDocumento) INSERT INTO RRHH.TipoDocumento
Select
	nombredoc,
	abreviatura,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_documento


--Tabla Tipo Transporte
Select * from Transporte.Tipo_Transporte
Select * from turismoperu_jllb.jllb.tipo_transporte

IF NOT EXISTS (SELECT 1 FROM Transporte.Tipo_Transporte) INSERT INTO Transporte.Tipo_Transporte
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_transporte

--Tabla Medio_Pago
Select * from Ventas.Medio_Pago
Select * from turismoperu_jllb.jllb.medio_pago

--delete Ventas.Medio_Pago
--dbcc checkident("Ventas.Medio_Pago", reseed, 0)

IF NOT EXISTS (SELECT 1 FROM Ventas.Medio_Pago) INSERT INTO Ventas.Medio_Pago Values
('Efectivo Soles','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Efectivo Dólares','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Visa','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('Mastercard','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('American Express','Tarjeta',4.00,'Activo','2026-12-07 19:28:19.470'),
('Transferencia Bancaria','Transferencia',1.50,'Activo','2026-12-07 19:28:19.470'),
('Yape','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('Plin','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('PayPal','Billetera Digital',4.50,'Activo','2026-12-07 19:28:19.470'),
('Western Union','Transferencia',5.00,'Activo','2026-12-07 19:28:19.470'),
('MoneyGram','Transferencia',5.50,'Activo','2026-12-07 19:28:19.470'),
('Bitcoin','Billetera Digital',2.00,'Activo','2026-12-07 19:28:19.470'),
('Tarjeta de Débito','Tarjeta',2.50,'Activo','2026-12-07 19:28:19.470'),
('Cheque','Transferencia',2.00,'Activo','2026-12-07 19:28:19.470'),
('Depósito Bancario','Transferencia',1.00,'Activo','2026-12-07 19:28:19.470');


--Tabla Tipo Paquete
Select * from Lugar.Tipo_Paquete
Select * from turismoperu_jllb.jllb.tipo_paquete

IF NOT EXISTS (SELECT 1 FROM lugar.Tipo_Paquete) INSERT INTO lugar.Tipo_Paquete
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_paquete

--Tabla Tipo Habitacion
Select * from Hospedaje.Tipo_Habitacion
Select * from turismoperu_jllb.jllb.tipo_habitacion

IF NOT EXISTS (SELECT 1 FROM Hospedaje.Tipo_Habitacion) INSERT INTO Hospedaje.Tipo_Habitacion
Select
	nombrehabitacion,
	capacidad_personas,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_habitacion

--Tabla Tipo Alojamiento
Select * from Hospedaje.Tipo_Alojamiento
Select * from turismoperu_jllb.jllb.tipo_alojamiento

IF NOT EXISTS (SELECT 1 FROM Hospedaje.Tipo_Alojamiento) INSERT INTO Hospedaje.Tipo_Alojamiento
Select
	Nombre_Tipo,
	descripcion,
	icono_url,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_alojamiento

--Tabla Categoria Proveedor
Select * from Compras.Categoria_Proveedor
Select * from turismoperu_jllb.jllb.categoria_proveedor

IF NOT EXISTS (SELECT 1 FROM Compras.Categoria_Proveedor) INSERT INTO Compras.Categoria_Proveedor
Select
	nombrecategoriaproveedor,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.categoria_proveedor

--Tabla Estado Reserva
Select * from Ventas.Estado_Reserva
Select * from turismoperu_jllb.jllb.estado_reserva

IF NOT EXISTS (SELECT 1 FROM Ventas.Estado_Reserva) INSERT INTO Ventas.Estado_Reserva
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.estado_reserva

--Tabla Lugar Turistico
Select * from lugar.Lugar_turistico
Select * from turismoperu_jllb.jllb.lugar_turistico

--delete lugar.Lugar_turistico
--dbcc checkident ("lugar.Lugar_turistico", reseed, 0)

IF NOT EXISTS (SELECT 1 FROM lugar.Lugar_turistico) INSERT INTO lugar.Lugar_turistico
Select
	nombre,
	descripcion,
	precio_entrada,
	horario_apertura,
	horario_cierre,
	calificacion,
	estado,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.lugar_turistico

IF COL_LENGTH('Lugar.Paquete','descripcion') IS NULL ALTER TABLE LUGAR.PAQUETE
ADD descripcion varchar(MAX) null

--Tabla Paquete
Select * from lugar.Paquete
Select * from turismoperu_jllb.jllb.paquete

--delete lugar.paquete
--dbcc checkident ("lugar.paquete", reseed, 0)

IF NOT EXISTS (SELECT 1 FROM lugar.Paquete) INSERT INTO lugar.Paquete
Select
	nombre as nombre_paquete,
	id_tipo_paquete,
	duracion_dias,
	duracion_noches,
	precio_base,
	precio_por_persona_adicional,
	capacidad_minima,
	capacidad_maxima,
	incluye_hospedaje,
	incluye_transporte,
	incluye_alimentacion,
	incluye_alimentacion,
	estado,
	GETDATE() as fecha_registro,
	descripcion
from turismoperu_jllb.jllb.paquete

--Tabla Paquete Lugar
Select * from lugar.Paquete_Lugar
Select * from turismoperu_jllb.jllb.paquete_lugar

INSERT INTO Lugar.Paquete_Lugar
SELECT P.idpaquete, L.idlugarturistico, D.orden_visita,
    D.tiempo_visita_horas, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Paquete_Lugar D
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON D.id_paquete=O.id_paquete INNER JOIN Lugar.Paquete P ON O.nombre=P.nombre_paquete
INNER JOIN TURISMOPERU_JLLB.JLLB.Lugar_turistico T ON D.id_lugarturistico=T.id_lugarturistico INNER JOIN Lugar.Lugar_turistico L ON T.nombre=L.nombre
WHERE NOT EXISTS (SELECT 1 FROM Lugar.Paquete_Lugar X WHERE X.idpaquete=P.idpaquete AND X.idlugarturistico=L.idlugarturistico);


--Tabla Direccion Lugar
Select * from lugar.Direccion_LugarTuristico
Select * from turismoperu_jllb.jllb.direccion_lugarturistico

INSERT INTO Lugar.Direccion_LugarTuristico
SELECT L.idlugarturistico, D.id_direccion,
    D.tipo_direccion,
    D.Punto_Referencia as referencia,
    D.es_principal, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion_LugarTuristico D
INNER JOIN TURISMOPERU_JLLB.JLLB.Lugar_turistico O ON D.id_lugarturistico=O.id_lugarturistico
INNER JOIN Lugar.Lugar_turistico L ON O.nombre=L.nombre
WHERE NOT EXISTS (SELECT 1 FROM Lugar.Direccion_LugarTuristico T WHERE T.idlugarturistico=L.idlugarturistico AND T.iddireccion=D.id_direccion);


--Tabla RRHH Persona
Select * from rrhh.Persona
Select * from turismoperu_jllb.jllb.persona

--delete rrhh.Persona
--dbcc checkident ("rrhh.Persona", reseed, 0)

SET IDENTITY_INSERT RRHH.Persona ON;
INSERT INTO RRHH.Persona (idpersona,tipo_persona,nombres,apaterno,amaterno,razon_social,nombre_comercial,idtipodocumento,numero_documento,telefono,email,idnacionalidad,estado,fecha_registro)
SELECT P.id_persona,
    P.tipo_persona,
    P.nombres,
    P.apaterno,
    P.amaterno,
    P.razon_social,
    P.nombre_comercial,
    P.id_tipo_documento,
    P.numero_documento,
    CASE
        WHEN P.telefono IS NOT NULL AND LEN(LTRIM(RTRIM(P.telefono))) BETWEEN 9 AND 15
            AND P.telefono NOT LIKE '%[^0-9]%'
        THEN '(+51)' + LTRIM(RTRIM(P.telefono))
        ELSE NULL
    END,
    P.email,
    P.id_nacionalidad,
    P.estado, P.fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Persona P
WHERE NOT EXISTS (SELECT 1 FROM RRHH.Persona D WHERE D.idpersona=P.id_persona);
SET IDENTITY_INSERT RRHH.Persona OFF;

IF NOT EXISTS (SELECT 1 FROM compras.proveedor) INSERT INTO compras.proveedor (
    idpersona,
    cod_proveedor,
    fecha_inicio_relacion,
    fecha_fin_relacion,
    sitio_web,
    requiere_contrato,
    estado_proveedor,
    observaciones,
    idcat_proveedor,
    fecha_registro
) VALUES
(36,  'PROV-00036', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 1, GETDATE()),
(37,  'PROV-00037', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 1, GETDATE()),
(38,  'PROV-00038', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 1, GETDATE()),
(39,  'PROV-00039', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 2, GETDATE()),
(40,  'PROV-00040', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 2, GETDATE()),
(41,  'PROV-00041', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 2, GETDATE()),
(42,  'PROV-00042', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 3, GETDATE()),
(43,  'PROV-00043', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 3, GETDATE()),
(44,  'PROV-00044', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 4, GETDATE()),
(45,  'PROV-00045', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 5, GETDATE()),
(46,  'PROV-00046', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 5, GETDATE()),
(47,  'PROV-00047', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 6, GETDATE()),
(48,  'PROV-00048', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 7, GETDATE()),
(49,  'PROV-00049', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 7, GETDATE()),
(50,  'PROV-00050', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 8, GETDATE()),
(81,  'PROV-00081', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 9, GETDATE()),
(82,  'PROV-00082', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 10, GETDATE()),
(83,  'PROV-00083', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 11, GETDATE()),
(84,  'PROV-00084', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 12, GETDATE()),
(85,  'PROV-00085', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 13, GETDATE()),
(86,  'PROV-00086', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 14, GETDATE()),
(87,  'PROV-00087', '2026-06-19', NULL, NULL, 0, 'Activo', NULL, 15, GETDATE());

--Tabla Persona
/*INSERT INTO rrhh.Persona
SELECT
    tipo_persona,
    nombres,
    apaterno,
    amaterno,
    razon_social,
    nombre_comercial,
    idtipodocumento,
    numero_documento,
	telefono,
    email,
    idnacionalidad,
    estado,
    GETDATE() AS fecha_registro
FROM TURISMO_JLLB.rrhh.persona*/

--Tabla Proveedor
SELECT * FROM Compras.Proveedor
-- Cargar proveedores faltantes
CREATE TABLE #Proveedor (idpersona int, idcategoria int, contacto nvarchar(500), calificacion decimal(10,2));
INSERT INTO #Proveedor SELECT * FROM TURISMOPERU_JLLB.JLLB.Proveedor;
INSERT INTO Compras.Proveedor (idpersona,idcat_proveedor,fecha_inicio_relacion,fecha_registro)
SELECT D.idpersona,
    D.idcategoria,
    CAST(P.fecha_registro AS date), P.fecha_registro
FROM #Proveedor D INNER JOIN RRHH.Persona P ON D.idpersona=P.idpersona
WHERE NOT EXISTS (SELECT 1 FROM Compras.Proveedor T WHERE T.idpersona=D.idpersona);
DROP TABLE #Proveedor;


--Tabla Direccion_Proveedor
SELECT * FROM Compras.Direccion_Proveedor;
INSERT INTO Compras.Direccion_Proveedor
    (idpersona,iddireccion,tipo_direccion,es_principal,estado_direccion,fecha_registro)
SELECT D.id_persona, D.id_direccion,
    CASE WHEN D.tipo_direccion='Correspondencia' THEN 'Envio' ELSE D.tipo_direccion END,
    D.es_principal, 'Activo', GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion_Proveedor D
WHERE NOT EXISTS (SELECT 1 FROM Compras.Direccion_Proveedor P WHERE P.idpersona=D.id_persona AND P.iddireccion=D.id_direccion);
-- 'Fiscal', 'Envio', 'Fisica', 'Atencion', 'Pago',
-- 'Sucursal', 'Almacen', 'Operativa'

-- Tabla Hospedaje Alojamiento
SELECT * from Hospedaje.Alojamiento
IF NOT EXISTS (SELECT 1 FROM Hospedaje.Alojamiento) BEGIN SET IDENTITY_INSERT Hospedaje.Alojamiento ON; INSERT INTO Hospedaje.Alojamiento (idalojamiento,idtipoalojamiento,nombre,telefono,correo,Categoria_Estrellas,fecha_registro)
select
	id_alojamiento, id_tipoalojamiento,
	nombre,
	Telefono,
	Email as correo,
	Categoria_Estrellas,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.alojamiento; SET IDENTITY_INSERT Hospedaje.Alojamiento OFF; END

--Tabla Direccion_Alojamiento
SELECT * from Hospedaje.Direccion_Alojamiento
IF NOT EXISTS (SELECT 1 FROM Hospedaje.Direccion_Alojamiento) INSERT INTO Hospedaje.Direccion_Alojamiento
select
	id_alojamiento,
	id_direccion,
	tipo_direccion,
	Punto_Referencia as referencia,
	es_principal,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.direccion_alojamiento

/*
insert into compras.direccion_alojamiento
select *
from TURISMO_JLLB.direccion_alojamiento
*/

--Tabla Habitacion
--delete hospedaje.habitacion
--dbcc checkident ("hospedaje.habitacion",reseed, 0)
SELECT * from Hospedaje.Habitacion
SET IDENTITY_INSERT Hospedaje.Habitacion ON; INSERT INTO Hospedaje.Habitacion (idhabitacion,idpersona,idalojamiento,numero_habitacion,idtipohabitacion,precio_noche,estado,descripcion,fecha_registro)
SELECT
    H.id_habitacion, H.id_persona,
    H.id_alojamiento, H.numero_habitacion,
    H.id_tipo_habitacion,
    H.precio_noche,
    REPLACE(H.estado,'_',' '),
    H.descripcion,
    GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Habitacion H
WHERE NOT EXISTS (SELECT 1 FROM Hospedaje.Habitacion T WHERE T.idhabitacion=H.id_habitacion); SET IDENTITY_INSERT Hospedaje.Habitacion OFF;

--Tabla Proveedor Alojamiento
SELECT * from Hospedaje.Proveedor_Alojamiento
IF NOT EXISTS (SELECT 1 FROM Hospedaje.Proveedor_Alojamiento) INSERT INTO Hospedaje.Proveedor_Alojamiento
select
	id_persona as idpersona,
	id_alojamiento,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Proveedor_Alojamiento

--Tabla vehiculo
SELECT * from Transporte.Vehiculo
SET IDENTITY_INSERT Transporte.Vehiculo ON; INSERT INTO Transporte.Vehiculo (idvehiculo,idproveedor,idtipotransporte,placa,marca,modelo,capacidad_pasajeros,anio_fabricacion,precio_km,precio_hora,precio_dia,estado_vehiculo,fecha_registro)
select
	V.id_vehiculo, V.id_proveedor as idproveedor,
	T.idtipotransporte,
	V.placa,
	V.marca,
	V.modelo,
	V.capacidad_pasajeros,
	V.año_fabricacion,
	V.precio_por_km,
	V.precio_por_hora,
	null as precio_dia,
	CASE
        WHEN V.estado = 'En_servicio' THEN 'En Servicio'
        WHEN V.estado = 'En_mantenimiento' THEN 'En Mantenimiento'
        WHEN V.estado = 'Fuera_servicio' THEN 'Fuera Servicio'
        ELSE V.estado
    END AS estado_vehiculo,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.JLLB.Vehiculo V INNER JOIN TURISMOPERU_JLLB.JLLB.Tipo_Transporte D ON V.id_tipo_transporte=D.id_tipo_transporte INNER JOIN Transporte.Tipo_Transporte T ON D.nombre=T.nombre
WHERE NOT EXISTS (SELECT 1 FROM Transporte.Vehiculo X WHERE X.idvehiculo=V.id_vehiculo); SET IDENTITY_INSERT Transporte.Vehiculo OFF;
--Tabla Paquete_Hospedaje
SELECT * from Lugar.Paquete_Hospedaje
INSERT INTO Lugar.Paquete_Hospedaje
SELECT P.idpaquete, D.id_proveedor, D.noches, D.precio_noche, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Paquete_Hospedaje D
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON D.id_paquete=O.id_paquete INNER JOIN Lugar.Paquete P ON O.nombre=P.nombre_paquete
WHERE NOT EXISTS (SELECT 1 FROM Lugar.Paquete_Hospedaje T WHERE T.idpaquete=P.idpaquete AND T.idproveedor=D.id_proveedor);

--Tabla EMPLEADO
SELECT * from rrhh.Empleado

select
	*
from TURISMOPERU_JLLB.jllb.empleado

IF NOT EXISTS (SELECT 1 FROM rrhh.Empleado) INSERT INTO rrhh.Empleado
VALUES
(1, 1, 'EMP-001', '2018-03-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(2, 2, 'EMP-002', '2019-06-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(3, 12, 'EMP-003', '2019-08-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(4, 6, 'EMP-004', '2020-01-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(5, 14, 'EMP-005', '2020-04-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(6, 3, 'EMP-006', '2021-02-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(7, 3, 'EMP-007', '2021-05-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(8, 3, 'EMP-008', '2022-01-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(9, 11, 'EMP-009', '2021-08-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(10, 4, 'EMP-010', '2019-11-05', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(11, 4, 'EMP-011', '2020-03-12', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(12, 5, 'EMP-012', '2022-06-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(13, 5, 'EMP-013', '2023-01-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(14, 9, 'EMP-014', '2020-07-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(15, 9, 'EMP-015', '2021-09-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(16, 9, 'EMP-016', '2022-11-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(17, 7, 'EMP-017', '2021-04-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(18, 7, 'EMP-018', '2022-08-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(19, 10, 'EMP-019', '2023-03-01', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(20, 13, 'EMP-020', '2022-05-10', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(21, 8, 'EMP-021', '2019-09-15', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE()),
(22, 15, 'EMP-022', '2021-11-20', NULL, 'Indeterminado', 'Activo', 'Completa', 'General', NULL, NULL, NULL, NULL, GETDATE());
CREATE TABLE #Empleado (idpersona int, idcargo int, fecha_ingreso date, salario decimal(10,2));
INSERT INTO #Empleado SELECT * FROM TURISMOPERU_JLLB.JLLB.Empleado;
INSERT INTO RRHH.Empleado (idpersona,idcargo,fecha_ingreso,fecha_registro)
SELECT D.idpersona, D.idcargo, D.fecha_ingreso, P.fecha_registro
FROM #Empleado D INNER JOIN RRHH.Persona P ON P.idpersona=D.idpersona
WHERE NOT EXISTS (SELECT 1 FROM RRHH.Empleado T WHERE T.idpersona=D.idpersona);
DROP TABLE #Empleado;
--Tabla Direccion_Empleado
SELECT * from rrhh.Direccion_Empleado
IF NOT EXISTS (SELECT 1 FROM rrhh.Direccion_Empleado) INSERT INTO rrhh.Direccion_Empleado
select
	id_persona as idpersona,
	id_direccion,
	CASE
        WHEN tipo_direccion = 'Entrega' THEN 'Casa'
        WHEN tipo_direccion = 'Facturacion' THEN 'Trabajo'
        ELSE tipo_direccion
    END AS tipo_direccion,
	es_principal,
	'Activo' as estado_direccion,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Direccion_Empleado

/*
INSERT INTO RRHH.Direccion_Empleado
select
	*
from TURISMO_JLLB.RRHH.Direccion_Empleado
*/

--Tabla cliente
SELECT * from ventas.Cliente
--INSERT INTO ventas.Cliente
select
*
from TURISMOPERU_JLLB.jllb.Cliente

IF NOT EXISTS (SELECT 1 FROM ventas.cliente) INSERT INTO ventas.cliente
VALUES
(1, '1985-03-15', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(2, '1990-07-22', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(3, '1978-11-08', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(4, '1995-02-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(5, '1982-09-30', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(6, '1988-05-19', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(7, '1975-12-25', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(8, '1993-04-07', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(9, '1980-08-11', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(10, '1998-01-28', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(11, '1992-06-17', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(12, '1987-10-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(13, '1994-03-21', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(14, '1983-07-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(15, '1991-11-29', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(16, '1986-02-08', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(17, '1979-09-16', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(18, '1996-05-25', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(19, '1984-12-12', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(20, '1990-04-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(21, '1988-08-27', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(22, '1976-01-19', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(23, '1993-06-09', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(24, '1981-10-22', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(25, '1997-03-11', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(26, '1985-07-04', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(27, '1992-11-18', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(28, '1977-02-28', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(29, '1994-09-07', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(30, '1989-05-15', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(31, '1982-12-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(32, '1995-08-20', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(33, '1986-04-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(34, '1991-10-09', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(35, '1980-06-26', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(64, '1987-03-18', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(65, '1993-09-25', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(66, '1979-01-12', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(67, '1996-07-08', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(68, '1984-11-30', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(69, '1990-05-22', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(70, '1976-08-14', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(71, '1994-02-06', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(72, '1988-12-19', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(73, '1981-04-27', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(74, '1995-10-11', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(75, '1983-06-03', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(76, '1992-09-15', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(77, '1978-01-28', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE()),
(78, '1997-05-20', 'No especificado', NULL, NULL, NULL, NULL, 0, 'Bronce', GETDATE());

INSERT INTO Ventas.Cliente (idpersona,fecha_nacimiento,fecha_registro)
SELECT C.id_persona, C.fecha_nacimiento, P.fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Cliente C
INNER JOIN RRHH.Persona P ON C.id_persona=P.idpersona
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Cliente V WHERE V.idpersona=C.id_persona);


--Tabla direccion cliente
SELECT * from ventas.Direccion_Cliente
INSERT INTO Ventas.Direccion_Cliente
SELECT D.id_persona, D.id_direccion, D.tipo_direccion, D.es_principal,
    'Activo' as estado_direccion,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Direccion_Cliente D
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Direccion_Cliente T WHERE T.idpersona=D.id_persona AND T.iddireccion=D.id_direccion);


--Tabla reserva
--delete ventas.Reserva
--dbcc checkident ("ventas.Reserva",reseed, 0)

SELECT * from ventas.Reserva
SET IDENTITY_INSERT Ventas.Reserva ON; INSERT INTO Ventas.Reserva (idreserva,codigo_reserva,idcliente,idpaquete,idempleado,idalojamiento,idhabitacion,fecha_reserva,fecha_inicio,fecha_termino,numero_persona,precio_total,idestadoreserva,observaciones,fecha_registro)
SELECT R.id_reserva, R.codigo_reserva,
    R.id_cliente,
    P.idpaquete,
    R.id_empleado,
    R.id_alojamiento,
    R.id_habitacion,
    R.fecha_reserva,
    R.fecha_inicio,
    R.fecha_fin,
    R.numero_personas,
    R.precio_total,
    R.id_estado_reserva,
    R.observaciones, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Reserva R
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON R.id_paquete=O.id_paquete INNER JOIN Lugar.Paquete P ON O.nombre=P.nombre_paquete
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Reserva V WHERE V.idreserva=R.id_reserva);
SET IDENTITY_INSERT Ventas.Reserva OFF;

--Tabla Pago
--delete ventas.pago
--dbcc checkident ("ventas.pago",reseed, 0)
SELECT * from ventas.Pago
INSERT INTO Ventas.Pago
SELECT
    V.idreserva,
    P.id_medio_pago,
    P.monto,
    P.fecha_pago,
    P.numero_operacion,
    P.comprobante,
    P.estado,
    GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Pago P
INNER JOIN TURISMOPERU_JLLB.JLLB.Reserva R ON P.id_reserva=R.id_reserva INNER JOIN Ventas.Reserva V ON R.codigo_reserva=V.codigo_reserva
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Pago T WHERE T.num_operacion=P.numero_operacion);


--Tabla Reserva_Transporte
SELECT * from Transporte.Reserva_Transporte
INSERT INTO Transporte.Reserva_Transporte
SELECT T.id_reserva, T.id_vehiculo, T.fecha_servicio, T.hora_inicio, T.hora_fin, T.punto_recojo, T.punto_destino, T.precio, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Reserva_Transporte T
WHERE NOT EXISTS (SELECT 1 FROM Transporte.Reserva_Transporte D WHERE D.idreserva=T.id_reserva AND D.idvehiculo=T.id_vehiculo AND D.fecha_servicio=T.fecha_servicio);


--Tabla Reserva Habitacion
SELECT * from Hospedaje.Reserva_Habitacion
INSERT INTO Hospedaje.Reserva_Habitacion
SELECT
    R.id_reserva,
    R.id_habitacion,
    R.fecha_checkin,
    R.fecha_checkout,
    R.precio_noche,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Reserva_Habitacion R
WHERE NOT EXISTS (SELECT 1 FROM Hospedaje.Reserva_Habitacion H WHERE H.idreserva=R.id_reserva AND H.idhabitacion=R.id_habitacion);