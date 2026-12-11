#### Análisis del Mercado de Créditos Hipotecarios en México (2016–2026)

#### Contexto y Objetivo del Proyecto

El sector hipotecario es un indicador clave del desarrollo económico y acceso a la vivienda en México. Este proyecto analiza más de **7 millones de financiamientos** (equivalentes a **$4.59 billones de pesos**) otorgados entre 2016 y 2026, utilizando datos abiertos del Sistema Nacional de Información e Indicadores de Vivienda (SNIIV). 

**Objetivo:** Identificar tendencias históricas de colocación, comportamiento del crédito promedio y brechas demográficas (por edad, género y nivel de ingresos) para apoyar la toma de decisiones en instituciones financieras o desarrolladoras inmobiliarias. 

#### Herramientas Utilizadas

* **SQL (SQL Server):** Unión de tablas anuales (2016–2026) y limpieza de datos nulos o inconsistentes.
* **Power BI:** Modelado dimensional (esquema estrella), creación de métricas dinámicas con DAX y visualización ejecutiva.

#### Proceso de ETL y Modelado de Datos

* **Limpieza y transformación:** Se consolidaron los archivos históricos anuales en una tabla maestra de datos. Se estandarizaron los catálogos de entidades federativas.
En un primer análisis exploratorio, se realizaron distintas "queries" en base al indicador a analizar. Realizando consultas por rangos de edades, genero y el tipo de crédito otorgado.
Al realizarlo de esta forma se encontraron inconsistencias en el total de créditos otorgados y el total del monto de los mismos, por lo que se decidió realizar una consulta centralizada con todos los indicadores claves (query "consulta_completa")
* **Arquitectura:** Se diseñó un modelo estrella conectando la tabla de hechos con tablas de dimensiones (Dim_Estados, DIM_Periodos, catálogos demográficos) para optimizar el rendimiento de las consultas.

<img width="1217" height="491" alt="image" src="https://github.com/user-attachments/assets/fe7f320b-d692-4dcf-892f-bc53a73381bc" />

#### Hallazgos Clave (Insights)
**Contracción cíclica en el volumen general:** El otorgamiento de créditos sigue un patrón marcado de dos años de caída por cada año de recuperación parcial, donde cada nuevo repunte alcanza un nivel inferior al máximo anterior. (Nota metodológica: El desplome en el último punto de la serie responde a datos parciales del año en curso a la fecha de extracción: octubre del año en curso, por lo que no refleja un cierre anual definitivo).
* **Tendencia decreciente en el segmento masculino:** Tras alcanzar su pico máximo al inicio de la serie, el crédito otorgado a hombres presenta periodos de descenso más prolongados (de 2 a 3 años consecutivos) y rebotes cada vez menores, siendo el principal impulsor de la contracción general.
* **Mayor resiliencia y crecimiento en el segmento femenino:** A diferencia del segmento masculino, el otorgamiento de créditos a mujeres muestra recuperaciones más altas y sostenidas, logrando superar sus picos previos y alcanzar su máximo histórico justo en el último año completo registrado.

* **Convergencia en volumen vs. brecha en capital (2025):** Aunque en 2025 el número de créditos otorgados a mujeres logró igualar por primera vez al de los hombres, el monto financiero mantuvo una brecha considerable de **$120.68 mil millones de pesos** ($368.68 mil millones en hombres frente a $248.00 mil millones en mujeres). Esto evidencia que, pese a alcanzarse la paridad en acceso operativo, el valor promedio por financiamiento (ticket promedio) sigue siendo notablemente menor para el segmento femenino.
* **Brecha de género por nivel salarial (Causa de la diferencia en capital):** Al cruzar el género con el rango de ingresos en UMAs, se observa que las mujeres alcanzan su mayor participación en el segmento de menores ingresos (**`<= 2.6 UMAs`**, con ~48.7% de los créditos y 46% del monto), pero su presencia disminuye de forma constante conforme aumenta el nivel salarial. En el segmento de mayores ingresos (**`> 12.00 UMAs`**, que concentra 1.82 billones de pesos), los hombres absorben cerca del **67%** del capital frente al **33%** de las mujeres, lo que explica estructuralmente por qué el ticket promedio femenino es menor a nivel nacional.

  
**Concentración de Capital y Ticket Promedio por Edad**

* **Predominio del grupo de 30 a 59 años en volumen y capital:** Este segmento concentra el 69.41% del total de créditos otorgados y absorbe el 76.24% del monto financiero total. Esta diferencia porcentual indica que, además de ser el grupo más activo, accede a financiamientos de mayor valor individual en comparación con los menores de 29 años (quienes representan el 26.79% de los créditos pero el 18.76% del capital).
* **Mayor ticket promedio y mejor desempeño en mujeres adultas mayores:** Aunque el segmento de 60 años o más representa la menor proporción del mercado (3.8% en operaciones y 4.99% en monto general), presenta un ticket promedio superior a la media. Al segmentar por género, las mujeres de 60 años o más absorben una mayor proporción del capital de su grupo (5.16%) frente a los hombres de la misma edad (4.89%), reflejando una mayor participación financiera en etapas maduras para el sector femenino.

**Distribución por Nivel Salarial (UMAs) y Edad**

* **Concentración de jóvenes (<29) en ingresos bajos y medios-bajos:** El segmento menor de 29 años alcanza su mayor participación en los rangos de hasta 6.00 UMAs, logrando su pico máximo en el nivel de **2.61 a 4.00 UMAs** (donde representa el 36.04% del monto financiado), seguido por el rango de **4.01 a 6.00 UMAs** (31.49%). A partir de las 6.01 UMAs su presencia cae de forma pronunciada hasta reducirse a apenas el 6.7% del capital en el segmento superior a 12.00 UMAs, reflejando la relación entre juventud y menores ingresos iniciales.
* **Dominio del grupo de 30 a 59 años en altos ingresos:** Este segmento mantiene el liderazgo en todos los niveles salariales, pero acentúa su participación en los extremos, especialmente en el nivel **mayor a 12.00 UMAs**, donde concentra el **86.62%** de las operaciones y el **86.64%** del monto (segmento que por sí solo absorbe 1.82 billones de pesos del capital total).
* **Mayor peso de adultos mayores (60 o más) en ingresos medios-altos y base:** A diferencia de los jóvenes, la participación en capital de los adultos mayores gana terreno en los niveles salariales superiores, alcanzando el **5.3%** en el rango de **9.01 a 12.00 UMAs** y el **6.67%** en **mayores a 12.00 UMAs**, además de mantener una presencia relevante en la base de hasta 2.6 UMAs (**5.4%**).

**Comportamiento por Tipo de Crédito y Cambio Estructural en 2025**

* **Liderazgo sostenido de la vivienda nueva y efecto inflación:** La adquisición de **vivienda nueva** domina el mercado en todos los años analizados, concentrando la mayor parte tanto de las operaciones como del capital financiado. Destaca que, aunque su número de créditos disminuyó gradualmente entre 2016 y 2024, el monto total colocado creció de forma sostenida hasta alcanzar su máximo en 2025, reflejando el encarecimiento continuo de la vivienda nueva.
* **Reconfiguración abrupta en 2025 (Vivienda usada vs. Mejoramientos):** Tras mantener un comportamiento estable de alrededor de 200,000 créditos anuales y un crecimiento constante en capital hasta 2024, la **vivienda usada** sufrió un desplome pronunciado en 2025 tanto en volumen como en monto. De forma inversa, los créditos para **mejoramientos** registraron en ese mismo año un repunte histórico en ambas métricas, posicionándose como el segundo motor de colocación financiera del país.


#### Recomendaciones Estratégicas de Negocio

* **Esquemas de cofinanciamiento para jóvenes (<29 años):** Dado que este segmento concentra el 26.79% de las operaciones pero apenas el 18.76% del capital (concentrándose en rangos salariales de hasta 6.00 UMAs), se recomienda diseñar productos de cofinanciamiento y tasas escalonadas para primera vivienda que compensen el encarecimiento del mercado y eleven su capacidad de compra.
* **Focalización regional y adaptación del portafolio:** Priorizar la oferta comercial en las entidades con mayor volumen y crédito promedio (como Ciudad de México, Nuevo León, Jalisco y Estado de México), equilibrando la colocación entre **vivienda nueva** (para segmentos de altos ingresos) y **mejoramientos** (aprovechando el fuerte dinamismo mostrado por este producto en 2025).
* **Impulso al crédito promedio en el segmento femenino:** Ante la paridad alcanzada en el número de créditos en 2025 frente a una brecha de capital de $120.68 mil millones de pesos, existe una oportunidad clara para ofrecer productos hipotecarios de mayor monto y consolidación patrimonial dirigidos a mujeres en edad productiva y madura (30 años en adelante).
