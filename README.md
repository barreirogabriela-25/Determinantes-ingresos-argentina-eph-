
# Determinantes de los ingresos laborales en Argentina (EPH)

Análisis econométrico de los determinantes del ingreso laboral de los asalariados en Argentina, usando microdatos de la Encuesta Permanente de Hogares (EPH, INDEC) y regresión lineal múltiple (MCO) en R.

## Pregunta de investigación

¿Cómo se relacionan el género, el nivel educativo, la experiencia, el registro laboral, las horas trabajadas y la región con el ingreso de la ocupación principal?

## Datos

- Fuente: EPH, base de usuarios individual, segundo trimestre de 2026 (`usu_individual_T226.txt`), INDEC.
- Descarga oficial: https://www.indec.gob.ar/indec/web/Institucional-Indec-BasesDeDatos

## Muestra

Asalariados ocupados de 18 a 65 años, con ingreso de la ocupación principal positivo e información de registro laboral, horas, región y rama de actividad.

## Metodología

- Variable dependiente: logaritmo del ingreso de la ocupación principal (`P21`).
- Regresoras: mujer (referencia: varón), nivel educativo, experiencia potencial y su cuadrado, registro laboral, logaritmo de horas trabajadas y región.
- Estimación por MCO, ponderada por `PONDIIO`.
- Estadística descriptiva: ingreso promedio ponderado por género, educación, registro, región y rama.

## Estructura del repositorio

```
├── data/
│   └── usu_individual_T226.txt
├── scripts/
│   └── Analisis_econometrico.R
├── informe/
│   └── Informe_determinantes_ingresos.pdf
└── README.md
```

## Cómo reproducirlo

1. Clonar el repositorio y abrir R desde la carpeta raíz del proyecto.
2. Instalar los paquetes: `install.packages(c("tidyverse", "lmtest", "sandwich"))`.
3. Ejecutar `scripts/Analisis_econometrico.R`.

## Resultados

Los resultados y su interpretación están en el informe (`informe/Informe_determinantes_ingresos.pdf`).
