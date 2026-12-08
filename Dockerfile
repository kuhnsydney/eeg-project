FROM rocker/r-ver:4.5.1

# pandoc is needed for rmarkdown, libuv1-dev and cmake are needed for the fs package
RUN apt-get update && apt-get install -y --no-install-recommends \
    pandoc make libuv1-dev cmake curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /project

COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

ENV RENV_CONFIG_REPOS_OVERRIDE=https://packagemanager.posit.co/cran/__linux__/noble/latest
RUN Rscript -e "renv::restore(prompt = FALSE)"

COPY Makefile Makefile
COPY report.Rmd report.Rmd
COPY code code
COPY data data

RUN mkdir -p output report

CMD ["sh", "-c", "make && cp report.html report/"]
