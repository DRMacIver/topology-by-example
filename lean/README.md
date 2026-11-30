# TopologyByExample (Lean)

Lean 4 formalisation of the project's space studies and theorems, built on Mathlib.

This project is primarily AI-authored: it is written by Claude, Anthropic's AI model,
working under the direction of David R. MacIver, who reviews it and is responsible for it.

## Setup

Needs [`elan`](https://github.com/leanprover/elan). The `lean-toolchain` file selects the
toolchain, so no global default is needed. From this directory:

```sh
lake exe cache get   # download prebuilt Mathlib oleans (~7.5 GB in .lake/)
lake build
```

**Never build Mathlib from source.** If `lake build` starts compiling `Mathlib.*` files, stop
it and run `lake exe cache get` (again). The first `lake update` or `cache get` downloads about
9,000 files and takes a couple of minutes on a good connection.

## Pinned Mathlib

`lakefile.toml` pins Mathlib to commit `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`
(master, 2026-11-29). The toolchain is `leanprover/lean4:v4.37.0-rc1`, the one in Mathlib's
`lean-toolchain` at that commit.

To bump:

1. Change `rev` in `lakefile.toml` to the new Mathlib commit or release tag.
2. Copy Mathlib's `lean-toolchain` at that revision into ours. They must match exactly.
3. Run `lake update mathlib`. This rewrites `lake-manifest.json` and fetches the cache.
4. Update `data/crosswalks/steen-seebach--mathlib/snapshot.yaml` to match, run
   `uv run tools/gen_mathlib_crosswalk_check.py`, then `lake build`. The generated
   `TopologyByExample/Crosswalk/MathlibCheck.lean` fails first if Mathlib renamed or moved
   something we rely on. Fix the crosswalk YAML, never the generated file.

Commit `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` and the crosswalk together.

## Standard

The code should be fit for inclusion in Mathlib, even if it is never upstreamed:

- Mathlib's definition is canonical wherever one exists. New definitions follow Mathlib's style
  and its naming, documentation and file-header conventions.
- Every file has the copyright header, a `module` line with `public import`s, and a module
  docstring (see `TopologyByExample/Sanity.lean`). The library root `TopologyByExample.lean`
  is an import list only and, like `Mathlib.lean`, has no header.
- Authorship follows Mathlib's practice: the header's `Authors:` line names the responsible
  human (David R. MacIver) only, and the module docstring states that the file was written by
  Claude (Anthropic's AI model) under his direction. See "AI authorship" in `../CLAUDE.md`.
- `lakefile.toml` sets Mathlib's recommended options (`autoImplicit false` etc.) and turns on
  Mathlib's standard linter set (`weak.linter.mathlibStandardSet`). Treat its warnings as errors.
  These syntax linters (line length, file headers, style) run under `lake build`, on every
  module of the library, but not under `lake env lean File.lean`, which ignores the lakefile's
  options. The environment linters (`docBlame` for missing docstrings, `simpNF`, ...) are not run
  by `lake build`; run them with `lake lint` (Batteries' `runLinter`, set as the lint driver).
  Before calling the library warning-free, rebuild it from scratch (`rm -rf .lake/build`, which
  leaves Mathlib's cache in `.lake/packages/` alone) and run `lake lint`.

## The main result

The slice S1 (first countable, second countable, separable, Lindelöf, metrizable, Hausdorff) is
settled in Lean with no hypotheses, in `TopologyByExample/Slices/S1/Complete.lean`:

```lean
-- correctness of the decision algorithm on every row
theorem TopologyByExample.Slices.S1.solve_correct_library (r : Row 6) :
    (data.solve r).Correct data prop library.space r
-- completeness, in every universe
theorem TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent (r : Row 6) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 20 of the 64 rows are realised by a space
theorem TopologyByExample.Slices.S1.ncard_setOf_realisable :
    {r : Row 6 | ∃ X : TopCat.{u}, Realises X r}.ncard = 20
```

All three depend only on the axioms `propext`, `Classical.choice` and `Quot.sound`
(`#print axioms`; the generated `SliceCheck.lean` checks this for the first two).

The second study (compact, σ-compact, Lindelöf, countably compact, sequentially compact, weakly
locally compact, Hausdorff; `content/slices/compactness.md`, Lean name `S2`) is settled in the
same way in `TopologyByExample/Slices/S2/Complete.lean`:

```lean
-- correctness of the decision algorithm on every row
theorem TopologyByExample.Slices.S2.solve_correct_library (r : Row 7) :
    (data.solve r).Correct data prop library.space r
-- completeness, in every universe
theorem TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent (r : Row 7) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 22 of the 128 rows are realised by a space
theorem TopologyByExample.Slices.S2.ncard_setOf_realisable :
    {r : Row 7 | ∃ X : TopCat.{u}, Realises X r}.ncard = 22
```

Again all three depend only on `propext`, `Classical.choice` and `Quot.sound`.

The merged study of all eleven properties (`content/slices/countability-and-compactness.md`, Lean
name `S3`) has two *open* rows, Nyikos's question (a first countable, separable, countably compact
Hausdorff space that is not compact). It is settled outside them in ZFC, and on every row under
`𝔱 = ℵ₁`, in `TopologyByExample/Slices/S3/Complete.lean` and `Slices/S3/Conditional.lean`:

```lean
-- correctness on every row: a violated clause, a realising sum of base spaces, or `open`
theorem TopologyByExample.Slices.S3.solve_correct_library (r : Row 11) :
    (data.solveExcept openRows r).Correct data openRows prop library.space r
-- completeness outside the two open rows, in every universe
theorem TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent {r : Row 11}
    (hr : r ∉ openRows) : (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- between 86 and 88 of the 2048 rows are realised
theorem TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 86 88
-- under 𝔱 = ℵ₁ (and so under CH, `..._of_ch`), complete on every row, and exactly 88
theorem TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
    (h : 𝔱 = Cardinal.aleph 1) (r : Row 11) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
theorem TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber
    (h : 𝔱 = Cardinal.aleph 1) : {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard = 88
```

All of them depend only on `propext`, `Classical.choice` and `Quot.sound`; the set-theoretic
hypotheses are explicit arguments.

The study of the separation axioms (T₀, T₁, T₂, T₂½, regular, completely regular, normal,
completely normal, perfectly normal, all unbundled as in Mathlib; Lean name `S4`; content record
`content/slices/separation.md`, published) is settled in ZFC in `TopologyByExample/Slices/S4/Complete.lean`, from ten
clauses and ten base spaces:

```lean
theorem TopologyByExample.Slices.S4.solve_correct_library (r : Row 9) :
    (data.solve r).Correct data prop library.space r
theorem TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent (r : Row 9) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r
-- exactly 19 of the 512 rows are realised by a space
theorem TopologyByExample.Slices.S4.ncard_setOf_realisable :
    {r : Row 9 | ∃ X : TopCat.{u}, Realises X r}.ncard = 19
```

On the way it proves, among others, that `ω₁^ℕ` is normal but not completely normal
(`OmegaOnePower.instNormalSpace`, `OmegaOnePower.not_completelyNormalSpace`), that the
Franklin–Rajagopalan space is normal and not perfectly normal, and not completely normal when
`𝔠 < 2 ^ 𝔱` (`FranklinRajagopalan.instNormalSpace`, `not_perfectlyNormalSpace`,
`not_completelyNormalSpace_of_continuum_lt`), and that Mysior's space is regular but not completely
regular (`Mysior.instRegularSpace`, `Mysior.not_completelyRegularSpace`). Again everything depends
only on `propext`, `Classical.choice` and `Quot.sound`.

## Files

- `TopologyByExample/Sanity.lean`: trivial instance-search facts that check the toolchain.
- `TopologyByExample/Crosswalk/AssertDecl.lean`: the `assert_decl` command, which checks a
  declaration's kind and defining module.
- `TopologyByExample/Crosswalk/MathlibCheck.lean`: GENERATED by
  `../tools/gen_mathlib_crosswalk_check.py` from `../data/crosswalks/steen-seebach--mathlib/`.
  It checks every Mathlib declaration, property expression, implication and example-space
  fact the crosswalk records. Do not edit it by hand.
- `TopologyByExample/Generated/ContentCheck.lean`: GENERATED by `../tools/gen_content_check.py`
  from `../content/`. It states every theorem and property value whose status there is `lean`
  and proves it. Do not edit it by hand.
- `TopologyByExample/Generated/SliceCheck.lean`: GENERATED by `../tools/gen_content_check.py`
  from `../content/slices/`. For each slice with a module `Slices/<Id>.lean`, it checks the
  module's properties, clauses (single implications and chains, in the algorithm's priority
  order), base rows and top space against the content, and that `SliceData.solve` returns
  exactly the Python `decide` result on every row. For a study with open rows it checks the
  module's `openRows` against the content's and compares `SliceData.solveExcept` with Python on
  every row through a compact table of outcome codes (by `decide +kernel`). If the slice's `lean` field names correctness and completeness theorems, it imports
  their module and checks their statements and axioms; likewise the `count` theorem (the number
  of realised rows), and each entry of the slice's `conditional` list (completeness and the count
  with the recorded axioms' statements as hypotheses). It imports every module under
  `Slices/<Id>/`, and also checks that the Lean declarations each open problem's page names
  (`lean` in `content/problems/`) exist and use only the standard axioms. Do not edit it by hand.
- `TopologyByExample/Slices/Basic.lean`, `Slices/Horn.lean`: the slice framework, independent of
  any particular slice. A slice is a family of properties `P : Fin n → SpaceProperty` and
  combinatorial data `SliceData n m` (Horn clauses in priority order, `m` base rows, a top base
  space). Rows are `Fin n → Bool` with pointwise `⊓`; witnesses are terms of `Expr (Fin m)`
  (base spaces and binary disjoint sums, extensible by further operators) interpreted in
  `TopCat`. `SliceData.solve` is the algorithm: the first violated clause, or the left-nested sum
  of the non-top base spaces above the row (the top space for the all-true row). Given that the
  clauses are theorems (`SliceData.Valid`), the properties are sum-conjunctive, a `Library` of
  base spaces realising the base rows, and the decidable fact `SliceData.Covers` (every
  consistent row is the meet of the base rows above it, by `decide`), it proves
  `not_realises_of_solve_eq_refuted`, `realises_of_solve_eq_witness`, `solve_correct` and
  `exists_realises_iff_consistent`. `realises_of_determines` completes a space's row from a few
  of its values.
- `TopologyByExample/Slices/S1.lean`: the slice S1. `S1.valid`, `S1.sumConjunctive`,
  `S1.covers` (by `decide`); `S1.not_realises_of_solve_eq_refuted` (unconditional, every
  universe); `S1.solve_correct` and `S1.exists_realises_iff_consistent` for any
  `S1.BaseSpaces`, whose one-point, Sierpiński and discrete-ℝ fields are filled in and whose
  other five fields come from the space files (via `S1.realises_kTopology` etc.).
- `TopologyByExample/Slices/S1/Complete.lean`: the base library `S1.baseSpaces` (noncomputable)
  built from the space files, and the unconditional results above: `S1.solve_correct_library`,
  `S1.exists_topCat_realises_iff_consistent`, `S1.ncard_setOf_realisable`, and a worked refuted
  row and witnessed row. `content/slices/s1.md` names all three in its `lean` field.
- `TopologyByExample/Slices/S2.lean`: the second study (compactness). `S2.valid`,
  `S2.sumConjunctive`, `S2.covers`; `S2.solve_correct` and `S2.exists_realises_iff_consistent`
  for any `S2.BaseSpaces`, whose one-point, Sierpiński, rationals, discrete-ℕ and Stone–Čech
  fields are filled in, and whose Sorgenfrey line, `ω₁` and `ω₁^ℕ` fields come from the space
  files (via `S2.realises_sorgenfreyLine`, `S2.realises_omegaOne`, `S2.realises_omegaOnePower`).
- `TopologyByExample/Slices/S2/Complete.lean`: the base library `S2.baseSpaces` and the
  unconditional results above: `S2.solve_correct_library`,
  `S2.exists_topCat_realises_iff_consistent`, `S2.ncard_setOf_realisable`, and a worked refuted
  row and witnessed row. `content/slices/compactness.md` names all three in its `lean` field.
- `TopologyByExample/Slices/Open.lean`: the framework for a study with *open* rows (rows an open
  problem asks about, set aside): `SliceData.solveExcept` (the algorithm, answering `open` on the
  set-aside rows), `OpenOutcome.Correct`, the decidable `SliceData.CoversExcept`,
  `solveExcept_correct`, completeness outside the open rows
  (`exists_realises_iff_consistent_of_not_mem`) and given spaces for them
  (`exists_realises_iff_consistent_of_open`), bounds on the number of realised rows, and the
  compact outcome codes (`OutcomeCode`, `OpenOutcome.code`) that the generated check compares with
  Python.
- `TopologyByExample/Slices/S3.lean`: the merged study of the eleven properties (Lean name `S3`),
  for any base library `S3.BaseSpaces` (18 base spaces): `S3.data` (17 clauses, two of them chains
  through secondary properties), `S3.valid`, `S3.sumConjunctive`, the two open rows `S3.openRows`
  (Nyikos's question, `S3.mem_openRows_iff`, `S3.exists_realises_open_iff_nyikos`),
  `S3.coversExcept`, `S3.solve_correct`, `S3.exists_realises_iff_consistent` (outside the open
  rows) and `S3.ncard_setOf_realisable_mem` (between 86 and 88 rows).
- `TopologyByExample/Slices/S3/Complete.lean`: the base library `S3.baseSpaces` (18 spaces from
  the space and operator files; the row lemmas `S3.realises_*` say which few values of each
  determine its row) and the unconditional results: `S3.solve_correct_library`,
  `S3.exists_topCat_realises_iff_consistent` (every row outside the two open ones, every
  universe), `S3.ncard_setOf_realisable_mem_library` (between 86 and 88 rows), and
  `S3.realises_pi_nat_rowA` / `S3.exists_realises_rowA_of_rowB` (the countable power of a space
  with the open row `rowB` has the open row `rowA`), with a worked refuted row and witnessed row.
  `content/slices/countability-and-compactness.md` names the first three in its `lean` field.
- `TopologyByExample/Slices/S3/Conditional.lean`: the merged study under `𝔱 = ℵ₁`
  (`towerNumber = Cardinal.aleph 1`) and under the continuum hypothesis
  (`Cardinal.continuum.{0} = Cardinal.aleph 1`), each an explicit hypothesis: the
  Franklin–Rajagopalan space and its countable power realise the two open rows
  (`S3.exists_realises_open_of_towerNumber`, `S3.exists_realises_open_of_ch`), the study is
  complete on every row (`S3.exists_topCat_realises_iff_consistent_of_towerNumber`, `..._of_ch`)
  and exactly 88 rows are realised (`S3.ncard_setOf_realisable_of_towerNumber`, `..._of_ch`).
  The study record's `conditional` field names the completeness and count theorems; the
  Nyikos problem record's `lean` list names the realisation lemmas.
- `TopologyByExample/Slices/S4.lean`: the study of the separation axioms (Lean name `S4`), for any
  base library `S4.BaseSpaces` (ten base spaces): `S4.data` (ten clauses), `S4.valid`,
  `S4.sumConjunctive`, `S4.covers`, `S4.card_consistent` (19 consistent rows of 512),
  `S4.solve_correct`, `S4.exists_realises_iff_consistent` and the row lemmas `S4.realises_*`.
- `TopologyByExample/Slices/S4/Complete.lean`: the base library `S4.baseSpaces` and the
  unconditional results `S4.solve_correct_library`, `S4.exists_topCat_realises_iff_consistent` and
  `S4.ncard_setOf_realisable` (19), with a worked refuted row and two witnessed rows.
- `TopologyByExample/Operators/CountablePower.lean`: countable powers `ℕ → X`: a weakly locally
  compact (or σ-compact) product of nonempty spaces has only finitely many non-compact factors,
  so `ℕ → X` is weakly locally compact (or σ-compact) iff `X` is compact; `ℕ → X` is first
  countable, second countable, metrizable or Hausdorff iff `X` is, separable or sequentially
  compact iff `X` is (for nonempty `X`), and `X` is Lindelöf or countably compact if `ℕ → X` is.
  Separation: `ℕ → X` is T₀, R₀, T₁, T₂½, regular or completely regular iff `X` is; normality,
  complete and perfect normality pass from `ℕ → X` to `X`.
- `TopologyByExample/Operators/Product.lean`: separation axioms of binary products: T₀, R₀, T₁,
  T₂, T₂½, regularity, complete regularity and metrizability of `X × Y` (nonempty factors) iff of
  both factors
  (with the T₂½ instances for `X × Y` and `∀ i, Z i`, which Mathlib lacks); normality, complete
  and perfect normality pass from the product to the factors.
- `TopologyByExample/Operators/OpenExtension.lean`: the open extension `OpenExtension X` (`X` with
  one new point, contained in every nonempty open set): it is first or second countable,
  Lindelöf, compact, σ-compact, countably, sequentially or weakly locally compact exactly when `X`
  is, always separable, and not Hausdorff when `X` is nonempty. Separation: T₀ iff `X` is; not R₀
  (so not T₁, regular or perfectly normal) when `X` is nonempty; normal iff `X` has no two disjoint
  nonempty closed sets, so not normal when `X` is a T₁ space with two points.
- `TopologyByExample/Operators/OnePoint.lean`: the one-point compactification `OnePoint X` is
  Hausdorff iff `X` is Hausdorff and weakly locally compact, separable iff `X` is, and first or
  second countable only if `X` is. Separation: T₀ and T₁ iff `X` is; T₂½ iff `X` is Hausdorff
  and weakly locally compact (and, for T₁ `X`, the same for regularity, complete regularity and
  normality); not completely normal when `X` is not normal.
- `TopologyByExample/Operators/Sum.lean`: first countability and metrizability of `X ⊕ Y`, and
  "`X ⊕ Y` has P iff `X` and `Y` do" for the six S1 properties and for T₀, R₀, T₁, T₂½,
  regularity, complete regularity, normality, complete and perfect normality.
- `TopologyByExample/Spaces/Sierpinski.lean`: the Sierpiński space `Prop` is not Hausdorff, and
  not T₁.
- `TopologyByExample/Spaces/IndiscretePair.lean`: the two-point indiscrete space
  `WithTopology Bool ⊤`: not T₀, perfectly normal, connected.
- `TopologyByExample/Spaces/CofiniteNat.lean`: the cofinite topology on `ℕ`
  (`CofiniteTopology ℕ`): countable, second countable, compact, T₁, not Hausdorff.
- `TopologyByExample/Spaces/NonUrysohn.lean`: a countable Hausdorff space
  `TopologyByExample.NonUrysohn` that is not Urysohn (T₂½) and not countably compact.
- `TopologyByExample/Spaces/Mysior.lean`: Mysior's space `TopologyByExample.Mysior`: regular, not
  completely regular (every continuous real function is constant on co-countably many points of
  the base line and the point at infinity), totally separated; not first countable, separable,
  Lindelöf, countably compact or weakly locally compact.
- `TopologyByExample/Spaces/DiscreteReals.lean`: `WithDiscreteTopology ℝ` is not Lindelöf.
- `TopologyByExample/Spaces/KTopology.lean`: the K-topology `TopologyByExample.KTopology` (ℝₖ):
  second countable, σ-compact, Hausdorff, Urysohn (T₂½), not regular, not metrizable, not normal.
- `TopologyByExample/Spaces/SorgenfreyLine.lean`: the Sorgenfrey line
  `TopologyByExample.SorgenfreyLine` (ℝₗ): first countable, separable, Lindelöf, completely
  normal, Hausdorff, not second countable, not metrizable, not σ-compact (its compact subsets are
  countable, `SorgenfreyLine.countable_of_isCompact`); hereditarily Lindelöf and perfectly
  normal. Adapted from Mathlib's
  `Counterexamples/SorgenfreyLine.lean` (see `../LICENSING.md`).
- `TopologyByExample/Spaces/SorgenfreyPlane.lean`: the Sorgenfrey plane, the product type
  `SorgenfreyLine × SorgenfreyLine`: its antidiagonals are closed, discrete and of cardinality
  continuum, so it is neither Lindelöf (`SorgenfreyLine.not_lindelofSpace_prod`) nor normal. Also
  adapted from Mathlib's Counterexamples.
- `TopologyByExample/Spaces/LexicographicSquare.lean`: the lexicographically ordered unit square
  `TopologyByExample.LexicographicSquare` (`unitInterval ×ₗ unitInterval` with the order
  topology): first countable, compact (so Lindelöf), connected, Hausdorff, not separable, not
  second countable, not metrizable, not perfectly normal; the general facts come from
  `Theorems/ProdLex.lean`.
- `TopologyByExample/Spaces/ArensFort.lean`: the Arens–Fort space `TopologyByExample.ArensFort`:
  countable (so separable and Lindelöf), Hausdorff, regular, normal, not weakly locally compact
  (so not compact), not sequential, not first countable; perfectly normal.
- `TopologyByExample/Spaces/Rationals.lean`: the rationals `ℚ` are not weakly locally compact.
- `TopologyByExample/Spaces/StoneCechNaturals.lean`: the Stone–Čech compactification of `ℕ`,
  `Ultrafilter ℕ`: separable, not sequentially compact (the principal ultrafilters have no
  convergent subsequence); a discrete subspace of cardinality `𝔠`, so not completely normal.
- `TopologyByExample/Spaces/OmegaOne.lean`: the first uncountable ordinal
  `TopologyByExample.OmegaOne`, the type `(ω₁ : Ordinal.{0}).ToType` with its order topology:
  linearly orderable, first countable, ω-bounded (so countably and sequentially compact), weakly
  locally compact, Hausdorff, not compact, not Lindelöf, not separable, not perfectly normal.
- `TopologyByExample/Spaces/DoubleArrow.lean`: Alexandroff's double arrow space
  `TopologyByExample.DoubleArrow` (a closed interval of `unitInterval ×ₗ Bool` with the order
  topology): a complete linear order, so compact and Hausdorff; first countable, separable,
  hereditarily Lindelöf and totally separated, perfectly normal; not second countable, not
  metrizable.
- `TopologyByExample/Spaces/RationalSequence.lean`: the rational sequence topology
  `TopologyByExample.RationalSequence` on `ℝ`: Hausdorff, first countable, separable, locally
  compact, with an uncountable closed discrete set of irrationals (so neither Lindelöf, compact,
  countably compact nor normal); compact subsets lie in finitely many basic neighbourhoods.
- `TopologyByExample/Spaces/RationalSequenceCompactification.lean`: its one-point
  compactification `OnePoint RationalSequence`: sequentially compact, not first countable.
- `TopologyByExample/Spaces/OmegaOnePower.lean`: its countable power `ℕ → OmegaOne`: ω-bounded,
  countably and sequentially compact, first countable, Hausdorff, not compact, not weakly
  locally compact, not Lindelöf, not separable; normal but not completely normal.
- `TopologyByExample/Spaces/BaireSpace.lean`: the Baire space `ℕ → ℕ`: second countable and
  metrizable (instances), not σ-compact, not weakly locally compact.
- `TopologyByExample/Spaces/FranklinRajagopalan.lean`: the Franklin–Rajagopalan space
  `TopologyByExample.FranklinRajagopalan` (`ℕ ⊕ towerLength.ToType`, from a tower of length 𝔱):
  Hausdorff, separable, locally compact, totally separated, sequentially (so countably) compact,
  not compact; first countable if `𝔱 = ℵ₁` and not first countable otherwise
  (`firstCountableTopology_of_towerNumber_eq`, `not_firstCountableTopology_of_towerNumber_ne`);
  normal, not perfectly normal, not completely normal when `𝔠 < 2 ^ 𝔱` (whether it is completely
  normal in ZFC is open here).
- `TopologyByExample/Spaces/FranklinRajagopalanPower.lean`: its countable power
  `ℕ → FranklinRajagopalan`: Hausdorff, separable, sequentially compact (instances), not compact,
  not weakly locally compact; first countable exactly when `𝔱 = ℵ₁` (both directions); completely
  regular, not completely normal, not perfectly normal (whether it is normal is open here).
- `TopologyByExample/Spaces/FranklinRajagopalanSums.lean`: the sums of the Franklin–Rajagopalan
  space and of its countable power with `OnePoint RationalSequence`: the first is normal, neither
  is completely or perfectly normal, and the second is normal iff the power is.
- `TopologyByExample/Theorems/Compactness.lean`: compactness, σ-compactness, countable and
  sequential compactness and weak local compactness of `X ⊕ Y` (iff both summands); countable
  spaces are σ-compact; Lindelöf weakly locally compact spaces are σ-compact; countably compact
  spaces are limit point compact; separable ω-bounded spaces are compact; compactness,
  σ-compactness and weak local compactness of binary products of nonempty spaces, and
  compactness of `ℕ → X`; a union of two sequentially compact sets is sequentially compact.
- `TopologyByExample/Theorems/CountableChainCondition.lean`: the countable chain condition;
  separable spaces satisfy it.
- `TopologyByExample/Theorems/CountableExtent.lean`: countable extent (every uncountable set has
  an accumulation point; equivalently, closed discrete sets are countable); Lindelöf spaces have
  it; a discrete space with countable extent is countable.
- `TopologyByExample/Theorems/SecondCountable.lean`: the topology generated by two second
  countable topologies on the same type is second countable.
- `TopologyByExample/Theorems/ProdLex.lean`: lexicographic products `α ×ₗ β` of linear orders:
  every subset of a product of complete linear orders has a least upper bound and a greatest
  lower bound (`ProdLex.exists_isLUB_and_exists_isGLB`), so the product is a complete linear
  order; first countability of the order topology; failure of the countable chain condition and
  of separability when `α` is uncountable.
- `TopologyByExample/Theorems/OmegaBounded.lean`: ω-bounded spaces (stated as
  `∀ s : Set X, s.Countable → IsCompact (closure s)`) are countably compact; products of
  ω-bounded spaces are ω-bounded; a linear order with a least element, closed rays and compact
  closed intervals whose countable sets are bounded above is ω-bounded.
- `TopologyByExample/Theorems/SeqCompactProduct.lean`: countable products of sequentially
  compact spaces are sequentially compact (the diagonal argument).
- `TopologyByExample/Theorems/OrdConnectedCofinal.lean`: first countability of order-connected
  subsets of linear orders with countable cofinal and coinitial sets.
- `TopologyByExample/Theorems/OrderJumps.lean`: the two sides of a jump `c ⋖ d` are clopen in
  the order topology, so a linear order with jumps between any two points is totally separated.
- `TopologyByExample/Theorems/OrderEndpoints.lean`: in a separable densely ordered space only
  countably many points outside a set are one-sided endpoints of intervals inside it.
- `TopologyByExample/Theorems/WellOrder.lean`: in a well order every nonempty bounded-above set
  has a least upper bound and every nonempty set a greatest lower bound; successors are isolated;
  a well order without maximum whose countable sets are bounded is not perfectly normal.
- `TopologyByExample/Theorems/Separation.lean`: implications between the separation axioms that
  Mathlib proves only anonymously or through chains (T₁, regular, perfectly normal ⇒ R₀; T₀ ∧
  regular ⇒ T₂½; Urysohn's lemma in unbundled forms); regular hereditarily Lindelöf ⇒ perfectly
  normal; Lindelöf perfectly normal ⇒ hereditarily Lindelöf ⇒ ccc; countable normal T₁ ⇒
  perfectly normal; regular weakly locally compact ⇒ completely regular; perfectly normal with a
  countably compact or weakly locally compact neighbourhood of each point ⇒ first countable;
  normality from a continuous map into a normal space (so retracts of normal spaces are normal);
  Jones's lemma for completely normal separable spaces.
- `TopologyByExample/Theorems/Indiscrete.lean`: indiscrete spaces are perfectly normal and
  preconnected, and not T₀ with two points.
- `TopologyByExample/Theorems/WithTopology.lean`: `Countable` and `Nontrivial` instances for
  Mathlib's `WithTopology X t`.
- `TopologyByExample/Theorems/Towers.lean`: almost inclusion `s ⊆* t` and towers on `ℕ`
  (`IsTower`): the diagonal lemma (countable directed almost decreasing families have infinite
  pseudo-intersections), countable sets of indices of a tower are bounded, restriction along
  cofinal maps.
- `TopologyByExample/Theorems/NyikosPower.lean`: the countable power of a first countable,
  separable, countably compact, noncompact Hausdorff space is again one, and is not weakly
  locally compact.
- `TopologyByExample/Axioms/TowerNumber.lean`: the tower number `𝔱` (`towerNumber`, with the
  ordinal `towerLength`): `ℵ₁ ≤ 𝔱 ≤ 𝔠`, `𝔱` is regular, and the continuum hypothesis implies
  `𝔱 = ℵ₁`. The axiom `𝔱 = ℵ₁` is stated as `towerNumber = Cardinal.aleph 1`.
- `TopologyByExample/Theorems/OrderTopology.lean`: linearly orderable and completely linearly
  orderable spaces; first countability criteria for order topologies (including
  `firstCountableTopology_of_countable_Iio`, for orders with successors and countable initial
  segments, such as `ω₁`); countable covers by half-open intervals.
- `TopologyByExample/Wip/` (absent when no study is being written): a holding directory for files
  of a study still being written. They are not imported by the library root, so `lake build` does
  not build them, and the site does not present them among the library's pages. A file leaves
  `Wip/` (by `git mv`) when its study is integrated, and the directory is removed when empty.

## Licence

Apache-2.0; see [`../LICENSING.md`](../LICENSING.md) and [`../LICENSE`](../LICENSE).
