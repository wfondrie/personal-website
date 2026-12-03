# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal website/blog built with Hugo. The theme is pulled in as a Hugo module (`github.com/wfondrie/hugo-marmot`, see `config.toml` `[module]` and `go.mod`), so there is no local `themes/` directory — layout/style changes belong in that separate repo; bump the pinned version in `go.mod`/`go.sum` to pick them up. Deployed on Netlify (`netlify.toml` pins `HUGO_VERSION` and `GO_VERSION`), which runs Hugo on the committed sources — it does not run Quarto, so generated `.md` files and figures must be committed. `docs/` (`publishDir`) is gitignored local output.

Computational posts are rendered with Quarto, using a Python environment managed by uv (`pyproject.toml`, `uv.lock`). There is no conda environment and no R in the project environment.

Site-wide settings (social links, Buy Me a Coffee, etc.) live under `[params]` in `config.toml`. The home page is `content/_index.md`.

A few site-level files sit outside the theme because their content is specific to this site:

- `static/robots.txt`: allows all crawlers and agents, and lists the sitemap.
- `layouts/index.llms.txt`: template for `/llms.txt`, a plain-text description of the site for language models (output format defined under `[outputFormats.llms]` and `[outputs]` in `config.toml`). The post list is generated, so new posts appear automatically.
- `layouts/_default/rss.xml`: overrides Hugo's built-in RSS template to add a short "support my writing" note to the channel and each item.

Netlify builds with the Hugo version pinned in `netlify.toml` (0.110), which is much older than a typical local install, so templates must work on both.

## Content model

Posts live in `content/post/` (permalinks: `/:year/:month/:title/`). Most are page bundles in `YYYY-MM-DD-slug/`, with images (e.g. `cover.webp`) alongside `index.md` and referenced by relative path; a few older posts are single files like `2023-02-25-my-year-in-books.md`. Kinds of source:

- **Plain `index.md`**: hand-written Markdown, edited directly and read by Hugo as-is (Quarto doesn't render these). Most posts are this kind.
- **`index.qmd` / `index.ipynb`**: Quarto source; `index.md` and `index_files/` are *generated* by `quarto render`. Edit the source, not the `.md`. New computational posts should use Python from the uv environment.
- **Legacy computational posts** (xcorr and waffle-fries `.qmd` with R chunks, and the R-packages-in-Python `.ipynb` using rpy2/MSstats): their committed `index.md` and figures are final. They are excluded from rendering in `_quarto.yml` `project.render` and are not meant to be re-rendered, since R isn't in the environment. The R posts use `src/theme_blog.R` via `source("../../../src/theme_blog.R")`.

`config.toml` `ignoreFiles` keeps Hugo from processing `.qmd`, `.ipynb`, `.Rmd`, `.py` sources, so only the generated `.md` is published. `_quarto.yml` limits rendering to `.qmd`/`.ipynb` files minus the legacy posts, and sets the project type to `hugo` with `hugo-md` output, `code-fold: false`, `warning: false`, and `freeze: auto` (cached execution under `.quarto/_freeze/`, which is gitignored, so posts re-execute only when their source changes). `index.markdown_strict_files/` (still tracked in the waffle-fries post) is a leftover from the previous render pipeline; current output goes to `index_files/`.

## Commands

```bash
make env                                               # uv sync: create/update .venv from uv.lock
uv add <pkg>                                           # add a Python dependency

make serve                                             # uv run quarto preview --no-browser
uv run quarto render                                   # render the non-legacy .qmd/.ipynb posts
uv run quarto render content/post/<post-dir>/index.qmd # render a single post
hugo server                                            # preview Hugo only (requires Go for Hugo modules)
hugo                                                   # build to docs/
```

`make all` runs `env` then `serve`.

New posts: `archetypes/default.Rmd` is the Hugo archetype (sets `draft: true`). Recent hand-written posts skip it and use front matter with `title`, `author: William E Fondrie`, `date: 'YYYY-MM-DD'` and `slug`.
