# PRACTICA CALIFICADA - ANALISIS ESTADISTICO


# 1. Crear carpeta de resultados si no existe
if (!dir.exists("resultados")) {
  dir.create("resultados")
}

# 2. Importar los datos
datos <- read.csv("datos/practica.csv")

# 3. Revisar los datos
cat("Registros recibidos:", nrow(datos), "\n")

# Verificar identificadores
if (anyDuplicated(datos$id) > 0) {
  stop("Hay identificadores duplicados.")
}

# Verificar rangos
if (any(datos$horas < 0, na.rm = TRUE)) {
  stop("Hay horas negativas.")
}

if (any(datos$puntaje < 0 | datos$puntaje > 20,
        na.rm = TRUE)) {
  stop("Hay puntajes fuera del rango 0-20.")
}

# 4. Seleccionar casos completos
datos_completos <- na.omit(datos[, c("horas", "puntaje")])

cat("Registros analizados:", nrow(datos_completos), "\n")
cat("Registros excluidos:", nrow(datos) - nrow(datos_completos), "\n")

# 5. Calcular estadisticos descriptivos
resumen <- data.frame(
  variable = c("Horas de estudio", "Puntaje"),
  media = c(mean(datos_completos$horas),
            mean(datos_completos$puntaje)),
  desviacion_estandar = c(sd(datos_completos$horas),
                          sd(datos_completos$puntaje))
)

write.csv(resumen, "resultados/resumen.csv",
          row.names = FALSE)

# 6. Crear grafico de dispersion
png("resultados/dispersion.png",
    width = 1000, height = 700)

plot(datos_completos$horas,
     datos_completos$puntaje,
     main = "Horas de estudio y puntaje",
     xlab = "Horas de estudio",
     ylab = "Puntaje obtenido",
     pch = 19)

dev.off()

# 7. Correlacion de Pearson
correlacion <- cor.test(
  datos_completos$horas,
  datos_completos$puntaje,
  method = "pearson"
)

# 8. Guardar resultados de correlacion
sink("resultados/correlacion.txt")

cat("CORRELACION DE PEARSON\n")
cat("Numero de casos:", nrow(datos_completos), "\n")
cat("Coeficiente r:", correlacion$estimate, "\n")
cat("Valor p:", correlacion$p.value, "\n")
cat("Intervalo de confianza 95%:\n")
print(correlacion$conf.int)
print(correlacion)

sink()

# 9. Guardar informacion de la sesion
writeLines(capture.output(sessionInfo()),
           "resultados/sesion.txt")

cat("ANALISIS FINALIZADO CORRECTAMENTE\n")

# 10. Mostrar una interpretacion general de la correlacion
if (correlacion$p.value < 0.05) {
  cat("La relacion entre las variables es estadisticamente significativa.\n")
} else {
  cat("No se encontro una relacion estadisticamente significativa.\n")
}