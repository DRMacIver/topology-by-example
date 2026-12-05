# Topology by Example: Separation, Connectedness, and Covering

LaTeX source for the monograph presenting the complete 30-property study
(`connectedness-separation-covering`).

## Authorship and Licence

This monograph has no human author: its exposition, organisation, and prose are
AI-generated under the direction and planning of David R. MacIver, backed by
machine-checked Lean 4 proofs in `lean/`.

- Prose (`chapters/`, `main.tex`, `preamble.tex`): CC BY 4.0, Copyright © 2026 David R. MacIver.
- Build and table-generation scripts (`generate.py`, `build.py`): Apache 2.0.

## Building Locally

Requires a standard TeX Live installation (`pdflatex`, `bibtex`, `memoir`,
`newpx`, `tikz`, `tcolorbox`, `cleveref`, `booktabs`, `longtable`) and `uv`.

```sh
# Regenerate data-backed tables, TikZ Hasse diagram, BibTeX, and Appendices A-C
uv run python monograph/generate.py

# Verify generated files are up to date (run by CI and pytest)
uv run python monograph/generate.py --check

# Compile to work/monograph-build/monograph.pdf (runs generate.py + pdflatex/bibtex)
uv run python monograph/build.py

# Compile without regenerating, writing to a chosen path
uv run python monograph/build.py --no-generate --out work/monograph.pdf
```

To build the static site with the monograph linked and published at `monograph.pdf`:

```sh
uv run python -m topology_by_example.site build --strict --out _site --monograph-pdf work/monograph-build/monograph.pdf
```
