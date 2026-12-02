# My personal website

Built with [Hugo](https://gohugo.io/), using my [hugo-marmot](https://github.com/wfondrie/hugo-marmot) theme as a Hugo module, and deployed on Netlify.
Posts with code (`.qmd` and `.ipynb`) are rendered to Markdown with [Quarto](https://quarto.org/), using a Python environment managed by [uv](https://docs.astral.sh/uv/).

## Development

```bash
make env               # create/update the uv environment in .venv
make serve             # render with Quarto and preview the site
```

Rendered Markdown and figures must be committed, because Netlify runs only Hugo.
A few older posts were written with R. Their rendered output is committed and Quarto skips them (see `_quarto.yml`).
