## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(PortalHacienda)

## ----search, eval = FALSE-----------------------------------------------------
# Series <- Search_online("Tipo de cambio")
# 
# head(Series, 10)

## ----descarga, eval = FALSE---------------------------------------------------
# TCN <- Get("174.1_T_DE_CATES_0_0_32", start_date = "2010", timeout = 15)

## ----forecast-----------------------------------------------------------------
archivo <- system.file("extdata", "tipo-de-cambio.csv", package = "PortalHacienda")
datos <- utils::read.csv(archivo)
TCN <- xts::xts(datos$tipo_de_cambio, order.by = as.Date(datos$fecha))
TCN <- Forecast(TCN, N = 12, confidence = 80)

## ----graficar, fig.align="center", fig.height=3, fig.width=7------------------
tail(TCN, 12)
plot(TCN, main = "Tipo de Cambio Nominal ($/USD)")

