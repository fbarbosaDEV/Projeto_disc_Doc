# =============================================================================
# Projeto de Análise de Dados — CHS0037
# Nome: Francisco Barbosa
# Data: 28/08/2026
# Informações: Remoção de NAs, realização da seleção de variaeis e primeira visualização dos dados.
# =============================================================================/

# 1. Carregando Pacotes -------------------------------------------------------------
 install.packages(c("tidyverse", "vegan", "here"))
library(tidyverse)  # manipulação e visualização de dados
library(vegan)      # análises multivariadas e testes de inferência
library(here)        # caminhos relativos ao projeto (evita setwd())
library(ggplot2)

# 2. Introdução ------------------------------------------------------------
# Os recifes de coral formam ecossistemas marinhos essenciais que enfrentam degradação em escala global devido ao estresse térmico induzido pelas mudanças climáticas. O problema biológico central é o branqueamento, caracterizado pelo colapso da simbiose entre os corais construtores de recifes e as microalgas zooxantelas sob altas temperaturas. A mortalidade subsequente altera drasticamente a estrutura e a diversidade do ecossistema bentônico. No entanto, evidências sugerem que variáveis abióticas em escala local podem mitigar esse estresse, criando microrefúgios ecológicos essenciais para a conservação.

# O estudo utiliza dados ecológicos de múltiplas variáveir provenientes de monitoramento global. O banco é estruturado em duas matrizes principais para as análises de ordenação e inferência:
# - Matriz biológica: Dados quantitativos contendo a porcentagem de cobertura bentônica (Percent_Cover) e a proporção de severidade do branqueamento na comunidade (Percent_Bleaching).
# - Matriz ambiental: Dados abióticos preditores, incluindo temperatura média (Temperature_Mean), anomalias térmicas (SSTA), características do habitat como profundidade (Depth_m) e turbidez (Turbidity), além de frequência de distúrbios (Cyclone_Frequency).  

## Pergunta/Hipótese
# Como a interação multivariada entre anomalias térmicas, profundidade e turbidez determina a severidade do branqueamento na comunidade de corais em diferentes ecorregiões?
# Locais com maior profundidade ou turbidez atuam como refúgios ecológicos, apresentando composições significativamente distintas e menores taxas de branqueamento em comparação a recifes rasos e de águas claras submetidos às mesmas anomalias de temperatura.


# 3. Leitura e limpeza dos dados -------------------------------------------
  dados_brutos <- read_csv(here("01_dados_brutos", "coral_whole.csv"))

  # Limpeza dos NAs
dados <- dados_brutos |>
   janitor::clean_names() |>
   drop_na()

# Cria um novo conjunto de dados na Pasta 2 com os dados processados (livres de NAs) chamado de dados_limpos em .csv
write_csv(dados, here("02_dados_processados", "dados_limpos.csv"))
glimpse(dados)

dados_filtrados <- read_csv(here("02_dados_processados", "dados_limpos.csv")) %>%
  select(
    # Fatores de Agrupamento
    realm_name,
    # Variáveis Biológicas (Matriz Resposta)
    percent_bleaching, 
    percent_cover,
    # Variáveis Ambientais (Matriz Preditora)
    depth_m, 
    turbidity, 
    ssta, 
    temperature_mean, 
    cyclone_frequency
  )

glimpse(dados_filtrados)
# 4. Visualização de Dados (obrigatório: 1 gráfico) -------------------------

# Grande variação dos dados. Transformação necessária.
grafico1 <- ggplot(dados_filtrados, aes(x = realm_name, y = percent_bleaching, fill = realm_name)) +
   geom_boxplot(alpha = 0.7) +
   theme_minimal()

grafico1

ggsave(here("04_graficos", "grafico1.png"), grafico1, width = 6, height = 4)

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
