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

- **Three-dimensional PL approximation and triangulation** in
  [lean/Moise/](lean/Moise/). The code comes from the DifferentialGeometry
  contributors' [v1.0.0 release](https://github.com/qinz1yang/differential-geometry/tree/260d78bde1734eea2c25ed8b015c254d680f481f)
  under [Apache-2.0](lean/Moise/LICENSE). The [port notes](lean/Moise/README.md)
  and [original notice](lean/Moise/NOTICE) credit the incorporated work of
  Álvaro Begué, Ayush Khaitan, the ClassificationOfSurfaces contributors,
  Steven Sivek and Kai Lam. We selected the PL arguments, shortened and
  split modules, narrowed imports and adapted the proofs to our Lean and
  Mathlib versions.
- **Quadratic complex dynamics** in [lean/ComplexDynamics/](lean/ComplexDynamics/).
  The [port notes](lean/ComplexDynamics/README.md) record the source revisions,
  licence files, proof dependencies, adaptations and the parts developed here.
  All four code bases use Apache-2.0.
  - [Kaarel Kurik](https://github.com/KaarelKurik/mandelbrot-mlc/tree/1927e00ddc59c199d6968d699b3ab8f20c5e8296)
    supplied the local connectivity proof. The port splits large modules,
    narrows imports, updates Lean and Mathlib proofs and exposes extra tuning
    data. The extraction of estimates in
    [LocalConnectivity.lean](lean/TopologyByExample/Spaces/Mandelbrot/LocalConnectivity.lean)
    also adapts his code.
  - [Tau Ceti](https://github.com/TauCetiProject/TauCeti/tree/e0e414ce57522ba17560057ad0d7f2edab91bf0c)
    supplies analysis and plane topology. We share existing modules with the
    Hilbert–Smith proof, change import paths, reconcile APIs and add lemmas.
  - The analysis and quasiconformal files of
    [Ziang Li and Yusheng Luo](https://github.com/will1491/no-wandering-domains/tree/0a6497b0cc9ed39a6a705bf013449635894b56d0)
    and the [Carleson project](https://github.com/fpvandoorn/carleson/tree/v4.33.0)
    come via Kurik's port. We adjust analysis, measure theory, imports and
    elaboration for this repository's pin.
  The port was made by Codex (OpenAI's AI model) under the direction of David R. MacIver.

- [UltraconnectedSupports.lean](lean/TopologyByExample/Spaces/UltraconnectedSupports.lean)
  adapts the finite-point collapse argument from Evgenii Pavlov's
  [solution of TBE-OP-6956](lean/TopologyByExample/OpenProblems/Resolved/MultiCataloguePart04.lean)
  (Copyright 2026 Evgenii Pavlov, Apache-2.0) to the finite support extension
  and uses compact supports of singular chains to prove injectivity on homology.

- **pi-Base** data: CC BY 4.0, vendored in `data/sources/pi-base/` (see above).
- **Mathlib** (<https://github.com/leanprover-community/mathlib4>, commit
  `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`), Apache-2.0. The selected modules,
  counterexamples, cache client, package files and [upstream licence](lean/vendor/mathlib/LICENSE)
  are vendored in `lean/vendor/mathlib/`. The mathematical sources retain their upstream
  text and attribution. Local changes to `lakefile.lean`, `Cache/Main.lean` and
  `Cache/Hashing.lean` let the package and cache work with the selected modules.
  See [the vendoring notes](lean/vendor/README.md) for the selection and checks.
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
- **Mathlib's `Topology/ExtremallyDisconnected.lean`** (Copyright (c) 2021 Johan Commelin) and
  **`Topology/Algebra/Semigroup.lean`** (Copyright (c) 2021 David Wärn), Apache-2.0, at our
  Mathlib pin: the Zorn arguments are adapted in
  `lean/TopologyByExample/OpenProblems/Resolved/PerfectPiBase.lean` (compact fibres in place of a
  compact domain) and `lean/TopologyByExample/OpenProblems/Resolved/TowerIdeal.lean` (minimal
  closed left ideals in place of minimal closed subsemigroups).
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
- **The Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and countably
  compact torsion-free Abelian groups in ZFC*** (arXiv:2608.17317, a preprint; Copyright 2026
  Juliane Trianon Fraga and Vinicius de Oliveira Rodrigues, Apache-2.0;
  <https://github.com/vo-rodrigues/wallace-problem-zfc-paper>, directory `lean/`, commit
  `23756864de1f14e272dafb070b97fcdc7cbc75c5`; the paper itself, under `paper/` there, is CC BY 4.0
  and is not copied). Its `lean/NOTICE` file reads: "Wallace Lean 4 formalization / Copyright 2026
  Juliane Trianon Fraga and Vinicius de Oliveira Rodrigues / This product includes a Lean 4
  formalization generated with assistance from OpenAI Codex, powered by the GPT-5.6 Sol model,
  under the direction of the authors." Adapted: 28 of the 44 files of `lean/Wallace/` (those
  needed for the theorem on the free Abelian group of rank continuum and the Wallace semigroup:
  `BlockFilters`, `BlockLimit`, `BoundedIndependentMap`, `ConcreteClosure`, `ConcreteData`,
  `ConcreteFusionRun`, `ConcreteLocalSetup`, `CountableClosure`, `CountableDisjointization`,
  `FiniteCombinatorics`, `FullTopology`, `FullTopologyMain`, `FusionLimit`, `FusionSchedule`,
  `FusionStage`, `GlobalAssembly`, `InitialCharacter`, `LocalEnumeration`, `LocalFusion`, `Main`,
  `MathlibFoundations`, `NontrivialSequences`, `Result`, `SeparationInterface`,
  `TransfiniteExtension`, `TriangularPreprocess`, `TychonoffWallace`, `UniformKronecker`), as the
  files of the same names in `lean/TopologyByExample/Spaces/Wallace/`. Their headers
  keep the original copyright holders and authors and add the porter; each module docstring has a
  Provenance section naming the upstream file and listing that file's changes. Changes, in
  summary: ported from Lean 4.30.0 and Mathlib `v4.30.0` to this repository's Lean and Mathlib pin
  and to the module system; namespace `Wallace` renamed `TopologyByExample.Wallace`; proofs
  repaired for Mathlib API changes; upstream's `import Mathlib` replaced by specific imports; a few
  `private` declarations made public because public statements or exposed definitions use them;
  docstrings added where this repository's linters require them, the `@[simp]` attribute removed
  from three lemmas that `simp` now proves, and four lemmas marked `@[nolint unusedArguments]`;
  and, at the level of statements, only these changes of form: a set used as a predicate written
  `(· ∈ D)`, the subtype projection `.1` written `.val`, an unused `DecidableEq` instance argument
  dropped from two lemmas, two instance arguments made implicit in `Result`, and Mathlib's rename
  of `transfiniteIterate` to `supTransfiniteIterate` followed in one statement. The upstream files
  carry no per-file headers. The port was made by Claude (Anthropic's AI model) working under the
  direction of Lucas Wiman; the upstream authors have not reviewed it. A later generalisation
  in `Spaces/SparseTwin015.lean` removes the unused torsion-freeness argument from
  `boundedIndependent_insert_of_not_forbidden` and `bounded_deletion` in `FiniteCombinatorics`.
  Under the same Apache-2.0 licence, `OpenProblems/Resolved/TbeOp2394.lean` adapts the
  fusion and extension arguments from the local Wallace port to rational coefficients
  with prescribed integral limit points.
- **The Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number***
  (arXiv:2607.18726, a preprint; Copyright 2026 Vinicius de Oliveira Rodrigues, Apache-2.0;
  <https://github.com/vo-rodrigues/rr-equals-nonmeager-paper>, directory `lean/NonMRR/`, commit
  `a8e74a91fe0b9f3534194910172349c9926e3b3b`; the paper itself, under `paper/` there, is not
  copied). Adapted: all 27 files of `lean/NonMRR/` as
  `lean/TopologyByExample/Theorems/RearrangementNumber/*.lean`. Their headers keep the original
  copyright holder and author and add the repository owner; each module docstring carries a
  Provenance section. `OpenProblems/Resolved/CategoryEscape.lean` adapts two of these proofs
  to the dual statement. Changes: ported from Lean 4.30.0 to this repository's pinned Lean and Mathlib
  and to the module system; namespace `NonMRR` renamed `TopologyByExample.RearrangementNumber`;
  deprecated Mathlib names updated (`continuous_subtypeVal`, `Set.mem_ofPred_eq`, `Set.ofPred_exists`,
  `ite_eq_left`, `ite_eq_right`, `dite_eq_left`, `dite_eq_right`, `ite_true`, `ite_false`); minor
  proof adjustments for Lean 4.37 elaboration and module visibility; no theorem statement changed.
  The port was made by Gemini (Google's AI model) working under the direction of David R. MacIver;
  the upstream author has not reviewed it.
- **The Lean formalization of Lucas Alves de Almeida, *The Double Midset Conjecture for Metric
  Continua*** (unrefereed preprint, Zenodo doi:10.5281/zenodo.24447758, concept DOI
  10.5281/zenodo.24447757, Palomar `PALOMAR-2026-11-22-000025` v1; Copyright Lucas Alves de Almeida,
  Apache-2.0; <https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua>,
  directory `lean/`, commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`; the paper and Markdown
  documents there are CC BY 4.0 and are not copied). Per its `AI_DISCLOSURE.md`, the upstream Lean
  code was written by Claude Opus 5.5 at the author's request, and the mathematical proof and paper
  were developed with extensive assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT
  Sol 6.1. Adapted: 30 of the 31 files of `lean/DoubleMidset/` (every file reachable from
  `DoubleMidset.Main`, i.e., all except `Special`: `Arc`, `ArcCase`, `Branch`, `Centers`, `Circle`,
  `Classical/ArcMinimal`, `Classical/ArcParam`, `Classical/Bump`, `Classical/PeanoChain`,
  `Classical/PeanoLPC`, `Classical/PeanoPath`, `Count`, `Crossing`, `Defs`, `Dendrite`,
  `EdgeTools`, `Edges`, `Extrema`, `Main`, `NoBranch`, `OddBox`, `Order`, `ParamParity`, `Parity`,
  `Reduction`, `Spherical`, `Tips`, `TreeStructure`, `Triod`, `Types`), as the files of the same
  names, now consolidated in `lean/TopologyByExample/Theorems/Consolidated/DoubleMidset*.lean`
  (each section marked with its original file). Their headers keep the
  original copyright holder and author and add the porter; each module docstring has a Provenance
  section naming the upstream file and listing that file's changes. Changes, in summary: ported from
  Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's Lean and Mathlib pin; namespace
  `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated Mathlib identifiers and
  `push_neg` updated (`push Not`, `continuous_subtypeVal`, `ite_eq_left`/`ite_eq_right`,
  `dite_eq_left`/`dite_eq_right`, `ite_false`, `Set.mem_ofPred_eq`, `Set.sdiff_*`,
  `Set.ne_empty_iff_nonempty`, `ENat.natCast_toNat`, `IsLocal*.isLocal*On`,
  `Is*Filter.isExtrFilter`); numeric subtype projections replaced by `.val`/`.property`;
  goal-changing `show` replaced by `change` and `haveI`/`letI` replaced by `have`/`let`; unused
  bound variable names prefixed with `_`; explicit set/type annotations added for Lean 4.37
  elaboration in five files (`ArcParam`, `TreeStructure`, `Edges`, `Centers`, `Tips`); unused
  section variables omitted via `omit ... in` (updating internal call sites where an unused explicit
  section hypothesis was omitted on helper lemmas); unused `[DecidableEq α]` dropped from helper
  lemma `sum_mod_two` in `Edges`; two field docstrings added to `ULCData` in `Classical/PeanoPath`;
  six proofs over 200 lines marked `set_option linter.longDeclaration false in`; and long lines
  wrapped to 100 columns. No statement of the paper was changed. The upstream files carry no
  per-file headers. The port was made by Antigravity (Google's AI model) working under the direction
  of David R. MacIver, following Lucas Wiman's (`lucaswiman`) identification of the formalization;
  the upstream author has not reviewed it.
- **Joël Riou's Mathlib pull request #42435**, "homotopy groups of Kan complexes"
  (<https://github.com/leanprover-community/mathlib4/pull/42435>, open when adapted; branch
  `sset-homotopy-group` of `joelriou/mathlib4`, head commit when this entry was recorded
  `b90d843abe82c32bd6817ac83ce45cded26e4ce1`; files
  `Mathlib/AlgebraicTopology/SimplicialSet/KanComplex/PtSimplexEquiv.lean` and `HomotopyGroup.lean`;
  Copyright (c) 2026 Joël Riou, Apache-2.0): adapted into
  `lean/TopologyByExample/Wip/KanHomotopyGroup.lean`, which keeps the original copyright and author
  in its header. Changes: the homotopy group defined as the quotient of pointed simplices by the
  equivalence relation generated by `RelStruct₀`, instead of by homotopies Δ[n] ⊗ Δ[1] ⟶ X (the
  homotopy material and the dimension-zero cases of symmetry and transitivity omitted, since they
  need files not at our Mathlib pin); names moved to the namespace `TopologyByExample.KanHomotopy`;
  auxiliary group definitions made non-private; `mk_eq_mk_iff'` added. The adaptation was made by
  Claude (Anthropic's AI model) working under the direction of David R. MacIver.

- **Ackerman, Freer and Knight, *A counterexample to Vaught's conjecture for infinitary logic***
  (formalization by Cameron Freer, Apache-2.0, [upstream source](https://github.com/cameronfreer/vaught-conjecture-palomar/tree/032ccb7a25b0ff6227128aa0aeba549c5901ea9a)):
  the 910 Lean modules reachable from `Palomar.Solution`, including that module, are
  adapted in [lean/Vaught/](lean/Vaught/). The [license](lean/Vaught/LICENSE) and
  [port description](lean/Vaught/README.md) accompany the code. Changes include removing
  blueprint annotations, updating imports and API names, adjusting proof terms and
  instance parameters for the Lean and Mathlib versions used here, and revising layout.
  The topological applications are separate modules in `OpenProblems/Resolved/`.

- **A. Dabrowski, Hilbert–Smith formalization** ([HSFormal source](https://github.com/adbrw/HS_proof/tree/b75523f0036bc857f31620ee18af970151036311),
  [Apache 2.0](lean/HilbertSmith/LICENSE)). The 214 modules under
  [HSFormal](lean/HilbertSmith/HSFormal/) and the assembly in
  [ExternalHilbertSmith.lean](lean/TopologyByExample/Theorems/Consolidated/ExternalHilbertSmith.lean)
  adapt the p-adic exclusion proof. The five modules under `HSFormal/Brouwer` incorporate
  [harfe's fixed-point formalization](https://github.com/harfe/fixed-point-theorems-lean4/tree/770940ddf9878cf61952ed53d910b92bca841838)
  with its [MIT license](lean/HilbertSmith/HSFormal/Brouwer/LICENSE).
  The 56 [Tau Ceti](lean/HilbertSmith/TauCeti/) modules required by the proof come from
  [TauCetiProject/TauCeti](https://github.com/TauCetiProject/TauCeti/tree/c7af81f021f76fa11afcd61c894e5fc861ab6e78)
  under [Apache 2.0](lean/HilbertSmith/TauCeti/LICENSE), with original attribution preserved.
  Changes include API updates for category endomorphisms, matrices, homology and filters,
  elaboration and simplification changes, source notices, and restricting the final assembly
  to p-adic exclusion. See the [port notes](lean/HilbertSmith/README.md).

- **A monothetic Polish group answering Glasner’s question** (proof produced by OpenAI
  Codex, maintained by Sohail Farhangi, [upstream source](https://github.com/Sohail-Farhangi/Lean-Certificates/tree/edd249e3a16cdc65c8fc4aa1650309e15cfd32ec),
  [Apache 2.0](lean/Farhangi/LICENSE)). The 196 modules under [lean/Farhangi/](lean/Farhangi/)
  form the import closure of `Glasner.Result`, including the finite constructions in
  `Katznelson` and `NilBohr`. The port adds source notices and adapts imports, API names,
  proofs and layout to this project's Lean and Mathlib versions. The two catalogue
  applications are separate. See the [port notes](lean/Farhangi/README.md).

- **The Formal Conjectures Authors, via OpenAI** (Copyright 2026 The Formal Conjectures Authors,
  [Apache-2.0](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/LICENSE)).
  From [OpenAI's topology modules](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Topology),
  [ChartedParacompact.lean](lean/TopologyByExample/Theorems/ChartedParacompact.lean)
  adapts `Foundations/ChartedSpaceParacompact.lean` to σ-compact spaces and arbitrary subspaces.
  [FiniteKrullDimension.lean](lean/TopologyByExample/Theorems/FiniteKrullDimension.lean)
  adapts `Foundations/KrullDimension.lean` and `Dimension/ClosedSubset.lean` with updated
  imports, namespaces and Mathlib syntax, adding finite-space criteria.

- **Mira, [No tall analytic ideal is Ramsey](https://github.com/Mira-Cult/math/tree/f2954b0fe94cafe25e3cf38589cd565d60e69d44/notes/set-theory/tall-analytic-ideals/lean)**.
  Copyright (c) 2026 Mira and the respective contributors. The 14 proof modules in
  [TallIdeal](lean/TopologyByExample/Vendor/TallIdeal/) incorporate the original Lean
  source under the [MIT licence](lean/TopologyByExample/Vendor/TallIdeal/MIT.txt).
  Our changes relocate imports, rename the entry module, update the analytic-set,
  induction and closed-set proofs for the pinned Mathlib, and adjust formatting.
  The application in [SelectiveAvoidance.lean](lean/TopologyByExample/Theorems/SelectiveAvoidance.lean)
  is local.

- **Mira, [ℤ-Ramsey ultrafilters, distinct distances, and selectivity](https://github.com/Mira-Cult/math/tree/f2954b0fe94cafe25e3cf38589cd565d60e69d44/notes/set-theory/z-ramsey-ultrafilters)**.
  [DistanceRamsey.lean](lean/TopologyByExample/Theorems/DistanceRamsey.lean) independently
  formalizes Mira’s natural-number argument. No upstream code or prose is incorporated.

- **OpenAI, *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces*** (Copyright (c)
  2026 OpenAI, Apache-2.0; <https://github.com/openai/math>, commit
  `231fff3d84657fd4e36282e32c099d048bbe6b68`): the 86 Lean files reachable from
  [`OAI.Analysis.Nonexpansive.Main`](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Analysis/Nonexpansive),
  including that file, adapted for TBE-OP-0074. OpenAI is the author of the original
  mathematical proof and Lean formalization. Codex ported it under the direction of
  Evgenii Pavlov, updating module visibility, imports, helper hypotheses, and proofs for
  the catalogue's Lean and Mathlib versions. The files keep OpenAI's copyright in their
  headers (`Copyright (c) 2026 OpenAI, Evgenii Pavlov`) and each identifies the adaptation.
  The [port description](lean/OAI/README.md) records the
  upstream commit, license, changes and verification command. Only Lean code is adapted.

- **Left to Solve, `proofs/mo-124458.lean`** (<https://lefttosolve.com>; repository
  <https://github.com/lefttosolve2/open-math-agents>, the file as merged by pull request #248867,
  merge commit `3c48a9f21b9d3218d8aa15e9bcb33ebc8461d2f3`, 2026-12-11, identical apart from its
  attribution header and line endings to the file at commit
  `fdaa95dc943a050293b675e63b90bb3f0da850c2` of pull request #193514; Lean files
  Apache-2.0, Copyright 2026 Guillaume Baud and the Left to Solve contributors, each proof credited
  to the GitHub account named in its header). The formal statement of MathOverflow question 124458
  is by the GitHub user jeremyfo; the proof is by the GitHub user UlteriorAI (upstream pull request
  #193514), resubmitted by the GitHub user deetilya in pull request #248867. The proof was
  produced by Codex (OpenAI's AI model, gpt-6.2-sol): both pull requests disclose that agent and
  model. Adapted into
  `lean/TopologyByExample/Spaces/BellLadderBoundedSpace.lean` (the bounded part of Bell's ladder
  space), whose header keeps the original copyright and authors and adds the adapter. Changes:
  namespace `OMA.S_mo_124458` moved to `TopologyByExample.BellLadder`; declarations made public
  and every definition documented; the set `space` renamed `boundedSet` and several lemmas renamed
  to Mathlib style; the space exposed as the named type `BoundedSpace` with its instances; Mathlib
  deprecations and this project's linters (numeric projections, `open Classical`, line length,
  flexible `simp`) addressed; the statement's definitions `CCC` and `CountablyCompact` kept in
  `TopologyByExample.BellLadder.Upstream` and connected to the countable chain condition and to
  Mathlib's `CountablyCompactSpace`. Added (our own): the `T2Space` instance, zero-dimensionality,
  non-separability and nonemptiness. The file's Provenance section records the same.

Any code adapted from other Apache-2.0 projects will be listed here, with its
source and a statement of the changes made.

We attribute our sources whether or not a licence requires it.

## The Katowice problem for discrete spaces

Vinicius de Oliveira Rodrigues authorised use of the accompanying Lean development
under Apache-2.0. He obtained the original proof by prompting Astra 6.3.
`lean/TopologyByExample/Theorems/Katowice.lean` combines the supplied modules,
ports them to the pinned Mathlib, and adapts the discrete topology arguments.

## Submetrizable para-Lindelöf Dowker space

Zhongshu Li adapted his own [Lean development](https://github.com/CARL-JOSEPH-LEE/dowker-spaces/tree/90450c46ea960b17e85f564ebf727fd0f4b87ae4)
(Apache-2.0, originally contributed to Our Goldbach, with Codex assistance).
`OpenProblems/Resolved/DowkerConstruction.lean` combines the shared parts of
`BookProblem492` and `BookProblem502` with the layered construction from
`RealParaDowker`, omitting the separate examples and porting the proof to the
pinned Mathlib. `DowkerWatson.lean` applies this project's product criterion
and catalogue definitions. The [source notices](https://github.com/CARL-JOSEPH-LEE/dowker-spaces/blob/90450c46ea960b17e85f564ebf727fd0f4b87ae4/NOTICE)
credit The Formal Conjectures Authors for the earlier problem statements and
David R. MacIver and contributors for the Balogh developments consulted.

`OpenProblems/Resolved/TbeOp0270.lean` adapts the coding, scheduling and
reservation games from Li's `DowkerConstruction.lean` under the same Apache-2.0
licence. It adds tests for separating discrete families of closed sets and
allows the games to reserve the values of those tests.
