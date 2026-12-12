/*
	LENGUAJE DE MANIPULACION DE DATOS (DML)
*/
USE Turismo_TXZ;
GO
--INSERTAR DATOS MEDIANTE CONSULTA

--Insertar Datos Tabla TXZ.PAIS
Select * from TXZ.pais
select * from TURISMOPERU_JLLB.JLLB.pais
IF NOT EXISTS (SELECT 1 FROM TXZ.PAIS) INSERT INTO TXZ.PAIS
Select
	nombrepais,
	codigo_iso as codigoiso,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.JLLB.pais
--FROM TURISMO_JLLB.JLLB.pais

-- Cargar Datos Tabla Nacionalidad
Select * from TXZ.Nacionalidad
select * from TURISMOPERU_JLLB.jllb.nacionalidad

/*IF NOT EXISTS (SELECT 1 FROM TXZ.Nacionalidad) INSERT INTO TXZ.Nacionalidad
select
	nombrenacionalidad as nomnacionalidad,
	id_pais as idpais,
	GETDATE() AS Fecha_registro
from TURISMOPERU_JLLB.jllb.nacionalidad*/

-- Cargar Datos Tabla Region (Departamentos)
select * from TXZ.Region
Select * from TURISMOPERU_JLLB.jllb.region
IF NOT EXISTS (SELECT 1 FROM TXZ.Region) INSERT INTO TXZ.Region
Select
	nombreregion as nomregion,
	codigo_ubigeo as codigoubigeo,
	id_pais as idpais,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.region

-- Cargar Datos Tabla Subregion (Provincias)
select * from TXZ.Subregion
Select * from TURISMOPERU_JLLB.jllb.subregion
IF NOT EXISTS (SELECT 1 FROM TXZ.subRegion) INSERT INTO TXZ.subRegion
Select
	nombresubregion as nomregion,
	codigo_ubigeo as codigo_ubigeo,
	id_region as idregion,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.subregion

-- Cargar Datos Tabla Ciudad (distritos)
select * from TXZ.ciudad
Select * from TURISMOPERU_JLLB.jllb.ciudad
IF NOT EXISTS (SELECT 1 FROM TXZ.ciudad) INSERT INTO TXZ.ciudad
Select
	nombreciudad as nomciudad,
	codigo_ubigeo as codigo_ubigeo,
	id_subregion as idsubregion,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.ciudad

-- Cargar Datos Tabla Direccion (distritos)
--DELETE TXZ.Direccion
--dbcc CHECKIDENT ('TXZ.Direccion', reseed, 0)
--ALTER TABLE TXZ.direccion
--ALTER COLUMN altitud DECIMAL(10,2) NULL;

--ALTER TABLE TXZ.direccion
--ALTER COLUMN longitud DECIMAL(11,8) NULL;

select * from TXZ.Direccion
Select * from TURISMOPERU_JLLB.jllb.direccion

IF NOT EXISTS (SELECT 1 FROM TXZ.direccion) INSERT INTO TXZ.direccion
SELECT
    id_ciudad,
    -- Extraer tipo de vía
    LEFT(calle, CHARINDEX(' ', calle + ' ') - 1) AS tipo_calle,
    -- Extraer nombre de la calle
    LTRIM(
        SUBSTRING(
		calle,
		CHARINDEX(' ', calle + ' ') + 1,
        LEN(calle)
    )) AS calle,
    numero,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud,
    GETDATE() as fecha_registro
FROM TURISMOPERU_JLLB.jllb.DIRECCION
where id_direccion != 66;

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

IF NOT EXISTS (SELECT 1 FROM lugar.Paquete_Lugar) INSERT INTO lugar.Paquete_Lugar
Select
	id_paquete,
	id_lugarturistico,
	orden_visita,
	tiempo_visita_horas,
	getdate() as fecha_registro
from turismoperu_jllb.jllb.paquete_lugar

--Tabla Direccion Lugar
Select * from lugar.Direccion_LugarTuristico
Select * from turismoperu_jllb.jllb.direccion_lugarturistico

IF NOT EXISTS (SELECT 1 FROM lugar.Direccion_LugarTuristico) INSERT INTO lugar.Direccion_LugarTuristico
Select
	id_lugarturistico,
	id_direccion,
	tipo_direccion,
	Punto_Referencia as referencia,
	es_principal,
	GETDATE () as fecha_registro
from turismoperu_jllb.jllb.direccion_lugarturistico


--Tabla RRHH Persona
Select * from rrhh.Persona
Select * from turismoperu_jllb.jllb.persona

--delete rrhh.Persona
--dbcc checkident ("rrhh.Persona", reseed, 0)

IF NOT EXISTS (SELECT 1 FROM rrhh.Persona) INSERT INTO rrhh.Persona
SELECT
    tipo_persona,
    nombres,
    apaterno,
    amaterno,
    razon_social,
    nombre_comercial,
    id_tipo_documento,
    numero_documento,
    CASE
        WHEN telefono IS NOT NULL
             AND LEN(LTRIM(RTRIM(telefono))) >= 9
             AND telefono NOT LIKE '%[^0-9]%'
        THEN '(+51)' + LTRIM(RTRIM(telefono))
        ELSE NULL
    END AS telefono,
    email,
    id_nacionalidad,
    estado,
    fecha_registro AS fecha_registro
FROM turismoperu_jllb.jllb.persona
where id_persona < 103;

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
/*insert into compras.Proveedor
select
	idpersona,
	cod_proveedor,
	fecha_inicio_relacion,
	fecha_fin_relacion,
	sitio_web,
	requiere_contrato,
	estado_proveedor,observaciones,idcat_proveedor,
	getdate() as fecha_Registro
from TURISMO_JLLB.Compras.Proveedor*/

--Tabla Direccion_Proveedor
IF NOT EXISTS (SELECT 1 FROM Compras.Direccion_Proveedor WHERE idpersona=87 AND iddireccion=64) INSERT INTO Compras.Direccion_Proveedor
values (87,64, 'Fiscal',0,'Activo',getdate())

--> 'Fiscal', 'Envio', 'Fisica', 'Atencion', 'Pago',
-->'Sucursal', 'Almacen', 'Operativa'

SELECT * FROM Compras.Direccion_Proveedor
/*insert into compras.Direccion_Proveedor
select *
from TURISMO_JLLB.Compras.Direccion_Proveedor*/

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
IF NOT EXISTS (SELECT 1 FROM Hospedaje.Habitacion) BEGIN SET IDENTITY_INSERT Hospedaje.Habitacion ON; INSERT INTO Hospedaje.Habitacion (idhabitacion,idpersona,idalojamiento,numero_habitacion,idtipohabitacion,precio_noche,estado,descripcion,fecha_registro)
select
	id_habitacion, id_persona + 1 as idpersona,
	id_alojamiento, numero_habitacion,
	id_tipo_habitacion,
	precio_noche,
	estado,
	descripcion,
	getdate() as fecha_Registro
from TURISMOPERU_JLLB.jllb.habitacion
where estado <> 'Fuera_Servicio'; SET IDENTITY_INSERT Hospedaje.Habitacion OFF; END

--Tabla Proveedor Alojamiento
SELECT * from Hospedaje.Proveedor_Alojamiento
IF NOT EXISTS (SELECT 1 FROM Hospedaje.Proveedor_Alojamiento) INSERT INTO Hospedaje.Proveedor_Alojamiento
select
	id_persona + 1 as idpersona,
	id_alojamiento,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Proveedor_Alojamiento

--Tabla vehiculo
SELECT * from Transporte.Vehiculo
IF NOT EXISTS (SELECT 1 FROM Transporte.Vehiculo) BEGIN SET IDENTITY_INSERT Transporte.Vehiculo ON; INSERT INTO Transporte.Vehiculo (idvehiculo,idproveedor,placa,marca,modelo,capacidad_pasajeros,anio_fabricacion,precio_km,precio_hora,precio_dia,estado_vehiculo,fecha_registro)
select
	id_vehiculo, id_proveedor + 1 as idproveedor,
	--id_tipo_transporte,
	placa,
	marca,
	modelo,
	capacidad_pasajeros,
	año_fabricacion,
	precio_por_km,
	precio_por_hora,
	null as precio_dia,
	CASE
        WHEN estado = 'En_servicio' THEN 'En Servicio'
        WHEN estado = 'En_mantenimiento' THEN 'En Mantenimiento'
        WHEN estado = 'Fuera_servicio' THEN 'Fuera Servicio'
        ELSE estado
    END AS estado_vehiculo,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.vehiculo; SET IDENTITY_INSERT Transporte.Vehiculo OFF; END

--Tabla Paquete_Hospedaje
SELECT * from Lugar.Paquete_Hospedaje
IF NOT EXISTS (SELECT 1 FROM Lugar.Paquete_Hospedaje) INSERT INTO Lugar.Paquete_Hospedaje
select
	id_paquete, id_proveedor + 1 as idproveedor, noches, precio_noche,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Paquete_Hospedaje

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


/*INSERT INTO RRHH.empleado
select
	*
from TURISMO_JLLB.RRHH.empleado*/

--Tabla Direccion_Empleado
SELECT * from rrhh.Direccion_Empleado
IF NOT EXISTS (SELECT 1 FROM rrhh.Direccion_Empleado) INSERT INTO rrhh.Direccion_Empleado
select
	id_persona + 1 as idpersona,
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

/*
INSERT INTO Ventas.Cliente
select
	*
from TURISMO_JLLB.Ventas.Cliente
*/

--Tabla direccion cliente
SELECT * from ventas.Direccion_Cliente
IF NOT EXISTS (SELECT 1 FROM ventas.Direccion_Cliente) INSERT INTO ventas.Direccion_Cliente
select
id_persona + 1 as idpersona, id_direccion, tipo_direccion, es_principal,
'Activo' as estado_direccion,
GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.direccion_cliente
where id_persona <> 104

--Tabla reserva
--delete ventas.Reserva
--dbcc checkident ("ventas.Reserva",reseed, 0)

SELECT * from ventas.Reserva
IF NOT EXISTS (SELECT 1 FROM Ventas.Reserva) BEGIN SET IDENTITY_INSERT Ventas.Reserva ON; INSERT INTO Ventas.Reserva (idreserva,codigo_reserva,idcliente,idpaquete,idempleado,idalojamiento,idhabitacion,fecha_reserva,fecha_inicio,fecha_termino,numero_persona,precio_total,idestadoreserva,observaciones,fecha_registro)
select
	id_reserva, codigo_reserva,
	id_cliente + 1 as idcliente,
	id_paquete,
	id_empleado + 1 as idempleado,
	id_alojamiento,
	id_habitacion,
	fecha_reserva,
	fecha_inicio,
	fecha_fin,
	numero_personas,
	precio_total,
	id_estado_reserva,
	observaciones,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.reserva
where id_habitacion<40; SET IDENTITY_INSERT Ventas.Reserva OFF; END

--Tabla Pago
--delete ventas.pago
--dbcc checkident ("ventas.pago",reseed, 0)
SELECT * from ventas.Pago
IF NOT EXISTS (SELECT 1 FROM Ventas.Pago) INSERT INTO Ventas.Pago
select
	id_reserva,
	id_medio_pago,
	monto,
	fecha_pago,
	numero_operacion,
	comprobante,
	estado,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.pago
where id_reserva <99 AND id_reserva IN (SELECT idreserva FROM Ventas.Reserva)
order by fecha_pago asc


--Tabla Reserva_Transporte
SELECT * from Transporte.Reserva_Transporte
IF NOT EXISTS (SELECT 1 FROM Transporte.Reserva_Transporte) INSERT INTO Transporte.Reserva_Transporte
select
id_reserva, id_vehiculo, fecha_servicio, hora_inicio, hora_fin, punto_recojo, punto_destino, precio, GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Reserva_Transporte
where id_vehiculo not in (2,3) AND id_reserva IN (SELECT idreserva FROM Ventas.Reserva) AND id_vehiculo IN (SELECT idvehiculo FROM Transporte.Vehiculo)

--Tabla Reserva Habitacion
SELECT * from Hospedaje.Reserva_Habitacion
IF NOT EXISTS (SELECT 1 FROM Hospedaje.Reserva_Habitacion) INSERT INTO Hospedaje.Reserva_Habitacion
select
	id_reserva,
	id_habitacion,
	fecha_checkin,
	fecha_checkout,
	precio_noche,
	getdate() as fecha_registro
from TURISMOPERU_JLLB.jllb.reserva_habitacion
where id_habitacion <40 and id_reserva <99 AND id_reserva IN (SELECT idreserva FROM Ventas.Reserva) AND id_habitacion IN (SELECT idhabitacion FROM Hospedaje.Habitacion)