# RSE Funding Map

Funding open to UK research software engineers and other digital research technical professionals — conferences,
training, placements, fellowships, events, projects — one page per opportunity, with a filter.

**Site:** <https://uniexeterrse.github.io/funding-map/>

**Adding an opportunity:** see [`src/contributing.md`](src/contributing.md). In short: one Markdown file per
opportunity in `src/opportunities/`, its front matter defined by `src/schema.yml`.

## How it works

- `src/schema.yml` defines every field, once.
- `bin/opportunities.py`, run after each build (`pixi run build` runs it), validates the front matter against the schema and writes
  `opportunities.json`, which `src/filter.js` turns into the filter on the home page.
- `src/filters/opportunity.lua` shows each opportunity's fields at the top of its page.
- `.github/workflows/deploy.yml` builds on every pull request and publishes `main` to GitHub Pages.

```sh
pixi run para-install        # once per machine: para into ~/.local/opt/para (again to update)
pixi run check               # validate the front matter
pixi run build               # build into src/output (only what changed), then opportunities.json
pixi run linkcheck-internal  # offline; blocking in CI
pixi run linkcheck           # external too; weekly in CI, gates nothing
```

The site is built by [para](https://github.com/ickc/parasite-rs) (`src/parasite.toml`; Quarto, then the Python
para.site, until December 2026). It serves nothing yet: open `src/output/` with any static server.
