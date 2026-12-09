# RSE Funding Map

Funding open to UK research software engineers and other digital research technical professionals — conferences,
training, placements, fellowships, events, projects — one page per opportunity, with a filter.

**Site:** <https://uniexeterrse.github.io/funding-map/>

**Adding an opportunity:** see [`src/contributing.md`](src/contributing.md). In short: one Markdown file per
opportunity in `src/opportunities/`, its front matter defined by `src/schema.yml`.

## How it works

- `src/schema.yml` defines every field, once.
- `bin/opportunities.py`, run after each build, validates the front matter against the schema and writes
  `opportunities.json`, which `src/filter.js` turns into the filter on the home page.
- `src/filters/opportunity.lua` shows each opportunity's fields at the top of its page.
- `.github/workflows/deploy.yml` builds on every pull request and publishes `main` to GitHub Pages.

```sh
pixi run check               # validate the front matter
pixi run build               # build into src/output (only what changed)
pixi run preview             # rebuild on save into src/output, serving nothing
pixi run serve               # the same, served at http://localhost:5500/ with live reload
pixi run linkcheck-internal  # offline; blocking in CI
pixi run linkcheck           # external too; weekly in CI, gates nothing
pixi run clean
```

The site is built by [para.site](https://github.com/ickc/parasite) (`src/parasite.toml`; Quarto until December 2026,
to the same pages). The theme follows [blog.kolen.dev](https://blog.kolen.dev).
