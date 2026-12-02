SELECT año, mes, cve_ent, entidad, cve_mun, municipio, organismo, modalidad, destino, tipo, sexo, edad_rango, ingresos_rango, vivienda_valor,
    CAST(acciones AS FLOAT) AS acciones, 
    CAST(monto AS FLOAT) AS monto        
INTO dbo.[Tfinanciamientos_2016-2026]
FROM (
    SELECT * FROM dbo.financiamientos_2026
    UNION ALL
    SELECT * FROM dbo.financiamientos_2025
    UNION ALL
    SELECT * FROM dbo.financiamientos_2024
    UNION ALL
    SELECT * FROM dbo.financiamientos_2023
    UNION ALL
    SELECT * FROM dbo.financiamientos_2022
    UNION ALL
    SELECT * FROM dbo.financiamientos_2021
    UNION ALL
    SELECT * FROM dbo.financiamientos_2020
    UNION ALL
    SELECT * FROM dbo.financiamientos_2019
    UNION ALL
    SELECT * FROM dbo.financiamientos_2018
    UNION ALL
    SELECT * FROM dbo.financiamientos_2017
    UNION ALL
    SELECT * FROM dbo.financiamientos_2016
) AS DatosCombinados;
