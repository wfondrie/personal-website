# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal website/blog built with Hugo. The theme is pulled in as a Hugo module (`github.com/wfondrie/hugo-marmot`, see `config.toml` `[module]` and `go.mod`), so there is no local `themes/` directory — layout/style changes belong in that separate repo; bump the pinned version in `go.mod`/`go.sum` to pick them up. Deployed on Netlify (`netlify.toml` pins `HUGO_VERSION` and `GO_VERSION`), which runs Hugo on the committed sources — it does not run Quarto, so generated `.md` files and figures must be committed. `docs/` (`publishDir`) is gitignored local output.

Computational posts are rendered with Quarto (the older blogdown + nbconvert workflow has been removed).

Site-wide settings (social links, Buy Me a Coffee, etc.) live under `[params]` in `config.toml`. The home page is `content/_index.md`; its `output-file: _index.md` front matter keeps Quarto from renaming it.

## Content model

Posts live in `content/post/` (permalinks: `/:year/:month/:title/`). Most are page bundles in `YYYY-MM-DD-slug/`, with images (e.g. `cover.webp`) alongside `index.md` and referenced by relative path; a few older posts are single files like `2023-02-25-my-year-in-books.md`. Three kinds of source exist:

- **Plain `index.md`**: hand-written Markdown, edited directly. Most recent posts are this kind.
- **`index.qmd`** (R/knitr chunks): Quarto source; `index.md` and `index_files/` are *generated* by `quarto render`. Edit the `.qmd`, not the `.md`. These use `src/theme_blog.R` (ggplot theme/colors) via a relative `source("../../../src/theme_blog.R")`.
- **`index.ipynb`**: Jupyter source rendered by Quarto; `index.md` and `index_files/` are generated from it.

`config.toml` `ignoreFiles` keeps Hugo from processing `.qmd`, `.ipynb`, `.Rmd`, `.py` sources, so only the generated `.md` is published. `_quarto.yml` sets the project type to `hugo` with `hugo-md` output, `code-fold: false`, `warning: false`, and `freeze: auto` (cached execution under `.quarto/_freeze/`, which is gitignored, so posts re-execute only when their source changes). `index.markdown_strict_files/` (still tracked in the waffle-fries post) is a leftover from the previous render pipeline; current output goes to `index_files/`.

## Commands

```bash
make env                      # create/update conda env in ./envs from env.yaml (Python + R, MSstats, rpy2)
conda activate ./envs

make serve                                      # quarto preview --no-browser (renders + live preview)
quarto render                                   # render all .qmd/.ipynb posts to hugo-md
quarto render content/post/<post-dir>/index.qmd # render a single post
hugo server                                     # preview Hugo only (requires Go for Hugo modules)
hugo                                            # build to docs/
```

`make all` runs `env` then `serve`.

New posts: `archetypes/default.Rmd` is the Hugo archetype (sets `draft: true`). Recent hand-written posts skip it and use front matter with `title`, `author: William E Fondrie`, `date: 'YYYY-MM-DD'` and `slug`.
