# My personal website

Built with [Hugo](https://gohugo.io/), using my [hugo-marmot](https://github.com/wfondrie/hugo-marmot) theme as a Hugo module, and deployed on Netlify.
Posts with code (`.qmd` and `.ipynb`) are rendered to Markdown with [Quarto](https://quarto.org/).

## Development

```bash
make env               # create/update the conda environment in ./envs
conda activate ./envs
make serve             # render with Quarto and preview the site
```

Rendered Markdown and figures must be committed, because Netlify runs only Hugo.
