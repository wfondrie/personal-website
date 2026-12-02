all: env serve

## Install Dependencies
env: pyproject.toml
	uv sync

# Serve the website
serve:
	uv run quarto preview --no-browser
