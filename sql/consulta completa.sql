USE financiamientos
SELECT 
    entidad, 
    año, 
    SUM(monto) AS total, 
    CAST(SUM(monto) AS FLOAT) / NULLIF(SUM(acciones), 0) AS promedio_por_credito,
    SUM(acciones) AS numero_de_creditos,
    CASE
        WHEN sexo = 1 THEN 'Hombres'
        WHEN sexo = 2 THEN 'Mujeres'
    END AS sexo,
    CASE
        WHEN edad_rango = 1 THEN '<29'
        WHEN edad_rango = 2 THEN '30 a 59'
        WHEN edad_rango = 3 THEN '60 o más'
    END AS rango_de_edad,
    CASE 
        WHEN modalidad = 1 THEN 'Vivienda nueva'
        WHEN modalidad = 2 THEN 'Mejoramientos'
        WHEN modalidad = 3 THEN 'Vivienda usada'
        WHEN modalidad = 4 THEN 'Otros programas'
    END AS tipo_de_credito,
    CASE
        WHEN ingresos_rango = 1 THEN '<=2.6 UMAs'
        WHEN ingresos_rango = 2 THEN '2.61 - 4 UMAs'
        WHEN ingresos_rango = 3 THEN '4.01 - 6.00 UMAs'
        WHEN ingresos_rango = 4 THEN '6.01 - 9.00 UMAs'
        WHEN ingresos_rango = 5 THEN '9.01 - 12.00 UMAs'
        WHEN ingresos_rango = 6 THEN '> 12.00 UMAs'
        ELSE 'No especificado'
    END AS rango_de_ingresos
FROM dbo.Tfinanciamientos
WHERE sexo IS NOT NULL 
  AND ingresos_rango IS NOT NULL
  AND edad_rango IS NOT NULL
  AND monto > 0 
  AND acciones > 0
  GROUP BY 
    entidad, 
    año, 
    sexo, 
    edad_rango,
    modalidad, 
    ingresos_rango
ORDER BY 
    año ASC, 
    numero_de_creditos DESC;
