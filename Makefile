.PHONY: help serve build clean new-post new-draft

help:
	@echo "Available commands:"
	@echo "  make serve      - Run Hugo development server with drafts"
	@echo "  make build      - Build the site for production"
	@echo "  make clean      - Remove generated files"
	@echo "  make new-post   - Create a new blog post (usage: make new-post TITLE='My Post Title')"
	@echo "  make new-draft  - Create a new draft post (usage: make new-draft TITLE='My Draft')"

serve:
	hugo server -D --bind 0.0.0.0

build:
	hugo --minify

clean:
	rm -rf public/ resources/

new-post:
	@if [ -z "$(TITLE)" ]; then \
		echo "Error: TITLE is required. Usage: make new-post TITLE='My Post Title'"; \
		exit 1; \
	fi
	hugo new posts/$(shell echo "$(TITLE)" | tr '[:upper:]' '[:lower:]' | tr ' ' '-').md

new-draft:
	@if [ -z "$(TITLE)" ]; then \
		echo "Error: TITLE is required. Usage: make new-draft TITLE='My Draft'"; \
		exit 1; \
	fi
	hugo new --kind post-bundle posts/$(shell echo "$(TITLE)" | tr '[:upper:]' '[:lower:]' | tr ' ' '-').md
	@echo "Don't forget to set draft: true in the front matter"
