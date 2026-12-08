# EEG Seizure Detection – Final Project

This project looks at whether EEG signals differ between seizure and non-seizure segments. The data come from a [Kaggle EEG dataset](https://www.kaggle.com/datasets/subirbiswas19/eeg-dataset) of pediatric epilepsy patients. The report has a table of how many segments are seizure vs. non-seizure, and a boxplot comparing line length between the two groups.

## Synchronizing package environment

This project uses renv to record the exact package versions used to build the report (listed in `renv.lock`). After cloning the repo, run this from the project folder:

```         
make install
```

This runs `renv::restore()`, which installs the packages listed in `renv.lock` into a project-specific library. You only need to do this once (or again if `renv.lock` changes). If you don't have renv yet, install it first with `install.packages("renv")` in R.

## Building the report

From the project folder, run:

```         
make
```

This creates `report.html`. Run `make install` first so you have the right packages (`dplyr`, `ggplot2`, `knitr`, `rmarkdown`, and `here`). `make clean` deletes everything that was generated.

## Building the report with Docker

You can also build the report with Docker, so you don't need to install R or any packages. The image is on DockerHub: https://hub.docker.com/r/kuhnsydney/eeg-project

From the project folder, run:

```
make docker-run
```

If you're on Windows using Git Bash, run this instead:

```
make docker-run-windows
```

This pulls the image from DockerHub and runs it with the `report/` folder mounted to `/project/report` in the container. When it finishes, the report will be at `report/report.html`. You don't need to build the image first.

## Building the Docker image

To build the image yourself (for example, if you change the code), run:

```
make docker-build
```

This runs `docker build --platform linux/amd64 -t kuhnsydney/eeg-project .` using the `Dockerfile` in the project folder. The image starts from `rocker/r-ver:4.5.1` and installs the package versions in `renv.lock`.

## Where the table and figure come from

- **Table 1:** `code/01_make_table.R`
- **Figure 1:** `code/02_make_figure.R`

The other scripts in `code/` clean the data (`00_clean_data.R`) and render the report (`03_render_report.R`). Outputs get saved to `output/`.

## Data

The full dataset is about 2.5 GB, which is too big for GitHub, so `data/eeg_features.csv` is a random sample of 2,000 segments. Each segment is summarized with five features: mean amplitude, SD of amplitude, mean absolute amplitude, peak-to-peak range, and line length.
