# Playtime–wellbeing associations are practically null and vary little across video game genres

[![Read: HTML · PDF · Word](https://img.shields.io/badge/Read-HTML_%C2%B7_PDF_%C2%B7_Word-6a3d9a.svg)](https://thomhak.github.io/open-play-genres/)
[![Stage 1: Registered Report](https://img.shields.io/badge/Stage_1-Registered_Report-1f78b4.svg)](https://osf.io/mvngt/)
[![Data: Open Play v1.3.1](https://img.shields.io/badge/Data-Open_Play_v1.3.1-1f78b4.svg)](https://doi.org/10.5281/zenodo.24477397)
[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)

Analysis code and manuscript source for our Stage 2 Registered Report, Study 3 of the programmatic Registered Report *Psychological Wellbeing, Sleep, and Video Gaming: Analyses of Comprehensive Digital Traces* ([Stage 1](https://osf.io/mvngt/)). Read the authors' version: [HTML](https://thomhak.github.io/open-play-genres/) · [PDF](https://thomhak.github.io/open-play-genres/manuscript.pdf) · [Word](https://thomhak.github.io/open-play-genres/manuscript.docx). Supplementary materials: [HTML](https://thomhak.github.io/open-play-genres/supplement.html) · [PDF](https://thomhak.github.io/open-play-genres/supplement.pdf).

**Authors:** [Thomas Hakman](https://thomashakman.com/) (University of Oxford), [Matti Vuorre](https://vuorre.com/) (Tilburg University), [Nick Ballou](https://nickballou.com/) (Imperial College London), [Tamás Andrei Földes](https://orcid.org/0000-0002-0623-9149) (University of Oxford), [Kristoffer Magnusson](https://rpsychologist.com/) (Karolinska Institute), [Andrew K. Przybylski](https://www.przybylski.xyz/) (University of Oxford)

## Citation

> Hakman, T., Vuorre, M., Ballou, N., Földes, T. A., Magnusson, K., & Przybylski, A. K. (2026). *Playtime–wellbeing associations are practically null and vary little across video game genres* [Stage 2 Registered Report].

The fitted models are archived on Zenodo ([10.5281/zenodo.24688113](https://doi.org/10.5281/zenodo.24688113)). The preprint and the code archive will each get a DOI on release (see `CITATION.cff`).

## Data

The data come from the Open Play dataset, release v1.3.1 ([Zenodo](https://doi.org/10.5281/zenodo.24477397)), under CC0 with a no-reidentification clause. They are not included in this repository. The analysis uses play on Nintendo, Xbox and Steam for 1,543 UK and US adults.

## Reproduce

1. Run `make data` to download Open Play v1.3.1 into `data/clean/` and `data/raw/`.
2. Run `Rscript -e "renv::restore()"` and `Rscript -e "cmdstanr::install_cmdstan(version = '2.39.0')"`.
3. Run `quarto render preprocess.qmd` for every data step, from the release to the analysis data.
4. Run `make models` to download the fitted models from [Zenodo](https://doi.org/10.5281/zenodo.24688113) (about 2 GB, checksums verified). Without them, the first render fits every model itself, which takes about 17 hours on a 12-core laptop.
5. Run `quarto render manuscript.qmd --to html` (other formats: `preprint-typst`, `docx`), one format at a time. Rendering loads every fitted model and needs about 8 GB of free memory.
6. Run `make supplement` for the supplementary materials, after the manuscript.

All output goes to `docs/`, which GitHub Pages serves. Results were produced with R 4.5.1, Quarto 1.9.38, brms 2.23.0 and CmdStan 2.39.0.

## Contents

```
manuscript.qmd                 Manuscript and all analysis code
preprocess.qmd                 Every data step, from the Open Play release to the analysis data
supplement.qmd                 Supplementary materials: full output of every model, extra checks, M4 recovery simulation
R/helpers.R                    Table formatting, and reuse of the functions defined in preprocess.qmd
R/sim_mm_recovery.R            M4 parameter-recovery simulation (fits the manuscript's own M4 code to synthetic data)
data/reference/                Baseline day of each participant and checksums of the fitted models
data/processed/                Results of the recovery simulation and values the manuscript hands to the supplement
docs/                          Rendered manuscript and supplementary materials
```

Deviations from the preregistration are listed in Appendix A of the manuscript, and the preregistered frequentist analyses are reported in full in Appendix D.

## Licence

Code under the [MIT License](LICENSE). Questions: [open an issue](https://github.com/Thomhak/open-play-genres/issues) or email thomas.hakman@oii.ox.ac.uk.
