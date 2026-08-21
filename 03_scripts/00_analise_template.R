# =============================================================================
# Projeto de Análise de Dados — CHS0037
# Nome: Francisco Barbosa
# Data: 21/08/2026
# =============================================================================/
#
# Este script é um ponto de partida. Ajuste, quebre em vários scripts
# (ver README de 03_scripts/) e organize como fizer mais sentido para o
# seu projeto.

# 1. Pacotes -------------------------------------------------------------
# install.packages(c("tidyverse", "vegan", "here"))
library(tidyverse)  # manipulação e visualização de dados
library(vegan)      # análises multivariadas e testes de inferência
library(here)        # caminhos relativos ao projeto (evita setwd())

# 2. Introdução ------------------------------------------------------------
# Descreva aqui (em comentário ou no relatório):
# - contexto do problema biológico
# - tipo de dados (comunidade, morfometria, ambiental, etc.)
# - pergunta/hipótese

# 3. Leitura e limpeza dos dados -------------------------------------------
# dados_brutos <- read_csv(here("01_dados_brutos", "seu_arquivo.csv"))
# dados <- dados_brutos |>
#   janitor::clean_names() |>
#   drop_na()
# write_csv(dados, here("02_dados_processados", "dados_limpos.csv"))

# 4. Visualização de Dados (obrigatório: 1 gráfico) -------------------------
# grafico1 <- ggplot(dados, aes(x = ..., y = ...)) +
#   geom_point() +
#   theme_minimal()
# ggsave(here("04_graficos", "grafico1.png"), grafico1, width = 6, height = 4)

# 5. Análise Multivariada (obrigatório: Ordenação OU Agrupamento) -----------
## Exemplo — Ordenação (NMDS):
# matriz_dist <- vegdist(dados_comunidade, method = "bray")
# nmds <- metaMDS(matriz_dist)
# plot(nmds)

## Exemplo — Agrupamento (cluster hierárquico):
# hc <- hclust(matriz_dist, method = "average")
# plot(hc)

# 6. Inferência Multivariada (obrigatório: PERMANOVA, ANOSIM ou Dispersão Beta) ---
## Exemplo — PERMANOVA:
# adonis2(matriz_dist ~ grupo, data = dados_ambientais)

## Exemplo — ANOSIM:
# anosim(matriz_dist, grouping = dados_ambientais$grupo)

## Exemplo — Dispersão Beta (homogeneidade de variâncias multivariadas):
# betadisper(matriz_dist, group = dados_ambientais$grupo)

# 7. Conclusões --------------------------------------------------------------
# Resuma os principais achados (isso vai para o relatório/apresentação).
