# Cartheur manufacturing compendium

A dependency-free static site for [manufacturing-innovations.com](https://manufacturing-innovations.com/), the Cartheur manufacturing compendium.

## The site

The compendium presents the practices and material record behind Cartheur’s hardware work. It is an editorial introduction rather than an operational manufacturing console.

It covers:

- A controlled, traceable, and repairable approach to hardware manufacturing.
- A visual board atlas of the VOL00 and VOL01 records, including their distinct baseline, active-successor, repair, and intake states.
- Exatron GA144 test-system and power-control diagrams retained as legacy test evidence.
- The pathway from design evidence and approved parts through human review to immutable release packages.
- The fabrication, assembly, provenance, and decision artefacts that travel with a build.
- A clearly separate companion-world vision reference, never presented as manufacturing proof.

The content reflects the controlled workflow and board records in the adjacent `manufacturing` repository. It intentionally separates product-vision families from approved manufacturing evidence.

## Project structure

- `index.html` — page structure and copy.
- `assets/styles.css`, `assets/cartheur-theme.css`, and `assets/compendium.css` — responsive Cartheur-aligned visual system.
- `assets/vol00-0001a-board.png`, `assets/ga144-test-system.png`, and `assets/ga144-power-control.png` — controlled-hardware visual references used on the page.
- `assets/volatco-*.jpg` — real product photographs from the Volatco shop source repository. The page attributes `VOL00-a.jpg` to the historical VOL00-0001a record and `VOL01.jpg` to VOL01-00a; it does not use historic product photos to stand in for the current VOL00-01a or VOL00-01c records.
- `assets/companion-vision.png` — product-world reference, explicitly labelled as separate from manufacturing evidence.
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
