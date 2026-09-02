# Christian Reitan's Curriculum Vitae

Academic CV rendered with [Quarto](https://quarto.org) via [Typst](https://typst.app) — no LaTeX toolchain needed. The layout is a minimalist, Tufte-inspired design set in Spectral and Gill Sans. Publications are pulled from [Google Scholar](https://scholar.google.com/citations?user=S3TOd7gAAAAJ&hl=en) at render time and then curated in code (see below).

## CV

The current PDF is [here](https://github.com/reitancorp/cv/blob/master/cv/cv.pdf).

## Building

```sh
quarto render cv/cv.qmd
```

Each render hits Google Scholar, so the publication list is as current as the profile. There is no scheduled job — the CV updates when you render it.

## Publications

The setup chunk in `cv/cv.qmd` fetches the profile with [`{scholar}`](https://github.com/jkeirstead/scholar), falling back to a direct [`{rvest}`](https://rvest.tidyverse.org) scrape if Google blocks the package, so a render never breaks on a failed fetch. Scholar's raw records need work, so the chunk also:

- splits congress abstracts out of the peer-reviewed article list, keyed on supplement markers in the venue string;
- drops erratum reprints and duplicate records;
- normalises journal-name casing while preserving acronyms (BMJ, JACC);
- overrides author lists where Scholar has mangled or truncated them, using publisher metadata;
- appends named talks that Scholar does not index as separate records.

These fixes are small, commented, and keyed to specific titles — each one can be removed once Scholar's own record is corrected.

## Structure

- `cv/cv.qmd` — the CV: content, plus the publication-fetching setup chunk.
- `cv/_cv-style.typ` — the layout. All typography and page structure live here.
- `cv/typst-show.typ` — Quarto partial that hands layout control to the document.
- `cv/fonts/` — bundled Spectral (SIL OFL), the body typeface. Headings use Gill Sans,
  which is expected to be installed on the system; swap `head` in `_cv-style.typ` if it is not.
  The Roboto and FontAwesome files are leftovers from the awesome-cv version and are unused by the current layout.
- `cv/cv.Rmd` — the original [`{vitae}`](https://docs.ropensci.org/vitae/) / awesome-cv version, kept as a LaTeX-based fallback. It was based on [Sam Abbott's CV](https://github.com/seabbs/cv); the current Typst layout is not.
- `scripts/install.R` — installs R dependencies for the legacy `cv.Rmd` via [`{pacman}`](https://github.com/trinker/pacman).

Generated files (`cv/_pubs-*.typ`, `cv/cv.typ`) are gitignored — they are rebuilt on every render.
