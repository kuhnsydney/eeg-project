report.html: report.Rmd code/03_render_report.R output/table_one.rds output/figure_one.png
	Rscript code/03_render_report.R

output/eeg_clean.rds: code/00_clean_data.R data/eeg_features.csv
	Rscript code/00_clean_data.R

output/table_one.rds: code/01_make_table.R output/eeg_clean.rds
	Rscript code/01_make_table.R

output/figure_one.png: code/02_make_figure.R output/eeg_clean.rds
	Rscript code/02_make_figure.R
	
	
.PHONY: install
install:
	Rscript -e "renv::restore(prompt = FALSE)"

.PHONY: clean
clean:
	rm -f output/*.rds output/*.png report.html report/report.html


IMAGE = kuhnsydney/eeg-project

.PHONY: docker-build
docker-build:
	docker build --platform linux/amd64 -t $(IMAGE) .

.PHONY: docker-run
docker-run:
	mkdir -p report
	docker run --rm --platform linux/amd64 -v "$$(pwd)/report":/project/report $(IMAGE)

.PHONY: docker-run-windows
docker-run-windows:
	mkdir -p report
	docker run --rm --platform linux/amd64 -v "/$$(pwd)/report":/project/report $(IMAGE)
