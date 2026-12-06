
# PROYECTO: DETERMINANTES DE LOS INGRESOS LABORALES
# Argentina - EPH, segundo trimestre 2026
# Método: Regresión lineal múltiple (MCO)

library(tidyverse)
library(lmtest)
library(sandwich)


# IMPORTACIÓN DE DATOS

ind <- read.csv2(
  "usu_individual_T226.txt",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)


# CONSTRUCCIÓN DE LA BASE

base <- ind %>%
  filter(
    ESTADO == 1,
    CAT_OCUP == 3,
    between(CH06, 18, 65),
    P21 > 0,
    PP07H %in% c(1, 2),
    !is.na(PONDIIO),
    PONDIIO > 0
  ) %>%
  mutate(
    
    # Variable dependiente
    ln_ing = log(P21),
    
    # Género: categoría de referencia = varón
    mujer = if_else(CH04 == 2, 1, 0),
    
    # Educación
    educ = case_when(
      NIVEL_ED %in% c(7, 1) ~ "Primaria incompleta o menos",
      NIVEL_ED == 2 ~ "Primaria completa",
      NIVEL_ED == 3 ~ "Secundaria incompleta",
      NIVEL_ED == 4 ~ "Secundaria completa",
      NIVEL_ED == 5 ~ "Superior incompleta",
      NIVEL_ED == 6 ~ "Superior completa",
      TRUE ~ NA_character_
    ),
    
    # Años aproximados de educación
    anios_educ = case_when(
      NIVEL_ED == 7 ~ 0,
      NIVEL_ED == 1 ~ 4,
      NIVEL_ED == 2 ~ 7,
      NIVEL_ED == 3 ~ 10,
      NIVEL_ED == 4 ~ 12,
      NIVEL_ED == 5 ~ 14,
      NIVEL_ED == 6 ~ 17,
      TRUE ~ NA_real_
    ),
    
    # Experiencia potencial aproximada
    experiencia = pmax(CH06 - anios_educ - 6, 0),
    exp2 = experiencia^2 / 100,
    
    # Registro laboral
    registrado = if_else(PP07H == 1, 1, 0),
    
    # Horas trabajadas
    ln_horas = log(PP3E_TOT),
    
    # Región
    region = factor(
      REGION,
      levels = c(1, 40, 41, 42, 43, 44),
      labels = c("GBA", "NOA", "NEA", "Cuyo",
                 "Pampeana", "Patagonia")
    ),
    
    # Sector económico
    rama = factor(PP04B_COD)
    
  ) %>%
  filter(
    !is.na(educ),
    !is.na(experiencia),
    !is.na(region),
    !is.na(rama),
    !is.na(PP3E_TOT),
    PP3E_TOT > 0
  )


#  ESTADÍSTICA DESCRIPTIVA

# Cantidad de observaciones
nrow(base)

# Ingreso promedio según género
base %>%
  group_by(mujer) %>%
  summarise(
    ingreso_promedio = weighted.mean(as.numeric(P21), as.numeric(PONDIIO), na.rM = TRUE)
  )

# Ingreso promedio según educación
base %>%
  group_by(educ) %>%
  summarise(
    ingreso_promedio = weighted.mean(as.numeric(P21), as.numeric(PONDIIO), na.rM = TRUE))

# Ingreso promedio según registro laboral
base %>%
  group_by(registrado) %>%
  summarise(
    ingreso_promedio = weighted.mean(as.numeric(P21), as.numeric(PONDIIO), na.rM = TRUE))

# Ingreso promedio según región
base %>%
  group_by(region) %>%
  summarise(
    ingreso_promedio = weighted.mean(as.numeric(P21), as.numeric(PONDIIO), na.rM = TRUE))

# Ingreso promedio según sector económico
base %>%
  group_by(rama) %>%
  summarise(
    ingreso_promedio = weighted.mean(as.numeric(P21), as.numeric(PONDIIO), na.rM = TRUE))


# MODELO ECONOMÉTRICO MCO


modelo <- lm(
  ln_ing ~ mujer + educ + experiencia + exp2 +
    registrado + ln_horas + region,
  data = base,
  weights = PONDIIO
)



# Resultados del modelo
summary(modelo)

