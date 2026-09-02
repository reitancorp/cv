# Christian Reitan's Curriculum Vitae

Academic CV built using R. Academic references retrieved from [Google Scholar](https://scholar.google.com/citations?user=S3TOd7gAAAAJ&hl=en) each week. I built it using [Sam Abbotts](https://github.com/seabbs/cv) CV, mostly for the looks though. It is, however, a nice and simple CV, feel free to use it as a template. 

## CV
Can be found [here](https://github.com/reitancorp/cv/blob/master/cv/cv.pdf).

## Structure

- `cv/cv.qmd`: current CV — a minimalist, Tufte-inspired layout rendered with [Quarto](https://quarto.org) via [Typst](https://typst.app) (no LaTeX). Publications are pulled fresh from Google Scholar on every render. Build with `quarto render cv/cv.qmd`.
- `cv/typst-show.typ`: Quarto partial that hands full layout control to the document.
- `cv/fonts/`: bundled fonts (FontAwesome for the contact icons); Gill Sans and Palatino are used from the system.
- `cv/cv.Rmd`: original [`{vitae}`](https://docs.ropensci.org/vitae/) / awesome-cv version, kept as a LaTeX-based fallback.
- `scripts/install.R`: installs/loads `R` dependencies for the `{rmarkdown}` version using [`{pacman}`](https://github.com/trinker/pacman) :package:.

## Tools

- [Quarto](https://quarto.org) + [Typst](https://typst.app) :package: render the current CV to PDF without a LaTeX toolchain.
- [`{scholar}`](https://github.com/jkeirstead/scholar) :package: pulls papers from Google Scholar (with a direct `{rvest}` scrape as a fallback).
- [`{tidyverse}`](https://www.tidyverse.org) :wrench: for data read-in and manipulation.
- [`{vitae}`](https://docs.ropensci.org/vitae/) + [`{tinytex}`](https://github.com/yihui/tinytex) :package: power the legacy `cv.Rmd` fallback.

