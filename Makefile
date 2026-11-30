# Download Open Play v1.3.1 from Zenodo (https://doi.org/10.5281/zenodo.24477397).
# The analytic sample is the set of participants with 'qualified' == TRUE in
# survey_intake.csv.gz, at least one valid SWEMWBS in biweekly waves 1-6, and
# recorded play in at least one of the six study waves (analytic_pids() in
# preprocess.qmd).
#
# Releases from v1.2.5 on do not ship ideal_baseline_day in survey_biweekly.csv.gz.
# The per-participant baseline used for wave assignment is rebuilt by preprocess.qmd
# (step 1) from the raw biweekly file (data/raw/survey_biweekly_raw.csv.gz, extracted
# below) with the release's own rule, and written to data/reference/baseline_days.csv.
ZENODO_URL := https://zenodo.org/api/records/24477397/files/digital-wellbeing/open-play-v1.3.1.zip/content
DATA_DIR := data/clean
RAW_DIR := data/raw
ZIP_FILE := open-play-v1.3.1.zip
EXTRACT_DIR := open-play-v1.3.1-extract

.PHONY: all data preprocess models manuscript supplement clean list

all: data

data: $(DATA_DIR)/survey_biweekly.csv.gz

$(DATA_DIR)/survey_biweekly.csv.gz:
	@mkdir -p $(DATA_DIR) $(RAW_DIR)
	@echo "Downloading Open Play v1.3.1 from Zenodo (~200MB)..."
	@curl -sL -o $(ZIP_FILE) "$(ZENODO_URL)"
	@echo "Extracting clean data files and the raw biweekly survey..."
	@unzip -q -o $(ZIP_FILE) "*/data/clean/*.csv.gz" "*/data/raw/survey_biweekly_raw.csv.gz" -d $(EXTRACT_DIR)
	@find $(EXTRACT_DIR) -path "*/data/clean/*.csv.gz" -exec cp {} $(DATA_DIR)/ \;
	@find $(EXTRACT_DIR) -path "*/data/raw/survey_biweekly_raw.csv.gz" -exec cp {} $(RAW_DIR)/ \;
	@rm -rf $(EXTRACT_DIR) $(ZIP_FILE)
	@echo "Done. Clean files in $(DATA_DIR)/, raw biweekly in $(RAW_DIR)/. Next: make preprocess (quarto render preprocess.qmd)"

# Every data step of the study, from the release to the analysis data.
preprocess: data
	quarto render preprocess.qmd

# The fitted models (about 2 GB) from their Zenodo record, so that the manuscript
# and the supplement render in minutes instead of refitting for about 17 hours.
# The checksums in data/reference/models_md5.txt are verified after the download.
# The LOO files must be newer than the models, or the manuscript recomputes them.
MODELS_RECORD ?=
models:
	@test -n "$(MODELS_RECORD)" || { echo "Set MODELS_RECORD to the Zenodo record id of the fitted models (see README)"; exit 1; }
	@mkdir -p models/daily
	@while read -r sum path; do \
	  echo "  $$path"; \
	  curl -sfL -o "$$path" "https://zenodo.org/records/$(MODELS_RECORD)/files/$$(basename $$path)?download=1" || exit 1; \
	done < data/reference/models_md5.txt
	@Rscript -e 'm <- read.table("data/reference/models_md5.txt", col.names = c("md5", "path")); ok <- unname(tools::md5sum(m$$path)) == m$$md5; if (!all(ok)) stop("checksum mismatch: ", paste(m$$path[!ok], collapse = ", ")); cat("all", nrow(m), "model files verified\n")'
	@touch models/loo_*.rds

# The manuscript with all analyses. A first render fits every model that is not
# yet saved under models/ (about 17 hours; or run `make models` first).
manuscript:
	quarto render manuscript.qmd --to docx

# The supplementary materials, after the manuscript (they read a file it writes).
supplement:
	quarto render supplement.qmd --to html
	quarto render supplement.qmd --to typst

clean:
	@rm -f $(DATA_DIR)/*.csv.gz $(RAW_DIR)/survey_biweekly_raw.csv.gz
	@echo "Data files removed."

list:
	@ls -lh $(DATA_DIR)/*.csv.gz 2>/dev/null || echo "No data files downloaded yet. Run: make data"
