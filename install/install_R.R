# Installazione dei pacchetti R di lab-tools.
# Uso: Rscript install/install_R.R
# Richiede accesso a CRAN, Bioconductor e GitHub.

options(repos = c(CRAN = "https://cloud.r-project.org"), Ncpus = max(1, parallel::detectCores() - 1))

cran <- c("tidyverse", "deSolve", "remotes", "rmarkdown", "knitr", "ggpubr",
          "PKNCA",    # analisi farmacocinetica non compartimentale
          "PKPDsim")  # simulazione PK/PD
bioc <- c("xcms",              # LC/GC-MS: peak picking, allineamento
          "Spectra",           # gestione spettri MS
          "MetaboAnnotation",  # annotazione contro librerie spettrali
          "MsBackendMgf", "MsBackendMsp")  # import librerie MGF / MSP (NIST, MassBank)

mancanti <- setdiff(cran, rownames(installed.packages()))
if (length(mancanti)) install.packages(mancanti)

# Fallback: mirror GitHub di CRAN (versioni rilasciate, non di sviluppo)
if (!requireNamespace("PKNCA", quietly = TRUE))   remotes::install_github("cran/PKNCA")
if (!requireNamespace("PKPDsim", quietly = TRUE)) remotes::install_github("cran/PKPDsim")

if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install(setdiff(bioc, rownames(installed.packages())), update = FALSE, ask = FALSE)

tutti <- c(cran, bioc)
ok <- vapply(tutti, requireNamespace, logical(1), quietly = TRUE)
print(data.frame(pacchetto = tutti, installato = ok,
                 versione = vapply(tutti, function(p) if (requireNamespace(p, quietly = TRUE))
                   as.character(packageVersion(p)) else NA_character_, character(1)),
                 row.names = NULL))
if (!all(ok)) quit(status = 1)
