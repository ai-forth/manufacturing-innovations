# Cartheur manufacturing ambitions

A dependency-free static site for [manufacturing-innovations.com](https://manufacturing-innovations.com/), the Cartheur manufacturing compendium.

## The site

The compendium presents the practices and material record behind Cartheur’s hardware work. It is an editorial introduction rather than an operational manufacturing console.

It covers:

- A controlled, traceable, and repairable approach to hardware manufacturing.
- The VOL00 and VOL01 board families, test boards, and early artificial-animal model identifiers.
- The pathway from design evidence and approved parts through human review to immutable release packages.
- The fabrication, assembly, provenance, and decision artefacts that travel with a build.

The content reflects the controlled workflow and board records in the adjacent `manufacturing` repository. It intentionally separates product-vision families from approved manufacturing evidence.

## Project structure

- `index.html` — page structure and copy.
- `assets/styles.css` — responsive visual system.
- `assets/site.js` — small progressive enhancement for the footer year.
- `favicon.svg` — circuit-board-inspired site icon.
- `robots.txt` and `sitemap.xml` — public-search crawler policy and canonical page discovery.
- `llms.txt` — the standards-aligned AI-readable description of the site’s scope, current state, and interpretation limits.
- `ai.txt` — a concise plain-text AI crawler summary that points to `llms.txt` as the canonical description.
- `deploy/` — host deployment configuration.

## Public crawler metadata

The site is publicly crawlable. Its crawler-facing files describe the current public state: an editorial manufacturing compendium, not a live manufacturing console or an assertion that every named board is approved for manufacture.

- [robots.txt](robots.txt) permits public and named AI crawlers and links the sitemap.
- [llms.txt](llms.txt) is the canonical machine-readable account of scope, status, and contact details.
- [ai.txt](ai.txt) provides a short AI-facing summary.

## Local preview

Open `index.html` directly in a browser, or serve this directory with any static HTTP server.
