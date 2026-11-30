# Parcel F (double arrow): Lean status

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Working note, not reader-facing. Written by an AI agent (Claude), 2026-11-29.

All four files build with `lake build TopologyByExample.Spaces.DoubleArrow` (which builds the three
theorem files too), with no errors and no warnings; `#lint in TopologyByExample` is clean; the
main declarations use only `propext`, `Classical.choice`, `Quot.sound`. None is yet imported by
`lean/TopologyByExample.lean`: add all four when the content records land.

- `lean/TopologyByExample/Spaces/DoubleArrow.lean` (the space)
- `lean/TopologyByExample/Theorems/OrdConnectedCofinal.lean` (general: first countability passes
  to order-connected subsets; countable orders such as `Bool`)
- `lean/TopologyByExample/Theorems/OrderJumps.lean` (general: jumps give clopen sets; totally
  separated)
- `lean/TopologyByExample/Theorems/OrderEndpoints.lean` (general: countably many one-sided endpoints;
  used for hereditary Lindelöf)

No existing file was edited. `ProdLex.firstCountableTopology` needs `DenselyOrdered β`, so it was
not generalised; instead the double arrow calls `ProdLex.exists_countable_cofinal_Iio` /
`exists_countable_coinitial_Ioi` directly with the new `Countable` lemmas for the `Bool` factor,
and restricts to the interval with `OrdConnected.firstCountableTopology`.

## Presentation chosen (decision D5: the version with cross-ids)

`DoubleArrow : Type := Set.Icc leftEnd rightEnd` (an `abbrev`), where
`leftEnd = toLex (0, true)` and `rightEnd = toLex (1, false)` in `unitInterval ×ₗ Bool`
(`false < true` plays `0 < 1`). So the points are `(0,1] × {0} ∪ [0,1) × {1}`: `[0,1] × {0,1}`
without `(0,0)` and `(1,1)`, exactly π-Base S000093 and book #95 (crosswalk note at #95). The
topology is `Preorder.topology` with `OrderTopology` by `rfl`, as for the lexicographic square;
`instTopologicalSpace_eq_induced` proves it equals the subspace topology from the order topology of
`[0,1] ×ₗ Bool`. The complete linear order is Mathlib's instance on `Set.Icc` (needs a `Fact` and
`Mathlib.Data.Fintype.Order` for `Bool.completeLinearOrder`). Cost compared with the version with
endpoints: small (a membership lemma and the `lower`/`upper` API below). Nothing needed
re-proving on the subtype by hand.

## Declarations, `TopologyByExample.DoubleArrow.*`

Setup and API:
- `leftEnd`, `rightEnd`: the ambient points `(0,1)` and `(1,0)`; `instFactLeftEndLeRightEnd`.
- `DoubleArrow` (in `TopologyByExample`): the type; `instTopologicalSpace`, `instOrderTopology`.
- `instTopologicalSpace_eq_induced`: the order topology is also the subspace topology. (Backs the
  definition on the page: "subspace or order topology, same thing".)
- `mem_iff`: `(x, b)` is in the space iff `(0 < x ∨ b = 1) ∧ (x < 1 ∨ b = 0)`.
- `lower x hx` (`(x,0)`, `0 < x`), `upper x hx` (`(x,1)`, `x < 1`); `induction`: every point is
  one of these (elab_as_elim).
- Order simp lemmas: `lower_lt_lower`, `lower_le_lower`, `upper_lt_upper`, `upper_le_upper`,
  `lower_lt_upper` (`(x,0) < (y,1) ↔ x ≤ y`), `lower_le_upper`, `upper_lt_lower`
  (`(x,1) < (y,0) ↔ x < y`), `upper_le_lower`, `lower_inj`, `upper_inj`, `lower_ne_upper`,
  `upper_ne_lower`, `snd_lower`, `snd_upper`.
- `lower_covBy_upper`: `(x,0) ⋖ (x,1)` for `0 < x < 1` (nothing strictly between).

Projection onto `[0,1]` (result for the page):
- `proj`, `proj_lower`, `proj_upper`; `monotone_proj`; `surjective_proj`;
  `continuous_proj`: the projection is a continuous surjection.
- `proj_preimage_singleton` (fibre over `0 < x < 1` is `{(x,0), (x,1)}`),
  `encard_proj_preimage_singleton` (it has 2 points), `proj_preimage_zero` (fibre over 0 is
  `{(0,1)}`), `proj_preimage_one` (fibre over 1 is `{(1,0)}`): two-to-one except at the ends.
- `finite_proj_preimage_singleton`, `countable_proj_preimage`, `lt_of_proj_lt`: helpers.

Space values (facts to assert):
- `exists_completeLinearOrder_orderTopology`: the order topology of a complete linear order.
  **fact `complete-linearly-orderable`.**
- `instFirstCountableTopology`: first countable. **value `first-countable`.**
- `instSeparableSpace`: separable (points `(d,0)` for `d` in a countable dense subset of `[0,1]`).
  **value `separable`.**
- `not_secondCountableTopology`: not second countable (uncountably many points `(x,1)` have an
  immediate predecessor). **value `second-countable` false.**
- Also proved (but derivable, so assert only if wanted): `instCompactSpace`, `instT2Space`,
  `not_metrizableSpace` (separable metrizable ⇒ second countable).

Derived by existing content theorems from the four facts (checked that each theorem file exists
in `content/theorems/`): T2 (`linearly-orderable-implies-t2` via
`complete-linearly-orderable-implies-linearly-orderable`), compact
(`complete-linearly-orderable-implies-compact`), σ-compact, countably compact, WLC
(`compact-implies-*`), Lindelöf (`sigma-compact-implies-lindelof`), sequentially compact
(first countable ⇒ Fréchet–Urysohn ⇒ sequential, then `sequential-countably-compact-implies-…`),
¬metrizable (`separable-metrizable-implies-second-countable`). Planned row `10110111111`.
I did not run the content propagation (content records are a later step).

Further results for the page:
- `exists_countable_biUnion_eq`: every family of open sets has a countable subfamily with the
  same union. `instHereditarilyLindelofSpace`: hereditarily Lindelöf. (Hereditarily separable was
  not attempted: Mathlib has no class for it.)
- `exists_covBy_between`: between any `p < q` there is a jump `(z,0) ⋖ (z,1)` with
  `p ≤ (z,0)`, `(z,1) ≤ q`. `instTotallySeparatedSpace`: totally separated (hence totally
  disconnected, Mathlib instance). `instZeroDimensionalSpace`: zero-dimensional, i.e. the clopen
  sets form a basis (Mathlib's `isTopologicalBasis_isClopen` / `nhds_basis_isClopen` then give the
  clopen neighbourhood base). The basic clopen sets are intervals (`Iic (z,0) = Iio (z,1)` etc.),
  but the Lean statement is about clopen sets, not intervals.
- Not done: the upper arrow as a copy of the Sorgenfrey half-open interval (optional; skipped).

## General theorems (new files)

`TopologyByExample.Theorems.OrdConnectedCofinal`:
- `exists_countable_cofinal_Iio_of_countable`, `exists_countable_coinitial_Ioi_of_countable`: in a
  countable linear order the cofinality hypotheses of
  `firstCountableTopology_of_countable_cofinal` hold trivially.
- `OrdConnected.exists_countable_cofinal_Iio`, `OrdConnected.exists_countable_coinitial_Ioi`:
  they pass to order-connected subsets.
- `OrdConnected.firstCountableTopology`: an order-connected subset of such an order is first
  countable in its own order topology.

`TopologyByExample.Theorems.OrderJumps`:
- `isClopen_Iic_of_covBy`, `isClopen_Ici_of_covBy`: if `c ⋖ d` then `Iic c` and `Ici d` are clopen.
- `totallySeparatedSpace_of_exists_covBy`: a linear order with a jump between any two points is
  totally separated.

`TopologyByExample.Theorems.OrderEndpoints`:
- `countable_setOf_notMem_Ioo_subset_left` / `_right`: in a separable densely ordered linear order,
  only countably many `x ∉ O` have an interval `(a, x) ⊆ O` (resp. `(x, b) ⊆ O`).

These could become content `general` theorems if the page cites them; none is a grid implication.

## Code adapted from Mathlib (for `LICENSING.md`)

`instSeparableSpace` and `not_secondCountableTopology` follow the proofs of
`RealProdLexBool.instSeparableSpace` and `RealProdLexBool.not_secondCountableTopology` in Mathlib's
`Counterexamples/SeparableNotSecondCountable.lean` (Copyright (c) 2025 Yury G. Kudryashov,
Apache-2.0; <https://github.com/leanprover-community/mathlib4>, commit
`d747d5237e0ed5c590edf2e8a9bf17702373c0a4`, our pin). Changes: the space is the closed interval
`[(0,1), (1,0)]` of `unitInterval ×ₗ Bool` instead of `ℝ ×ₗ Bool`; the dense set uses an arbitrary
countable dense subset of `[0,1]` instead of `ℚ`; the case split goes through
`DoubleArrow.induction` and the `lower`/`upper` order lemmas instead of `simp` on `toLex`; the
countable set from `countable_setOfPred_covBy_left` is compared with `[0,1]` by cardinality. The
module docstring has a Provenance section saying this. The file header names only David R. MacIver
(the adaptation is two short proofs, rewritten); the Sorgenfrey files, which copy a whole file,
instead keep Kudryashov in their headers. **Owner's call** whether to add him to this header too.

Suggested `LICENSING.md` entry: "**Mathlib's `Counterexamples/SeparableNotSecondCountable.lean`**
(Copyright (c) 2025 Yury G. Kudryashov, Apache-2.0; mathlib4 commit `d747d52…`, our pin): the
proofs of separability and non-second-countability adapted into
`lean/TopologyByExample/Spaces/DoubleArrow.lean` for the double arrow (a closed interval of
`unitInterval ×ₗ Bool`); changes as listed in that file's Provenance section."

## For the content step

- Space id `double-arrow`, cross-ids `steen-seebach: [95]`, `pi-base: S000093`, construction
  `base`, `lean: {type: TopologyByExample.DoubleArrow, module: TopologyByExample.Spaces.DoubleArrow}`.
- Facts/values: `complete-linearly-orderable` ← `exists_completeLinearOrder_orderTopology`;
  `first-countable` ← `instFirstCountableTopology`; `separable` ← `instSeparableSpace`;
  `second-countable` false ← `not_secondCountableTopology`.
- Results: `continuous_proj` + `surjective_proj`, `encard_proj_preimage_singleton`,
  `proj_preimage_zero`/`_one`; `instHereditarilyLindelofSpace`; `instZeroDimensionalSpace`
  (and `instTotallySeparatedSpace`).
- The module references the book's Example 95 and Alexandroff–Urysohn's 1929 *Mémoire*
  (citation from memory; check before it reaches the page).
