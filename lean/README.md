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
  module's properties, clauses (in the algorithm's priority order), base rows and top space
  against the content, and that `SliceData.solve` returns exactly the Python `decide` result on
  every row. If the slice's `lean` field names correctness and completeness theorems, it imports
  their module and checks their statements and axioms. Do not edit it by hand.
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
  row and witnessed row. `content/slices/s1.md` names the first two in its `lean` field.
- `TopologyByExample/Slices/S2.lean`: the second study (compactness). `S2.valid`,
  `S2.sumConjunctive`, `S2.covers`; `S2.solve_correct` and `S2.exists_realises_iff_consistent`
  for any `S2.BaseSpaces`, whose one-point, Sierpiński, rationals, discrete-ℕ and Stone–Čech
  fields are filled in, and whose Sorgenfrey line, `ω₁` and `ω₁^ℕ` fields come from the space
  files (via `S2.realises_sorgenfreyLine`, `S2.realises_omegaOne`, `S2.realises_omegaOnePower`).
- `TopologyByExample/Slices/S2/Complete.lean`: the base library `S2.baseSpaces` and the
  unconditional results above: `S2.solve_correct_library`,
  `S2.exists_topCat_realises_iff_consistent`, `S2.ncard_setOf_realisable`, and a worked refuted
  row and witnessed row. `content/slices/compactness.md` names the first two in its `lean` field.
- `TopologyByExample/Operators/CountablePower.lean`: weak local compactness of products: a
  weakly locally compact product of nonempty spaces has only finitely many non-compact factors,
  so `ℕ → X` is weakly locally compact iff `X` is compact.
- `TopologyByExample/Operators/Sum.lean`: first countability and metrizability of `X ⊕ Y`, and
  "`X ⊕ Y` has P iff `X` and `Y` do" for the six S1 properties.
- `TopologyByExample/Spaces/Sierpinski.lean`: the Sierpiński space `Prop` is not Hausdorff.
- `TopologyByExample/Spaces/DiscreteReals.lean`: `WithDiscreteTopology ℝ` is not Lindelöf.
- `TopologyByExample/Spaces/KTopology.lean`: the K-topology `TopologyByExample.KTopology` (ℝₖ):
  second countable, σ-compact, Hausdorff, not regular, not metrizable, not normal.
- `TopologyByExample/Spaces/SorgenfreyLine.lean`: the Sorgenfrey line
  `TopologyByExample.SorgenfreyLine` (ℝₗ): first countable, separable, Lindelöf, completely
  normal, Hausdorff, not second countable, not metrizable, not σ-compact (its compact subsets are
  countable, `SorgenfreyLine.countable_of_isCompact`). Adapted from Mathlib's
  `Counterexamples/SorgenfreyLine.lean` (see `../LICENSING.md`).
- `TopologyByExample/Spaces/SorgenfreyPlane.lean`: the Sorgenfrey plane, the product type
  `SorgenfreyLine × SorgenfreyLine`: its antidiagonals are closed, discrete and of cardinality
  continuum, so it is neither Lindelöf (`SorgenfreyLine.not_lindelofSpace_prod`) nor normal. Also
  adapted from Mathlib's Counterexamples.
- `TopologyByExample/Spaces/LexicographicSquare.lean`: the lexicographically ordered unit square
  `TopologyByExample.LexicographicSquare` (`unitInterval ×ₗ unitInterval` with the order
  topology): first countable, compact (so Lindelöf), connected, Hausdorff, not separable, not
  second countable, not metrizable; the general facts come from `Theorems/ProdLex.lean`.
- `TopologyByExample/Spaces/ArensFort.lean`: the Arens–Fort space `TopologyByExample.ArensFort`:
  countable (so separable and Lindelöf), Hausdorff, regular, normal, not weakly locally compact
  (so not compact), not sequential, not first countable.
- `TopologyByExample/Spaces/Rationals.lean`: the rationals `ℚ` are not weakly locally compact.
- `TopologyByExample/Spaces/StoneCechNaturals.lean`: the Stone–Čech compactification of `ℕ`,
  `Ultrafilter ℕ`: separable, not sequentially compact (the principal ultrafilters have no
  convergent subsequence).
- `TopologyByExample/Spaces/OmegaOne.lean`: the first uncountable ordinal
  `TopologyByExample.OmegaOne`, the type `(ω₁ : Ordinal.{0}).ToType` with its order topology:
  linearly orderable, first countable, ω-bounded (so countably and sequentially compact), weakly
  locally compact, Hausdorff, not compact, not Lindelöf.
- `TopologyByExample/Spaces/OmegaOnePower.lean`: its countable power `ℕ → OmegaOne`: ω-bounded,
  countably and sequentially compact, first countable, Hausdorff, not compact, not weakly
  locally compact, not Lindelöf.
- `TopologyByExample/Theorems/Compactness.lean`: compactness, σ-compactness, countable and
  sequential compactness and weak local compactness of `X ⊕ Y` (iff both summands); countable
  spaces are σ-compact; Lindelöf weakly locally compact spaces are σ-compact; countably compact
  spaces are limit point compact; separable ω-bounded spaces are compact; compactness,
  σ-compactness and weak local compactness of binary products of nonempty spaces, and
  compactness of `ℕ → X`.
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
- `TopologyByExample/Theorems/OrderTopology.lean`: linearly orderable and completely linearly
  orderable spaces; first countability criteria for order topologies (including
  `firstCountableTopology_of_countable_Iio`, for orders with successors and countable initial
  segments, such as `ω₁`); countable covers by half-open intervals.

## Licence

Apache-2.0; see [`../LICENSING.md`](../LICENSING.md) and [`../LICENSE`](../LICENSE).
