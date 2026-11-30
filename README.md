# PRÁCTICA-CALIFICADA-4
En este trabajo se analiza la relación entre las horas dedicadas a practicar R y los resultados obtenidos en una evaluación de estadística. Se utilizan datos simulados para realizar el análisis y presentar los resultados de manera organizada y reproducible.

## Objetivo
Evaluar la relación entre las horas dedicadas a practicar R y los puntajes obtenidos en una evaluación de estadística mediante estadística descriptiva y correlación de Pearson.

## Origen de los datos
Se utilizaron datos simulados con fines académicos, correspondientes a 11 registros.

## Estructura del proyecto
- analisis.R: script principal del análisis.
- datos/practica.csv: base de datos original.
- resultados/resumen.csv: resumen estadístico.
- resultados/dispersion.png: gráfico de dispersión.
- resultados/correlacion.txt: resultados de la correlación.
- resultados/sesion.txt: información de la sesión de R.

## Tratamiento de datos faltantes
Se recibieron 11 registros. Se excluyó 1 registro por presentar un puntaje faltante (NA), por lo que se analizaron 10 casos completos.

## Requisitos
- R
- RStudio
- Git

## Reproducción del análisis
1. Clonar el repositorio.
2. Abrir el proyecto en RStudio.     
3. Ejecutar source("analisis.R").
4. Revisar los archivos generados en la carpeta resultados.

## Autora
- Isabel Muñante

## Preguntas sobre reproducibilidad y colaboración

# 1. ¿Qué información permite repetir el análisis con los mismos datos y qué se necesita para responder la misma pregunta con datos nuevos?

Para repetir el análisis con los mismos datos se necesita contar con la base de datos original, el script "analisis.R", la estructura de carpetas y los programas necesarios, como R. También es importante conocer los pasos para ejecutar el análisis y generar nuevamente los resultados. Si se desea responder la misma pregunta con datos nuevos, se debe reemplazar o actualizar la base de datos, manteniendo las mismas variables y un formato compatible con el script.

# 2. ¿Cuál es la diferencia entre un commit y un Pull Request (PR), y cómo la revisión permite detectar problemas de reproducibilidad?

Un commit es un registro de los cambios realizados en los archivos del proyecto. En cambio, un Pull Request es una solicitud para incorporar esos cambios a la rama principal del repositorio, permitiendo que otro integrante los revise antes de aceptarlos. Durante esta revisión se pueden detectar errores, como rutas incorrectas, nombres de archivos diferentes o instrucciones incompletas que impidan ejecutar el análisis correctamente.

## Interpretación de los resultados

El análisis de correlación de Pearson obtuvo un coeficiente de 0.940565, lo que indica una relación positiva fuerte entre las horas dedicadas a practicar R y los puntajes obtenidos en la evaluación. Además, se obtuvo un valor p de 0.0000508, menor que 0.05, por lo que la relación es estadísticamente significativa. Sin embargo, estos resultados muestran una asociación y no permiten afirmar que practicar más horas sea la causa directa de obtener mejores puntajes.

## Resultados descriptivos

Se analizaron 10 registros completos de un total de 11. La cantidad promedio de horas de práctica fue de 5.50 horas, mientras que el puntaje promedio obtenido fue de 15.30 puntos. La desviación estándar fue de 3.03 para las horas y 2.75 para los puntajes.
