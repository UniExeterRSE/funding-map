# CLAUDE.md

Guidance for Claude Code working in this repository.

## What this is

A website, built by para (`src/parasite.toml`; Quarto, then the Python para.site, until December 2026), mapping funding open to UK RSEs and other digital research technical professionals, published to
<https://uniexeterrse.github.io/funding-map/> by `.github/workflows/deploy.yml`. Source in `src/`, output in
`src/output/` (gitignored). The theme is para's own. Read `README.md` for how the pieces fit, and
`src/contributing.md` for the conventions of an opportunity.

- `src/schema.yml` is the one definition of the fields. Never add a field to an opportunity without adding it there;
  for a new field, `pixi run add-field <name> [default]` writes it into every opportunity.
- Opportunities are objective: what the funder says, not who applied or got it. Short, linking out for detail.
- Links within the site are relative: it lives under `/funding-map/`, so a root-relative link breaks.
  `pixi run linkcheck-internal` catches one.
- Markdown only; no `.qmd` unless there is no other way.

## Commands

All via Pixi (`pixi.toml`): `para-install` (once per machine), `check` (validate the front matter), `build`,
`site-check` (every built page well-formed XHTML), `new`, `add-field`, `linkcheck-internal`, `linkcheck`.

**`pixi run build` rebuilds only what changed** (para's cache is outside the site, in `~/.cache/para/`), so it is
the way to see a change: `bin/opportunities.py` runs after it and reads every opportunity, so `opportunities.json`,
and with it the filter, is always complete. The author may have the build in `src/output/` served as it is.

The site's own styles are `src/site.css`, in the para theme's colours (`var(--fg)`, `var(--muted)`, ...).
