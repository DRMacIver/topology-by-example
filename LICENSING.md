# Licensing

Copyright (c) 2026 David R. MacIver. Different parts of this repository are
under different licences. The full texts are in [`LICENSES/`](LICENSES/)
(`LICENSE` at the root is the Apache-2.0 text).

| What | Where | Licence |
|---|---|---|
| Code | `lean/`, `src/`, `tests/`, `tools/` | Apache-2.0 |
| Prose: documentation, property definitions and summaries, notes, future space studies (written in our own words) | `README.md`, `CLAUDE.md`, `lean/README.md`, prose fields in `data/` | CC BY 4.0 |
| Canonical layer, prose: the Markdown bodies (definitions, proofs, descriptions) | `content/` | CC BY 4.0 |
| Canonical layer, structured data: the YAML front matter (values, statuses, ids, cross-ids) | `content/` | Apache-2.0 or CC BY 4.0, at your option |
| Our own data: indexes, chart transcriptions, adjudications, crosswalks | `data/sources/steen-seebach*`, `data/crosswalks/` | Apache-2.0 or CC BY 4.0, at your option |
| Imported pi-Base snapshot, and anything derived from pi-Base content (pi-Base values, names and proof references quoted in the crosswalk) | `data/sources/pi-base/`, `data/crosswalks/steen-seebach--pi-base/`, `data/crosswalks/content--sources/`, pi-Base ids cited in `content/` | CC BY 4.0, attributed to pi-Base |

Where a file in `data/crosswalks/steen-seebach--pi-base/` quotes pi-Base
content, that content stays under CC BY 4.0 with the attribution below,
whatever option is chosen for the rest of the file.

## pi-Base

`data/sources/pi-base/` is a format-converted snapshot of the pi-Base data
repository (<https://github.com/pi-base/data>), by Steven Clontz, James Dabbs
and the pi-Base community, under CC BY 4.0. The full attribution (creators,
source, version, changes made, disclaimer) is in
[`data/sources/pi-base/NOTICE.md`](data/sources/pi-base/NOTICE.md). pi-Base
does not endorse this project.

## Books

The books in `references/` (Steen & Seebach, *Counterexamples in Topology*;
Engelking, *General Topology*) are not part of this repository and are not
redistributed. Facts taken from them (names, numbering, chart entries) are
recorded and cited; their text is not reproduced.

## Third-party material

- **pi-Base** data: CC BY 4.0, vendored in `data/sources/pi-base/` (see above).
- **Mathlib**: Apache-2.0, a dependency of the Lean code, not vendored.
- **pibase-lean** (<https://github.com/felixpernegger/pibase-lean>, Apache-2.0): referenced by
  file path in `data/crosswalks/steen-seebach--mathlib/properties.yaml`; no code copied.

Any code adapted from other Apache-2.0 projects will be listed here, with its
source and a statement of the changes made. (None so far.)

We attribute our sources whether or not a licence requires it.
