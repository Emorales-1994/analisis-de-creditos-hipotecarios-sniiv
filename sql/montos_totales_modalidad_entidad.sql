USE financiamientos
SELECT  entidad, año, SUM(acciones) AS numero_de_creditos, SUM(monto) AS monto_total,
CASE
	WHEN modalidad = 1 THEN 'Vivienda nueva'
	WHEN modalidad = 2 THEN 'Mejoramientos'
	WHEN modalidad = 3 THEN 'Vivienda usada'
	WHEN modalidad = 4 THEN 'Otros programas'
END AS tipo_de_credito
FROM dbo.Tfinanciamientos
WHERE  entidad <> 'No distribuido'
GROUP BY entidad, modalidad, año
ORDER BY año, monto_total DESC;
