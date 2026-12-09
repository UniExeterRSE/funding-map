# CLAUDE.md

Guidance for Claude Code working in this repository.

## What this is

A website, built by para.site (`src/parasite.toml`; Quarto until December 2026), mapping funding open to UK RSEs and other digital research technical professionals, published to
<https://uniexeterrse.github.io/funding-map/> by `.github/workflows/deploy.yml`. Source in `src/`, output in
`src/output/` (gitignored). The theme follows blog.kolen.dev. Read `README.md` for how the pieces fit, and
`src/contributing.md` for the conventions of an opportunity.

- `src/schema.yml` is the one definition of the fields. Never add a field to an opportunity without adding it there;
  for a new field, `pixi run add-field <name> [default]` writes it into every opportunity.
- Opportunities are objective: what the funder says, not who applied or got it. Short, linking out for detail.
- Links within the site are relative: it lives under `/funding-map/`, so a root-relative link breaks.
  `pixi run linkcheck-internal` catches one.
- Markdown only; no `.qmd` unless there is no other way.

## Commands

All via Pixi (`pixi.toml`): `check` (validate the front matter), `build`, `serve`, `preview`, `clean`, `new`,
`add-field`, `linkcheck-internal`, `linkcheck`.

**`pixi run build` rebuilds only what changed** (para.site's record of the last build is `src/.para/`), so it is
the way to see a change: the post-render script reads every opportunity, so `opportunities.json`, and with it the
filter, is always complete. The author may have the build in `src/output/` served as it is; ask before
`pixi run build -- --full`. Don't start `pixi run preview` unprompted.

`src/shared.scss` and `src/_mobile-toc.html` came from [ickc/quarto-template](https://github.com/ickc/quarto-template)
and are the site's own now. Its settings are in `src/parasite.toml`, its own styles in `src/custom.scss`; the two
`.scss` files are the source of the compiled Bootstrap themes in `src/_para/site_libs/`.
