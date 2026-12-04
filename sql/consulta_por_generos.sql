USE financiamientos;

SELECT 
    entidad, 
    año, 
    SUM(monto) AS total, 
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
    END AS tipo_de_credito
FROM dbo.Tfinanciamientos
WHERE sexo IS NOT NULL 
  AND edad_rango IS NOT NULL
GROUP BY 
    entidad, 
    año, 
    sexo, 
    edad_rango, 
    modalidad 
ORDER BY 
    año ASC, 
    numero_de_creditos DESC;
