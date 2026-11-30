# Parcel: general Lean for the separation study (sums, basis, transfers, theorems)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

Working note (AI agent, 2026-11-29). Five files under `lean/TopologyByExample/Wip/`, not imported by
anything outside `Wip/`; at integration they move to `Operators/` and `Theorems/` (namespaces are
already final, `TopologyByExample…`). Each builds with no warnings, passes
`lake exe runLinter TopologyByExample.Wip.<Name>`, has no `sorry`; every main result checked with
`#print axioms` uses only `propext`, `Classical.choice`, `Quot.sound`.

Import order: `SeparationSum`, `SeparationTheorems`, `SeparationWellOrder` import only Mathlib (and
`Theorems/WellOrder` for the last); `SeparationOperators` imports the first two plus
`Operators/{CountablePower,OnePoint,OpenExtension}`.

Abbreviations: T0, R0, T1, T2, T2½, reg, CR, nor, CN, PN.

## 1. Sums — `Wip/SeparationSum.lean` (→ `Operators/Sum.lean` or a sibling)

Instances for `X ⊕ Y` (Mathlib had only T2): T0, R0, T1, T2½, reg, CR, nor, CN, PN.
Equivalences, all "`P (X ⊕ Y) ↔ P X ∧ P Y`" (sum rule for the slice's Horn/sum check):

| declaration | property |
|---|---|
| `t0Space_sum_iff` | T0 |
| `r0Space_sum_iff` | R0 (secondary) |
| `t1Space_sum_iff` | T1 |
| (existing `t2Space_sum_iff` in `Operators/Sum.lean`) | T2 |
| `t25Space_sum_iff` | T2½ |
| `regularSpace_sum_iff` | reg |
| `completelyRegularSpace_sum_iff` | CR |
| `normalSpace_sum_iff` | nor |
| `completelyNormalSpace_sum_iff` | CN |
| `perfectlyNormalSpace_sum_iff` | PN |

Helpers (public): `not_specializes_inl_inr`, `not_specializes_inr_inl` (points of different summands
do not specialize); `t25Space_of_exists_nhds_disjoint_closure` (T2½ from "distinct points have
neighbourhoods with disjoint closures"); `SeparatedNhds.sum` (sets of a sum are separated by
neighbourhoods if their traces on both summands are). Grid use: FR + compactification and
FR^ℕ + compactification (sum transfers), and every sum witness of the slice.

## 2. The basis — `Wip/SeparationTheorems.lean` (→ `Theorems/Separation.lean`)

Plain Mathlib instances (name these directly; all confirmed at the pin):

| # | implication | Mathlib |
|---|---|---|
| 1 | T1 ⇒ T0 | `T1Space.t0Space` |
| 2 | T2 ⇒ T1 | `T2Space.t1Space` |
| 3 | T2½ ⇒ T2 | `T25Space.t2Space` |
| 4 | CR ⇒ reg | `CompletelyRegularSpace.instRegularSpace` |
| 5 | CN ⇒ nor | `CompletelyNormalSpace.toNormalSpace` |
| 6 | PN ⇒ CN | `PerfectlyNormalSpace.toCompletelyNormalSpace` |
| — | nor ∧ R0 ⇒ CR (Urysohn) | `NormalSpace.instCompletelyRegularSpace` |

Named here because Mathlib has them only as anonymous instances or chains (each proof is
`inferInstance`):

- `t25Space_of_t0Space_of_regularSpace`: T0 ∧ reg ⇒ T2½ (basis 7; Mathlib goes through the bundled
  `T3Space`).
- `r0Space_of_t1Space`, `r0Space_of_regularSpace`, `r0Space_of_perfectlyNormalSpace`: T1 / reg / PN
  ⇒ R0 (the R0 links for basis 8–10; anonymous instances at `Separation/Basic.lean:518`,
  `Regular.lean:167` + `Basic.lean:956`, `GDelta.lean:110`).
- Direct forms of 8–10 if the owner prefers no secondary R0:
  `completelyRegularSpace_of_regularSpace_of_normalSpace` (reg ∧ nor ⇒ CR),
  `completelyRegularSpace_of_t1Space_of_normalSpace` (T1 ∧ nor ⇒ CR),
  `regularSpace_of_t1Space_of_normalSpace` (T1 ∧ nor ⇒ reg),
  `completelyRegularSpace_of_perfectlyNormalSpace` (PN ⇒ CR).
- `t1Space_of_t0Space_of_regularSpace`, `t1Space_of_t0Space_of_perfectlyNormalSpace`: T0 ∧ reg /
  T0 ∧ PN ⇒ T1 (the latter gives Sierpiński ¬PN).

## 3. General theorems — `Wip/SeparationTheorems.lean`, `Wip/SeparationWellOrder.lean`

- `firstCountableTopology_of_regularSpace_of_isGδ_closure`: reg, every point closure Gδ, every
  point has a countably compact neighbourhood ⇒ FC. **No T1.**
  - `firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace`: cc ∧ PN ⇒ FC (the
    theorem π-Base lacks; gives ¬PN for βℕ, the compactifications, FR-type spaces from ¬FC).
  - `firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace`: WLC ∧ PN ⇒ FC
    (the merge's "WLC ∧ PN ⇒ FC", also without T1/R1).
- `completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace`: reg ∧ WLC ⇒ CR (rational
  sequence topology, FR; T2 ∧ WLC ⇒ CR is the chain through the existing T2 ∧ WLC ⇒ reg).
- `perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace`: reg ∧ HL ⇒ PN (double arrow
  has `instHereditarilyLindelofSpace` already; Sorgenfrey line once HL is proved for it).
- `hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace`: Lin ∧ PN ⇒ HL;
  `countableChainCondition_of_hereditarilyLindelofSpace`: HL ⇒ ccc (stated inline as in
  `Theorems/CountableChainCondition.lean`). Together: lexicographic square ¬PN from Lin ∧ ¬ccc.
- `perfectlyNormalSpace_of_countable`: countable ∧ T1 ∧ nor ⇒ PN (Arens–Fort).
- `perfectlyNormalSpace_iff` (PN ↔ nor ∧ closed sets Gδ), `not_perfectlyNormalSpace_of_isClosed`.
- `normalSpace_of_leftInverse`: a retract of a normal space is normal (used for product/power
  transfers).
- `not_completelyNormalSpace_of_isInducing`: a non-normal subspace ⇒ ¬CN.
- Jones for CN, discrete (not necessarily closed) subspaces, no T1:
  `closure_inter_subset_of_discreteTopology` (helper),
  `two_pow_mk_le_two_pow_mk_dense_of_completelyNormalSpace` (2^|D| ≤ 2^|dense|),
  `two_pow_mk_le_continuum_of_completelyNormalSpace` (separable: 2^|D| ≤ 𝔠),
  `not_completelyNormalSpace_of_continuum_le_mk` (separable with a discrete subspace of size ≥ 𝔠 ⇒
  ¬CN). For βℕ ¬CN (still needs a discrete subset of ℕ* of size 𝔠) and FR ¬CN when 2^𝔱 > 𝔠.
- `Wip/SeparationWellOrder.lean`: `isClosed_setOf_not_isOpen_singleton` (non-isolated points are
  closed, any space), `exists_le_isOpen_singleton_of_wellFoundedLT`,
  `exists_Ici_subset_of_setOf_not_isOpen_singleton_subset`, `not_isGδ_setOf_not_isOpen_singleton`,
  and **`not_perfectlyNormalSpace_of_bddAbove_of_countable`**: a nonempty well order with no max,
  order topology, countable sets bounded ⇒ ¬PN. Checked on `OmegaOne` (with
  `OmegaOne.bddAbove_of_countable`): ω₁ ¬PN. FR ¬PN: apply to the tower index (`IsTower.
  bddAbove_of_countable`) once FR has a closed embedding of its index with the order topology;
  ω₁^ℕ ¬PN by the power transfer below.

## 4. Operators — `Wip/SeparationOperators.lean` (→ `Operators/*.lean`)

New instances: `T25Space (X × Y)` and `T25Space (∀ i, Z i)` (Mathlib lacks both).

Binary products (both factors nonempty), iff: `t0Space_prod_iff`, `r0Space_prod_iff`,
`t1Space_prod_iff`, `t2Space_prod_iff`, `t25Space_prod_iff`, `regularSpace_prod_iff`,
`completelyRegularSpace_prod_iff`. One direction (factor from product; nothing upward):
`normalSpace_of_normalSpace_prod_{left,right}`, `completelyNormalSpace_of_completelyNormalSpace_prod_
{left,right}`, `perfectlyNormalSpace_of_perfectlyNormalSpace_prod_{left,right}`. Grid: Sorgenfrey
plane CR (Mathlib product instance); its ¬nor is existing, ¬CN/¬PN derived.

Countable powers `ℕ → X`, iff: `t0Space_pi_nat_iff`, `r0Space_pi_nat_iff`, `t1Space_pi_nat_iff`,
`t25Space_pi_nat_iff`, `regularSpace_pi_nat_iff`, `completelyRegularSpace_pi_nat_iff` (T2: existing
`t2Space_pi_nat_iff`). Down only: `normalSpace_of_normalSpace_pi_nat`,
`completelyNormalSpace_of_completelyNormalSpace_pi_nat`,
`perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat`. Grid: ω₁^ℕ and FR^ℕ reg/CR; ω₁^ℕ ¬PN from ω₁
¬PN; FR^ℕ ¬PN from FR ¬PN (and ¬CN from FR ¬CN if that is ever settled).

Open extension (`OpenExtension.…`): `not_some_specializes_point`, instance T0,
`t0Space_iff` (T0 ↔ T0 X), `not_r0Space` (nonempty X ⇒ ¬R0, hence ¬T1, ¬reg, ¬CR, ¬PN),
`not_regularSpace`, `not_perfectlyNormalSpace`, `eq_univ_of_isClosed_of_point_mem`,
`normalSpace_iff` (normal ↔ no two disjoint nonempty closed sets in X), `not_normalSpace`
(T1 ∧ nontrivial X ⇒ ¬nor, hence ¬CN). Grid: open extensions of ω₁ and ω₁^ℕ: T0 by transfer,
¬nor by `not_normalSpace`, the rest derived.

One-point compactification: `t0Space_onePoint_iff`, `t1Space_onePoint_iff`, `t25Space_onePoint`,
`t25Space_onePoint_iff` (↔ T2 X ∧ WLC X); for T1 X: `regularSpace_onePoint_iff`,
`completelyRegularSpace_onePoint_iff`, `normalSpace_onePoint_iff` (each ↔ T2 X ∧ WLC X); down to X:
`regularSpace_of_onePoint`, `completelyRegularSpace_of_onePoint`,
`completelyNormalSpace_of_onePoint`, `perfectlyNormalSpace_of_onePoint`;
`not_completelyNormalSpace_onePoint` (X not normal ⇒ OnePoint X not CN). Grid: rational sequence
compactification ¬CN from `RationalSequence` ¬nor; its T0–nor come from compact ∧ T2.

## Notes for integration

- `OmegaOnePowerNormal.lean` (another parcel) has `Continuous.normalSpace_of_disjoint_closure_image`
  and `OmegaOne.isOpen_singleton_succ`; `normalSpace_of_leftInverse` and
  `exists_le_isOpen_singleton_of_wellFoundedLT` overlap in spirit; deduplicate if convenient.
- The research's Jones-type argument for βℕ (pass to the open set X ∖ (cl D ∖ D)) needs T1: without
  it cl D ∖ D need not be closed (two-point indiscrete space, D a point). The separated-sets proof
  here needs no separation axiom.
- The K-topology T2½ cell: Mathlib's `T25Space.of_injective_continuous` (identity to ℝ) suffices.
