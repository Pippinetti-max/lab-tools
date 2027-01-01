# lab-tools

Strumenti software per tossicologia forense: identificazione analitica (LC-MS/MS, GC-MS, HRMS),
chemioinformatica, farmacocinetica, validazione dei metodi e scrittura scientifica.

## Contenuto

| Percorso | Contenuto |
|---|---|
| `requirements.txt` | Librerie Python con versioni bloccate |
| `install/setup.sh` | Installazione completa su Linux/macOS (Python, R, Quarto) |
| `install/install_R.R` | Pacchetti R (CRAN, Bioconductor, GitHub) |
| `install/verifica.py` | Stampa le versioni installate, da allegare agli atti |
| `.claude/skills/` | 16 skill scientifiche e `find-skills` per Claude Code (vedi sotto) |

## 1. Librerie (Python e R)

```bash
bash install/setup.sh            # tutto
bash install/setup.sh --python   # solo Python
.venv/bin/python install/verifica.py
```

| Area | Python | R |
|---|---|---|
| Spettrometria di massa | matchms, pyopenms, pymzml, pyteomics | xcms, Spectra, MetaboAnnotation |
| Chemioinformatica | rdkit, pubchempy | — |
| Farmacocinetica | — | PKNCA, PKPDsim, deSolve |
| Statistica e incertezza | statsmodels, scipy, pint, uncertainties | tidyverse |
| Documenti | jupyter, pyzotero | rmarkdown + Quarto |

**Stato nell'ambiente cloud di Claude Code (2026-09-24):** tutto installato e testato tranne
xcms, Spectra e MetaboAnnotation, perché la policy di rete blocca Bioconductor e CRAN.
Sul PC o in un ambiente con rete libera, `install/install_R.R` li installa normalmente.
In R < 4.4 usare PKNCA 0.12.1 (CRAN): la versione di sviluppo su GitHub richiede R ≥ 4.4.

## 2. Programmi desktop (da installare sul PC di lavoro)

Sono applicazioni con interfaccia grafica: non si installano nel repository ma sulla postazione.

| Programma | Uso | Download | Sistema |
|---|---|---|---|
| **ProteoWizard (msconvert)** | Conversione file proprietari (Thermo, Sciex, Agilent, Waters) in mzML. **Installare per primo**: serve a tutti gli altri. | https://proteowizard.sourceforge.io/download.html | Windows (i lettori dei formati proprietari funzionano solo su Windows) |
| **MS-DIAL / MS-FINDER** | Deconvoluzione, screening, annotazione incogniti | https://systemsomicslab.github.io/compms/msdial/main.html | Windows |
| **mzmine** | Elaborazione LC/GC-MS, ricerca in libreria, batch | https://mzio.io/mzmine-news/ | Windows, macOS, Linux |
| **SIRIUS** | Formula bruta e struttura da MS/MS (CSI:FingerID) | https://v6.docs.sirius-ms.io/download/ | Windows, macOS, Linux |
| **Zotero** | Bibliografia | https://www.zotero.org/download/ | Windows, macOS, Linux |
| **Quarto** | Relazioni e articoli riproducibili | https://quarto.org/docs/get-started/ | Windows, macOS, Linux |

**Librerie spettrali open:** MassBank (https://github.com/MassBank/MassBank-data/releases), da citare
con il DOI Zenodo della release usata.

### Licenze: verificare prima dell'uso nelle consulenze

- **mzmine 4** e **SIRIUS 6** richiedono la registrazione di un account. Sono gratuiti per uso
  accademico e non commerciale. L'attività di consulente tecnico retribuito può rientrare
  nell'uso commerciale: verificare i termini (mzio GmbH per mzmine, Bright Giant GmbH per SIRIUS)
  oppure usarli sotto l'affiliazione universitaria, se consentito.
- **MS-DIAL**, **ProteoWizard**, **Zotero**, **Quarto** e tutte le librerie Python/R elencate sono
  open source e non hanno questo vincolo.

## 3. Skill per Claude Code

In `.claude/skills/` ci sono 16 skill tratte da
[K-Dense-AI/scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills)
(licenza MIT, `LICENSE-K-Dense.md`, commit `49c6e97`). Claude Code le carica automaticamente
quando si lavora in questo repository.

| Skill | Uso |
|---|---|
| analytical-method-validation | Piani e rapporti di validazione dei metodi analitici |
| uncertainty-and-units | Incertezza di misura e unità |
| iso-standards-readiness | Evidenze per ISO/IEC 17025 |
| experimental-design, statistical-analysis | Disegno sperimentale e statistica |
| matchms, pyopenms, rdkit | Spettri MS/MS, OpenMS, chemioinformatica |
| pkpd-modeling | Modelli farmacocinetici |
| scientific-writing, peer-review, scientific-critical-thinking | Articoli, revisioni, valutazione delle evidenze |
| scientific-visualization | Figure per pubblicazione |
| citation-management, paper-lookup, pyzotero | Bibliografia e ricerca articoli |

Si aggiunge `find-skills`, per cercare e installare altre skill, tratta da
[vercel-labs/skills](https://github.com/vercel-labs/skills) (licenza MIT,
`find-skills/LICENSE`, commit `d39719a`), con una nota locale per l'uso nel cloud.

Esclusa deliberatamente: `literature-review` (installa software con `curl | bash` e invia testi
a servizi di IA esterni, incompatibile con la riservatezza degli atti).

## Nota sull'uso peritale

Il software open source non è validato di per sé. Per l'uso nelle consulenze va verificata
l'idoneità allo scopo (ISO/IEC 17025; ANSI/ASB Standard 036): registrare la versione
(`install/verifica.py`), conservare i parametri di elaborazione e confrontare i risultati con
il software dello strumento su campioni a composizione nota.
