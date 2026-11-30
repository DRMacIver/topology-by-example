# Licensing

Copyright (c) 2026 David R. MacIver. Different parts of this repository are
under different licences. The full texts are in [`LICENSES/`](LICENSES/)
(`LICENSE` at the root is the Apache-2.0 text).

| What | Where | Licence |
|---|---|---|
| Code | `lean/`, `src/`, `tests/`, `tools/` (except the vendored third-party code below) | Apache-2.0 |
| Prose: documentation, property definitions and summaries, working notes (written in our own words) | `README.md`, `AGENTS.md`, `CLAUDE.md`, `docs/`, `LICENSING.md`, `lean/README.md`, the Markdown files in `notes/`, prose fields in `data/` | CC BY 4.0 |
| Canonical layer, prose: the Markdown bodies (definitions, proofs, descriptions) | `content/` | CC BY 4.0 |
| Canonical layer, structured data: the YAML front matter (values, statuses, ids, cross-ids) | `content/` | Apache-2.0 or CC BY 4.0, at your option |
| Our own data: indexes, chart transcriptions, adjudications, crosswalks | `data/sources/steen-seebach-2e/`, `data/crosswalks/` | Apache-2.0 or CC BY 4.0, at your option |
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

The books and papers in `references/` (Steen & Seebach, *Counterexamples in Topology*, and the
other works catalogued in `data/sources/index.yaml`) are not part of this repository and are not
redistributed. Facts taken from them (names, numbering, chart entries) are recorded and cited;
their text is not reproduced.

## Third-party material

- **pi-Base** data: CC BY 4.0, vendored in `data/sources/pi-base/` (see above).
- **Mathlib**: Apache-2.0, a dependency of the Lean code, not vendored.
- **MathJax** (<https://www.mathjax.org>, <https://github.com/mathjax/MathJax>), Apache-2.0: version 4.1.3, vendored unmodified in
  `src/topology_by_example/site/static/vendor/mathjax/` (with its `LICENSE` and `package.json`) and copied
  into the generated site to typeset mathematics. Source: the npm package `mathjax@4.1.3`,
  <https://registry.npmjs.org/mathjax/-/mathjax-4.1.3.tgz> (npm integrity
  `sha512-BN/8Pkgn7G1pIDYJqd9md+JHsE/jydSYbyOZnSdSA0WziuVO8mRxdYiWFumkVVly/8U+hm9DpIIoWuvySverzw==`).
  Only the files the site uses are included: `tex-chtml.js`, the TeX extensions it may load
  (`input/tex/extensions/`), `a11y/assistive-mml.js`, and the speech worker with its English and
  Nemeth maps (`sre/speech-worker.js`, `sre/mathmaps/{base,en,nemeth}.json`).
- **MathJax New Computer Modern font** (`@mathjax/mathjax-newcm-font`, the default MathJax 4 font, based
  on the New Computer Modern fonts), Apache-2.0 as stated in its `package.json` (the package ships no
  licence file; `vendor/mathjax-newcm-font/LICENSE` is the Apache-2.0 text from MathJax): version 4.1.3,
  vendored unmodified in `src/topology_by_example/site/static/vendor/mathjax-newcm-font/` (its `chtml/`
  web fonts and glyph data only). Source: <https://registry.npmjs.org/@mathjax/mathjax-newcm-font/-/mathjax-newcm-font-4.1.3.tgz>
  (npm integrity
  `sha512-gzAB3dFHilHX1l5x2xUqRL+1jDQt3Fyza1DkEMVXWC4E8SvsGdlgEza47HYi2WhVcgfkvf4zgUGzuhbq3Pjlew==`).
- **pibase-lean** (<https://github.com/felixpernegger/pibase-lean>, Apache-2.0): referenced by
  file path in `data/crosswalks/steen-seebach--mathlib/properties.yaml`; no code copied.
- **Mathlib's `Counterexamples/SorgenfreyLine.lean`** (Copyright (c) 2022 Yury Kudryashov,
  Apache-2.0; <https://github.com/leanprover-community/mathlib4>, commit
  `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`, our Mathlib pin): adapted into
  `lean/TopologyByExample/Spaces/SorgenfreyLine.lean` and
  `lean/TopologyByExample/Spaces/SorgenfreyPlane.lean`, which keep the original copyright and
  author in their headers. Changes: namespace `Counterexample` renamed to `TopologyByExample`;
  the line and plane material split into two files; the line's instances given explicit names;
  `not_secondCountableTopology` and `not_metrizableSpace` reproved directly instead of via the
  non-normality of the plane; `not_separableSpace_antidiagonal` reproved via the new
  `not_countable_antidiagonal`. Added (our own): the Lindelöf instance for the line (its key
  step, `exists_countable_forall_mem_Ico`, is in `lean/TopologyByExample/Theorems/OrderTopology.lean`),
  the `T2Space` instance, `toReal_le_toReal`, `toReal_lt_toReal`, the countability of compact
  sets and the failure of σ-compactness, hereditary Lindelöfness and perfect normality of the
  line, and, for the plane, `not_countable_antidiagonal`, `not_countableExtent_prod` and
  `not_lindelofSpace_prod` (the plane is not Lindelöf). Each file's Provenance section records
  the same.
- **Mathlib's `Counterexamples/SeparableNotSecondCountable.lean`** (Copyright (c) 2025 Yury G.
  Kudryashov, Apache-2.0; <https://github.com/leanprover-community/mathlib4>, commit
  `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`, our Mathlib pin): the proofs of
  `RealProdLexBool.instSeparableSpace` and `RealProdLexBool.not_secondCountableTopology` adapted
  into `instSeparableSpace` and `not_secondCountableTopology` in
  `lean/TopologyByExample/Spaces/DoubleArrow.lean`, for the double arrow space. Changes: the space
  is a closed interval of `unitInterval ×ₗ Bool` instead of `ℝ ×ₗ Bool`; the dense set is built
  from an arbitrary countable dense subset of `[0, 1]` instead of the rationals; the case analysis
  goes through `DoubleArrow.induction` and its order lemmas; the countable set of points with an
  immediate predecessor is compared with `[0, 1]` by cardinality. The file's Provenance section
  records the same.

Any code adapted from other Apache-2.0 projects will be listed here, with its
source and a statement of the changes made.

We attribute our sources whether or not a licence requires it.
