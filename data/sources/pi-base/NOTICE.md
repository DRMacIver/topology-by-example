# Notice: pi-Base data (CC BY 4.0)

The files `properties.yaml`, `spaces.yaml`, `theorems.yaml`, `traits.yaml`,
`LICENSE.md` and `CITATION.cff` in this directory contain material from the
**pi-Base** data repository.

- **Creators:** The pi-Base Community; Steven Clontz; James Dabbs (as the
  repository's `CITATION.cff` asks to be cited). Contributors are listed at
  <https://github.com/pi-base/data/graphs/contributors>.
- **Title:** pi-Base/data: a community database of topological counterexamples.
- **Copyright:** Copyright 2014-2025 Steven Clontz and James Dabbs (as stated in
  the repository's README).
- **Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0),
  <https://creativecommons.org/licenses/by/4.0/>. The full licence text, as
  distributed with the data, is in [`LICENSE.md`](LICENSE.md).
- **Source:** <https://github.com/pi-base/data> (live site:
  <https://topology.pi-base.org>). DOI: 10.5281/zenodo.15850332.
- **Version used:** the commit recorded in [`snapshot.yaml`](snapshot.yaml)
  (`commit`, `commit_date`).
- **Disclaimer:** The material is provided as-is, without warranties, as set
  out in sections 5 and 6 of the licence.

**Changes made.** The material has been **converted in format only**:
- Upstream's one Markdown file per record (YAML front matter plus Markdown
  body) has been merged into one YAML file per kind of record.
- Records are sorted by id.
- Leading and trailing whitespace of each body has been trimmed.
- YAML comments in the front matter are kept as text.
- Trait values, formula atoms and two typed fields are written as YAML
  booleans and integers.

No definition, description, proof, reference or value has been altered. The
conversion is done by `tools/import_pibase.py` in this repository.

The pi-Base project does not endorse this project. Our own analyses of this
data (the crosswalk and comparisons in `data/crosswalks/`) are separate works
and are not part of the licensed material.
