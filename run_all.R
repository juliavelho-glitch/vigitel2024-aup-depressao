# ============================================================
# Consumo de alimentos ultraprocessados e depressão
# autorreferida em mulheres brasileiras - Vigitel 2024
#
# Executa toda a análise, na ordem.
# Abra o projeto (.Rproj) antes de rodar, para que os
# caminhos relativos funcionem.
# ============================================================

source("R/00_pacotes.R")
source("R/funcoes.R")
source("R/01_importacao.R")
source("R/02_preparacao.R")
source("R/03_desenho_amostral.R")
source("R/04_descritivas.R")
source("R/05_modelos_exploratorios.R")
source("R/06_testes_wald.R")
source("R/07_modelos_A_B.R")
source("R/08_perdas_amostrais.R")

# Registro do ambiente usado na análise
writeLines(
  capture.output(sessionInfo()),
  file.path("output", "sessionInfo.txt")
)
