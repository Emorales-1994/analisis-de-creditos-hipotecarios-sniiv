SELECT  CASE
	WHEN modalidad = 1 THEN 'Vivienda nueva'
	WHEN modalidad = 2 THEN 'Mejoramientos'
	WHEN modalidad = 3 THEN 'Vivienda usada'
	WHEN modalidad = 4 THEN 'Otros programas'
END AS tipo_de_credito, año, SUM(monto) AS total
FROM dbo.Tfinanciamientos
WHERE  entidad <> 'No distribuido'
GROUP BY  modalidad, año
ORDER BY año, modalidad, total DESC;
