SELECT
    año, 
    entidad, 
    municipio, 
    SUM(acciones) AS total_creditos, 
    SUM(monto) AS monto_total
FROM dbo.Tfinanciamientos
WHERE (modalidad = 1 OR modalidad = 3)
AND (entidad <> 'No distribuido' AND municipio <> 'No distribuido')
GROUP BY año, entidad, municipio
ORDER BY año ASC, entidad, total_creditos DESC;
