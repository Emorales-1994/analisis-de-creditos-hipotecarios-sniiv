SELECT año, entidad, SUM(acciones) AS numero_de_creditos, SUM(monto) AS total,
CASE
	WHEN edad_rango = 1 THEN '<29'
	WHEN edad_rango = 2 THEN '30 a 59'
	WHEN edad_rango = 3 THEN '60 o más'
END AS rango_de_edad
FROM dbo.Tfinanciamientos
WHERE entidad <> 'No distribuido' AND edad_rango IS NOT NULL
GROUP BY año, entidad, edad_rango
ORDER BY año, numero_de_creditos DESC;
