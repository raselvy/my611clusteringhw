PROJECT_DIR=$(shell pwd)
DESKTOP_DIR=/mnt/c/Users/rache/Desktop
RMD_FILE=my611hw2.Rmd
IMAGE_NAME=my611_hw2

# Build Docker image
build:
	docker build -t $(IMAGE_NAME) .

# Render the R Markdown file (HTML output)
render:
	docker run --rm \
		-v "$(DESKTOP_DIR)":/project \
		$(IMAGE_NAME) \
		R -e "rmarkdown::render('/project/$(RMD_FILE)', output_format='html_document')"

# Render PDF instead (must have LaTeX inside container)
render_pdf:
	docker run --rm \
		-v "$(DESKTOP_DIR)":/project \
		$(IMAGE_NAME) \
		R -e "rmarkdown::render('/project/$(RMD_FILE)', output_format='pdf_document')"

# Clean generated output files (optional)
clean:
	rm -f $(DESKTOP_DIR)/my611hw2.html $(DESKTOP_DIR)/my611hw2.pdf
