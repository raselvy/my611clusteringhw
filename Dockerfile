FROM rocker/rstudio:latest

# Install required R packages (add more if your Rmd needs them)
RUN R -e "install.packages(c('rmarkdown','tidyverse','knitr','ggplot2','plotly','MASS','cluster','rgl'))"

# Default working directory inside container
WORKDIR /project