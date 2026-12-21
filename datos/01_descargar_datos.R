library(tidyverse)
library(eurostat)

df_search <- search_eurostat(pattern = "debt" , type= "all")

get_eurostat("gov_10dd_edpt1", time_format = "num") %>%
  filter(str_length(geo) == 2 | geo %in% c("EU27_2020", "EA20")) %>%
  label_eurostat(code = "geo") %>%
  select(geo = geo_code,pais = geo,sector,unit,na_item,
         year = TIME_PERIOD,valor = values) %>%
  write_csv("./datos/eurostat_deuda.csv")

get_eurostat_geospatial(resolution = "20", nuts_level = "0", year = 2024) %>%
  select(geo,geometry) %>%
  write_rds("./datos/geometrias_europa.rds")

giscoR::gisco_get_countries(resolution = "20")%>%
  select(geometry) %>%
  write_rds("./datos/paises_fondo.rds")

get_eurostat("gov_10a_main", time_format = "num") |>
  filter(unit == "PC_GDP", sector == "S13", na_item == "D41PAY") |>
  filter(str_length(geo) == 2 | geo == "EU27_2020") |>
  mutate(pais = label_eurostat(geo, dic = "geo")) |>
  select(geo, pais, year = TIME_PERIOD, intereses_pib = values) |>
  write_csv("./datos/eurostat_intereses.csv")

get_eurostat("gov_10q_ggdebt") %>%
  filter(str_length(geo) == 2 | geo %in% c("EU27_2020", "EA20")) %>%
  label_eurostat(code = "geo") %>%
  filter(sector == "General government", unit == "Million euro") %>%
  select(geo = geo_code, pais = geo, sector, unit, na_item,
         fecha = TIME_PERIOD, valor = values) %>%
  write_csv("./datos/eurostat_deuda_composicion.csv")


get_eurostat("nama_10_gdp") %>%
  write_csv("./datos/eurostat_pib.csv")

get_eurostat("gov_10dd_edpt1")  %>%
  write_csv("./datos/eurostat_deudaent.csv")
