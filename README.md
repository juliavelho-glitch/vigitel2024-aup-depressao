# Consumo de alimentos ultraprocessados e depressão autorreferida em mulheres brasileiras: Vigitel 2024

Código em R da análise do artigo *[título do artigo]*.

> **Citação:** [autoras]. [Título]. [Periódico], [ano]. DOI: [inserir]

## Objetivo

Estimar a associação entre o consumo elevado de alimentos ultraprocessados (AUP) e o diagnóstico médico autorreferido de depressão em mulheres adultas das capitais brasileiras e do Distrito Federal, com dados do Vigitel 2024.

## Estrutura do repositório

```
├── run_all.R                      # roda a análise completa, na ordem
├── R/
│   ├── 00_pacotes.R               # pacotes e pasta de saída
│   ├── funcoes.R                  # funções auxiliares
│   ├── 01_importacao.R            # leitura dos microdados
│   ├── 02_preparacao.R            # criação e recodificação das variáveis
│   ├── 03_desenho_amostral.R      # desenho amostral ponderado e subamostras
│   ├── 04_descritivas.R           # % ponderados, IC95% e CV
│   ├── 05_modelos_exploratorios.R # modelo bruto e ajustes por covariável
│   ├── 06_testes_wald.R           # testes de Wald das covariáveis
│   ├── 07_modelos_A_B.R           # modelos múltiplos finais A e B
│   └── 08_perdas_amostrais.R      # fluxo da amostra e dados faltantes
├── data/                          # microdados (não versionados)
└── output/                        # tabelas geradas (não versionadas)
```

## Dados

Os microdados do Vigitel são públicos e estão disponíveis no site do Ministério da Saúde. Eles não estão incluídos neste repositório.

Para reproduzir a análise:

1. Baixe os microdados do Vigitel 2024.
2. Salve o arquivo em `data/` (ver `R/01_importacao.R`).

Variáveis utilizadas:

| Variável | Descrição |
|---|---|
| `r205` | Diagnóstico médico de depressão (desfecho) |
| `score_upp_2cat2024` | Consumo elevado de AUP (exposição) |
| `q6` | Idade (anos) |
| `q7` | Sexo |
| `q8_anos` | Escolaridade (anos de estudo) |
| `civil` | Estado civil |
| `excpeso` | Excesso de peso |
| `inativo_2023` | Inatividade física |
| `alcabu` | Consumo abusivo de álcool |
| `q60` | Tabagismo |
| `pesorake2025` | Peso de pós-estratificação |

## Como executar

1. Abra o projeto `vigitel2024-aup-depressao.Rproj` no RStudio.
2. Instale os pacotes: `install.packages(c("survey", "writexl"))`.
3. Execute `source("run_all.R")`.

As tabelas são salvas em `output/`:

| Arquivo | Conteúdo |
|---|---|
| `tabelas_descritivas.xlsx` | Caracterização da amostra |
| `resultados_modelos_exploratorios.xlsx` | Modelo bruto, ajustes individuais e modelo com todas as covariáveis |
| `tabela_testes_wald.xlsx` | Testes de Wald das covariáveis |
| `resultados_modelos_A_B_final.xlsx` | Modelos múltiplos finais A e B |
| `perdas_amostrais.xlsx` | Fluxo da amostra e dados faltantes |
| `sessionInfo.txt` | Versões do R e dos pacotes |

## Métodos estatísticos (resumo)

- As análises consideram os pesos amostrais do Vigitel (pacote `survey`).
- A subamostra de mulheres é selecionada no desenho amostral (`subset()`), para estimar as variâncias corretamente.
- A regressão logística usa `svyglm` com família quasibinomial, e os resultados são apresentados como odds ratio (OR) com IC95%.
- Modelo A: AUP + idade + estado civil + excesso de peso.
- Modelo B: Modelo A + tabagismo + inatividade física.
- Os modelos A e B usam a mesma amostra de casos completos.

## Como citar este código

[Autoras]. Código de análise: consumo de alimentos ultraprocessados e depressão autorreferida em mulheres brasileiras (Vigitel 2024). Versão 1.0.0. Zenodo, 2026. DOI: [inserir DOI do Zenodo]

## Licença

Código distribuído sob a licença MIT (ver `LICENSE`).
