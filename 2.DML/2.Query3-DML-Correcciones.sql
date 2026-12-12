USE Turismo_TXZ;
GO

-- Correcciones y carga de registros faltantes (base de datos ya creada).
SET XACT_ABORT ON;
BEGIN TRANSACTION;

-- Cargo
SELECT idcargo, MIN(idcargo) OVER (PARTITION BY nomcargo) AS idcorrecto
INTO #Cargo FROM RRHH.Cargo;
UPDATE E SET idcargo = C.idcorrecto
FROM RRHH.Empleado E INNER JOIN #Cargo C ON E.idcargo = C.idcargo
WHERE C.idcargo <> C.idcorrecto;
DELETE C FROM RRHH.Cargo C INNER JOIN #Cargo D ON C.idcargo = D.idcargo
WHERE D.idcargo <> D.idcorrecto;
DROP TABLE #Cargo;

-- Subregion
SELECT idsubregion, MIN(idsubregion) OVER (PARTITION BY nomsubregion, codigo_ubigeo, idregion) AS idcorrecto
INTO #Subregion FROM TXZ.Subregion;
UPDATE C SET idsubregion = S.idcorrecto
FROM TXZ.Ciudad C INNER JOIN #Subregion S ON C.idsubregion = S.idsubregion
WHERE S.idsubregion <> S.idcorrecto;
DELETE S FROM TXZ.Subregion S INNER JOIN #Subregion D ON S.idsubregion = D.idsubregion
WHERE D.idsubregion <> D.idcorrecto;
DROP TABLE #Subregion;

-- Ciudad
SELECT idciudad, MIN(idciudad) OVER (PARTITION BY nomciudad, codigo_ubigeo, idsubregion) AS idcorrecto
INTO #Ciudad FROM TXZ.Ciudad;
UPDATE D SET idciudad = C.idcorrecto
FROM TXZ.Direccion D INNER JOIN #Ciudad C ON D.idciudad = C.idciudad
WHERE C.idciudad <> C.idcorrecto;
DELETE C FROM TXZ.Ciudad C INNER JOIN #Ciudad D ON C.idciudad = D.idciudad
WHERE D.idciudad <> D.idcorrecto;
DROP TABLE #Ciudad;

-- Direccion
SELECT iddireccion, MIN(iddireccion) OVER
    (PARTITION BY idciudad, tipo_calle, calle, numero, CONVERT(nvarchar(4000), referencia),
    codigo_postal, latitud, longitud, altitud) AS idcorrecto
INTO #Direccion FROM TXZ.Direccion;

UPDATE D SET iddireccion = C.idcorrecto
FROM Ventas.Direccion_Cliente D INNER JOIN #Direccion C ON D.iddireccion = C.iddireccion
WHERE C.iddireccion <> C.idcorrecto;
UPDATE D SET iddireccion = C.idcorrecto
FROM RRHH.Direccion_Empleado D INNER JOIN #Direccion C ON D.iddireccion = C.iddireccion
WHERE C.iddireccion <> C.idcorrecto;
UPDATE D SET iddireccion = C.idcorrecto
FROM Compras.Direccion_Proveedor D INNER JOIN #Direccion C ON D.iddireccion = C.iddireccion
WHERE C.iddireccion <> C.idcorrecto;
UPDATE D SET iddireccion = C.idcorrecto
FROM Hospedaje.Direccion_Alojamiento D INNER JOIN #Direccion C ON D.iddireccion = C.iddireccion
WHERE C.iddireccion <> C.idcorrecto;
UPDATE D SET iddireccion = C.idcorrecto
FROM Lugar.Direccion_LugarTuristico D INNER JOIN #Direccion C ON D.iddireccion = C.iddireccion
WHERE C.iddireccion <> C.idcorrecto;
DELETE D FROM TXZ.Direccion D INNER JOIN #Direccion C ON D.iddireccion = C.iddireccion
WHERE C.iddireccion <> C.idcorrecto;
DROP TABLE #Direccion;

SET IDENTITY_INSERT TXZ.Direccion ON;
INSERT INTO TXZ.Direccion (iddireccion, idciudad, tipo_calle, calle, numero, referencia,
    codigo_postal, latitud, longitud, altitud, fecha_registro)
SELECT D.id_direccion, D.id_ciudad, LEFT(D.calle, CHARINDEX(' ', D.calle + ' ') - 1),
    LTRIM(SUBSTRING(D.calle, CHARINDEX(' ', D.calle + ' ') + 1, LEN(D.calle))),
    D.numero, D.referencia, D.codigo_postal, D.latitud, D.longitud, D.altitud, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion D
WHERE NOT EXISTS (SELECT 1 FROM TXZ.Direccion T WHERE T.iddireccion = D.id_direccion);
SET IDENTITY_INSERT TXZ.Direccion OFF;

-- Persona
SET IDENTITY_INSERT RRHH.Persona ON;
INSERT INTO RRHH.Persona (idpersona, tipo_persona, nombres, apaterno, amaterno, razon_social,
    nombre_comercial, idtipodocumento, numero_documento, telefono, email, idnacionalidad, estado, fecha_registro)
SELECT P.id_persona, P.tipo_persona, P.nombres, P.apaterno, P.amaterno, P.razon_social,
    P.nombre_comercial, P.id_tipo_documento, P.numero_documento,
    CASE WHEN P.telefono IS NOT NULL AND LEN(LTRIM(RTRIM(P.telefono))) >= 9
        AND P.telefono NOT LIKE '%[^0-9]%' THEN '(+51)' + LTRIM(RTRIM(P.telefono)) ELSE NULL END,
    P.email, P.id_nacionalidad, P.estado, P.fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Persona P
WHERE NOT EXISTS (SELECT 1 FROM RRHH.Persona D WHERE D.idpersona = P.id_persona);
SET IDENTITY_INSERT RRHH.Persona OFF;

-- Proveedor
CREATE TABLE #Proveedor (idpersona int, idcategoria int, contacto nvarchar(500), calificacion decimal(10,2));
INSERT INTO #Proveedor SELECT * FROM TURISMOPERU_JLLB.JLLB.Proveedor;
INSERT INTO Compras.Proveedor (idpersona, idcat_proveedor, fecha_inicio_relacion, fecha_registro)
SELECT D.idpersona, D.idcategoria, CAST(P.fecha_registro AS date), P.fecha_registro
FROM #Proveedor D INNER JOIN RRHH.Persona P ON P.idpersona = D.idpersona
WHERE NOT EXISTS (SELECT 1 FROM Compras.Proveedor T WHERE T.idpersona = D.idpersona);
DROP TABLE #Proveedor;

-- Empleado
CREATE TABLE #Empleado (idpersona int, idcargo int, fecha_ingreso date, salario decimal(10,2));
INSERT INTO #Empleado SELECT * FROM TURISMOPERU_JLLB.JLLB.Empleado;
INSERT INTO RRHH.Empleado (idpersona, idcargo, fecha_ingreso, fecha_registro)
SELECT D.idpersona, D.idcargo, D.fecha_ingreso, P.fecha_registro
FROM #Empleado D INNER JOIN RRHH.Persona P ON P.idpersona = D.idpersona
WHERE NOT EXISTS (SELECT 1 FROM RRHH.Empleado T WHERE T.idpersona = D.idpersona);
DROP TABLE #Empleado;

-- Cliente
INSERT INTO Ventas.Cliente (idpersona, fecha_nacimiento, fecha_registro)
SELECT C.id_persona, C.fecha_nacimiento, P.fecha_registro
FROM TURISMOPERU_JLLB.JLLB.Cliente C
INNER JOIN RRHH.Persona P ON C.id_persona = P.idpersona
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Cliente V WHERE V.idpersona = C.id_persona);

-- Direccion_Proveedor
INSERT INTO Compras.Direccion_Proveedor (idpersona, iddireccion, tipo_direccion, es_principal, estado_direccion, fecha_registro)
SELECT D.id_persona, D.id_direccion,
    CASE WHEN D.tipo_direccion = 'Correspondencia' THEN 'Envio' ELSE D.tipo_direccion END,
    D.es_principal, 'Activo', GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion_Proveedor D
WHERE NOT EXISTS (SELECT 1 FROM Compras.Direccion_Proveedor P
    WHERE P.idpersona = D.id_persona AND P.iddireccion = D.id_direccion);
DELETE P FROM Compras.Direccion_Proveedor P
WHERE P.idpersona = 87 AND P.iddireccion = 64
    AND NOT EXISTS (SELECT 1 FROM TURISMOPERU_JLLB.JLLB.Direccion_Proveedor D
        WHERE D.id_persona = P.idpersona AND D.id_direccion = P.iddireccion);

-- Habitacion
SET IDENTITY_INSERT Hospedaje.Habitacion ON;
INSERT INTO Hospedaje.Habitacion (idhabitacion, idpersona, idalojamiento, numero_habitacion, idtipohabitacion,
    precio_noche, estado, descripcion, fecha_registro)
SELECT H.id_habitacion, H.id_persona, H.id_alojamiento, H.numero_habitacion, H.id_tipo_habitacion,
    H.precio_noche, REPLACE(H.estado, '_', ' '), H.descripcion, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Habitacion H
WHERE NOT EXISTS (SELECT 1 FROM Hospedaje.Habitacion T WHERE T.idhabitacion = H.id_habitacion);
SET IDENTITY_INSERT Hospedaje.Habitacion OFF;
UPDATE H SET H.idpersona = D.id_persona
FROM Hospedaje.Habitacion H INNER JOIN TURISMOPERU_JLLB.JLLB.Habitacion D ON H.idhabitacion = D.id_habitacion
WHERE H.idpersona <> D.id_persona;

-- Proveedor_Alojamiento
DELETE FROM Hospedaje.Proveedor_Alojamiento;
INSERT INTO Hospedaje.Proveedor_Alojamiento (idpersona, idalojamiento, fecha_registro)
SELECT id_persona, id_alojamiento, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Proveedor_Alojamiento;

-- Vehiculo
UPDATE V SET V.idproveedor = O.id_proveedor
FROM Transporte.Vehiculo V INNER JOIN TURISMOPERU_JLLB.JLLB.Vehiculo O ON V.placa = O.placa
WHERE V.idproveedor <> O.id_proveedor;
SET IDENTITY_INSERT Transporte.Vehiculo ON;
INSERT INTO Transporte.Vehiculo (idvehiculo, idproveedor, placa, marca, modelo, capacidad_pasajeros,
    anio_fabricacion, precio_km, precio_hora, precio_dia, estado_vehiculo, fecha_registro)
SELECT V.id_vehiculo, V.id_proveedor, V.placa, V.marca, V.modelo, V.capacidad_pasajeros,
    V.año_fabricacion, V.precio_por_km, V.precio_por_hora, NULL, REPLACE(V.estado, '_', ' '), GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Vehiculo V
WHERE NOT EXISTS (SELECT 1 FROM Transporte.Vehiculo T WHERE T.idvehiculo = V.id_vehiculo);
SET IDENTITY_INSERT Transporte.Vehiculo OFF;

-- Paquete_Hospedaje
DELETE FROM Lugar.Paquete_Hospedaje;
INSERT INTO Lugar.Paquete_Hospedaje (idpaquete, idproveedor, noches, precio_noche, fecha_registro)
SELECT P.idpaquete, D.id_proveedor, D.noches, D.precio_noche, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Paquete_Hospedaje D
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON D.id_paquete = O.id_paquete
INNER JOIN Lugar.Paquete P ON O.nombre = P.nombre_paquete;

-- Paquete_Lugar
DELETE FROM Lugar.Paquete_Lugar;
INSERT INTO Lugar.Paquete_Lugar (idpaquete, idlugarturistico, orden_visita, tiempo_visita_horas, fecha_registro)
SELECT P.idpaquete, L.idlugarturistico, D.orden_visita, D.tiempo_visita_horas, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Paquete_Lugar D
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON D.id_paquete = O.id_paquete
INNER JOIN Lugar.Paquete P ON O.nombre = P.nombre_paquete
INNER JOIN TURISMOPERU_JLLB.JLLB.Lugar_turistico T ON D.id_lugarturistico = T.id_lugarturistico
INNER JOIN Lugar.Lugar_turistico L ON T.nombre = L.nombre;

-- Direccion_LugarTuristico
DELETE FROM Lugar.Direccion_LugarTuristico;
INSERT INTO Lugar.Direccion_LugarTuristico (idlugarturistico, iddireccion, tipo_direccion, referencia, es_principal, fecha_registro)
SELECT L.idlugarturistico, D.id_direccion, D.tipo_direccion, D.Punto_Referencia, D.es_principal, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion_LugarTuristico D
INNER JOIN TURISMOPERU_JLLB.JLLB.Lugar_turistico O ON D.id_lugarturistico = O.id_lugarturistico
INNER JOIN Lugar.Lugar_turistico L ON O.nombre = L.nombre;

-- Direccion_Cliente
DELETE FROM Ventas.Direccion_Cliente;
INSERT INTO Ventas.Direccion_Cliente (idpersona, iddireccion, tipo_direccion, es_principal, estado_direccion, fecha_registro)
SELECT id_persona, id_direccion, tipo_direccion, es_principal, 'Activo', GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion_Cliente;

-- Direccion_Empleado
DELETE FROM RRHH.Direccion_Empleado;
INSERT INTO RRHH.Direccion_Empleado (idpersona, iddireccion, tipo_direccion, es_principal, estado_direccion, fecha_registro)
SELECT id_persona, id_direccion,
    CASE WHEN tipo_direccion = 'Entrega' THEN 'Casa'
         WHEN tipo_direccion = 'Facturacion' THEN 'Trabajo' ELSE tipo_direccion END,
    es_principal, 'Activo', GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Direccion_Empleado;

-- Reserva
SET IDENTITY_INSERT Ventas.Reserva ON;
INSERT INTO Ventas.Reserva (idreserva, codigo_reserva, idcliente, idpaquete, idempleado, idalojamiento,
    idhabitacion, fecha_reserva, fecha_inicio, fecha_termino, numero_persona, precio_total, idestadoreserva,
    observaciones, fecha_registro)
SELECT R.id_reserva, R.codigo_reserva, R.id_cliente, P.idpaquete, R.id_empleado, R.id_alojamiento,
    R.id_habitacion, R.fecha_reserva, R.fecha_inicio, R.fecha_fin, R.numero_personas, R.precio_total,
    R.id_estado_reserva, R.observaciones, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Reserva R
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON R.id_paquete = O.id_paquete
INNER JOIN Lugar.Paquete P ON O.nombre = P.nombre_paquete
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Reserva V WHERE V.idreserva = R.id_reserva);
SET IDENTITY_INSERT Ventas.Reserva OFF;

UPDATE V SET V.idcliente = R.id_cliente, V.idempleado = R.id_empleado, V.idpaquete = P.idpaquete
FROM Ventas.Reserva V
INNER JOIN TURISMOPERU_JLLB.JLLB.Reserva R ON V.codigo_reserva = R.codigo_reserva
INNER JOIN TURISMOPERU_JLLB.JLLB.Paquete O ON R.id_paquete = O.id_paquete
INNER JOIN Lugar.Paquete P ON O.nombre = P.nombre_paquete;

-- Pago
;WITH Duplicados AS (
    SELECT idpago, ROW_NUMBER() OVER (PARTITION BY num_operacion ORDER BY idpago) AS fila
    FROM Ventas.Pago
)
DELETE FROM Duplicados WHERE fila > 1;

INSERT INTO Ventas.Pago (idreserva, idmediopago, monto, fecha_pago, num_operacion, comprobante, estado_pago, fecha_registro)
SELECT V.idreserva, P.id_medio_pago, P.monto, P.fecha_pago, P.numero_operacion, P.comprobante, P.estado, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Pago P
INNER JOIN TURISMOPERU_JLLB.JLLB.Reserva R ON P.id_reserva = R.id_reserva
INNER JOIN Ventas.Reserva V ON R.codigo_reserva = V.codigo_reserva
WHERE NOT EXISTS (SELECT 1 FROM Ventas.Pago T WHERE T.num_operacion = P.numero_operacion);

-- Reserva_Transporte
INSERT INTO Transporte.Reserva_Transporte (idreserva, idvehiculo, fecha_servicio, hora_inicio, hora_fin,
    punto_recojo, punto_destino, precio, fecha_registro)
SELECT R.idreserva, V.idvehiculo, T.fecha_servicio, T.hora_inicio, T.hora_fin,
    T.punto_recojo, T.punto_destino, T.precio, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Reserva_Transporte T
INNER JOIN Ventas.Reserva R ON T.id_reserva = R.idreserva
INNER JOIN Transporte.Vehiculo V ON T.id_vehiculo = V.idvehiculo
WHERE NOT EXISTS (SELECT 1 FROM Transporte.Reserva_Transporte D
    WHERE D.idreserva = R.idreserva AND D.idvehiculo = V.idvehiculo AND D.fecha_servicio = T.fecha_servicio);

-- Reserva_Habitacion
INSERT INTO Hospedaje.Reserva_Habitacion (idreserva, idhabitacion, fecha_checkin, fecha_checkout, precio_noche, fecha_registro)
SELECT R.id_reserva, R.id_habitacion, R.fecha_checkin, R.fecha_checkout, R.precio_noche, GETDATE()
FROM TURISMOPERU_JLLB.JLLB.Reserva_Habitacion R
WHERE NOT EXISTS (SELECT 1 FROM Hospedaje.Reserva_Habitacion H
    WHERE H.idreserva = R.id_reserva AND H.idhabitacion = R.id_habitacion);

-- Verificar cantidades antes de confirmar la transaccion.
IF (SELECT COUNT(*) FROM RRHH.Cargo) <> 16
    OR (SELECT COUNT(*) FROM TXZ.Subregion) <> 196
    OR (SELECT COUNT(*) FROM TXZ.Ciudad) <> 1812
    OR (SELECT COUNT(*) FROM TXZ.Direccion) <> 66
    OR (SELECT COUNT(*) FROM RRHH.Persona) <> 110
    OR (SELECT COUNT(*) FROM Compras.Proveedor) <> 23
    OR (SELECT COUNT(*) FROM RRHH.Empleado) <> 23
    OR (SELECT COUNT(*) FROM Ventas.Cliente) <> 51
    OR (SELECT COUNT(*) FROM Compras.Direccion_Proveedor) <> 73
    OR (SELECT COUNT(*) FROM Hospedaje.Habitacion) <> 40
    OR (SELECT COUNT(*) FROM Hospedaje.Proveedor_Alojamiento) <> 118
    OR (SELECT COUNT(*) FROM Transporte.Vehiculo) <> 55
    OR (SELECT COUNT(*) FROM Lugar.Paquete_Hospedaje) <> 49
    OR (SELECT COUNT(*) FROM Lugar.Paquete_Lugar) <> 143
    OR (SELECT COUNT(*) FROM Lugar.Direccion_LugarTuristico) <> 95
    OR (SELECT COUNT(*) FROM Ventas.Direccion_Cliente) <> 49
    OR (SELECT COUNT(*) FROM RRHH.Direccion_Empleado) <> 44
    OR (SELECT COUNT(*) FROM Ventas.Reserva) <> 100
    OR (SELECT COUNT(*) FROM Ventas.Pago) <> 115
    OR (SELECT COUNT(*) FROM Transporte.Reserva_Transporte) <> 175
    OR (SELECT COUNT(*) FROM Hospedaje.Reserva_Habitacion) <> 82
BEGIN
    ROLLBACK TRANSACTION;
    THROW 50001, 'Las cantidades no coinciden con la carga esperada.', 1;
END;

COMMIT TRANSACTION;
GO

-- Evidencia de cantidad de datos cargados
SELECT s.name AS Esquema, t.name AS Tabla, dp.name AS Usuario,
    SUM(p.rows) AS TotalRegistros
FROM sys.tables t
INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
INNER JOIN sys.database_principals dp ON s.principal_id = dp.principal_id
INNER JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY s.name, t.name, dp.name
ORDER BY s.name, t.name;
