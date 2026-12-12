USE Turismo_TXZ;
GO

SELECT 
	s.name as Esquema,
	t.name as Tabla,
	dp.name as Usuario,
	sum(p.rows) as TotalRegistros
FROM SYS.tables t
INNER JOIN SYS.schemas S ON t.schema_id = S.schema_id
INNER JOIN SYS.database_principals DP ON s.principal_id = dp.principal_id
INNER JOIN SYS.partitions p ON T.object_id = P.object_id
WHERE P.index_id IN (0,1) 
GROUP BY S.name, T.name, DP.name
ORDER BY S.name, T.name;
GO