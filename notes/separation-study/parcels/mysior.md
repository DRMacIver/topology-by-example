# Parcel: Mysior's space (regular, not completely regular)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

File: `lean/TopologyByExample/Wip/Mysior.lean` (module `TopologyByExample.Wip.Mysior`, namespace
`TopologyByExample.Mysior`, ~700 lines). Status: **all stages done**. It builds with no warnings,
`lake exe runLinter TopologyByExample.Wip.Mysior` passes, there is no `sorry`, and every result
depends only on `propext`, `Classical.choice` and `Quot.sound`.

Reference: A. Mysior, "A regular space which is not completely regular", Proc. Amer. Math. Soc. 81
(1981) 652–653. It is cited but was not consulted: the argument was worked out here.

## Definition settled on

- Type: `inductive Mysior | mk (x : ℝ) (y : ℝ≥0) | infty`.
- `wedge x = {(x, t) | t < 2} ∪ {(x + t, t) | t < 2}`. The slanted segment rises to the
  **right** (slope +1). The rightward direction matters, because the propagation runs towards
  `infty`.
- `tail n = {infty} ∪ {(x, y) | n < x}`.
- Open sets: a set is open if, for each `(x, 0)` in it, it contains all but finitely many points
  of `wedge x`, and, if it contains `infty`, it contains `tail n` for some `n : ℕ`
  (`isOpen_iff`, by `Iff.rfl`).

This is the research note's description. One correction to the research note: **the whole base
line is not closed**, because `infty` lies in its closure. Only parts of it that are bounded above
are closed (`isClosed_base`). The uncountable closed discrete set used here is `base (Ioo 0 1)`.

## Declarations (all proved)

Neighbourhood API:
- `isOpen_iff`, `isOpen_of_forall_notMem`, `isOpen_singleton_mk`, `nhds_mk_of_ne_zero`.
- `isOpen_wedge`, `isOpen_tail`, `tail_mem_nhds`.
- `mem_nhds_mk_zero_iff`: `s ∈ 𝓝 (x,0) ↔ (x,0) ∈ s ∧ (wedge x \ s).Finite`.
- `hasBasis_nhds_infty`: the sets `tail n`, `n : ℕ`, form a basis.
- Membership simp lemmas.

Separation:
- `instT1Space`.
- `isClosed_wedge`, `isClopen_wedge`: two wedges meet in at most 2 points.
- `closure_tail_subset`: `closure (tail (n+2)) ⊆ tail n`.
- `instRegularSpace`. T₃, T₂½ and T₂ then come from Mathlib instances.
- `not_completelyRegularSpace`, via the results below.
- `not_normalSpace`, `not_completelyNormalSpace`, `not_perfectlyNormalSpace`: normal ∧ T₁ ⇒ CR,
  through Mathlib instances.
- `not_zeroDimensionalSpace`.
- `instTotallySeparatedSpace`, with `exists_isClopen_mem_notMem`.

Continuous functions (the core):
- `countable_wedge_inter_ne`: a function continuous at `(x,0)` differs from `f (x,0)` at only
  countably many points of `wedge x`.
- `tendsto_cofinite_of_injective`: distinct points of `wedge x` converge to `(x,0)` along the
  cofinite filter.
- `infinite_of_infinite`: the step. If infinitely many `x ∈ (m, m+1)` have `f (x,0) ∈ C`, with `C`
  closed, then infinitely many (in fact co-countably many) `y ∈ (m+1, m+2)` do too.
- `apply_infty_mem_of_infinite` (Mysior's lemma): under the same hypothesis, `f infty ∈ C`.
- `countable_setOf_apply_ne`: every continuous `f : Mysior → ℝ` has `f (x,0) = f infty` for all
  but countably many `x ∈ ℝ`.
- `apply_infty_eq_of_eqOn`: if `f = c` on `{(x,0) | x ≤ 0}`, then `f infty = c`.
- `countable_setOf_mk_notMem_of_isClopen`: a clopen set containing `infty` contains all but
  countably many base points.

Countability and compactness:
- `base`, `mk_mem_base`, `isDiscrete_base`, `isClosed_base` (needs `BddAbove`),
  `not_countable_base_Ioo`, `isClosed_isDiscrete_not_countable_base_Ioo`.
- `not_isCountablyGenerated_nhds_mk_zero`, `not_firstCountableTopology`,
  `not_secondCountableTopology`, `not_metrizableSpace`.
- `not_separableSpace`: the points `(x, 1)` are isolated and uncountably many.
- `not_countableExtent`, `not_lindelofSpace`, `not_sigmaCompactSpace`, `not_compactSpace`,
  `not_countablyCompactSpace`, `not_seqCompactSpace`.
- `not_weaklyLocallyCompactSpace`: a neighbourhood of `infty` contains the infinite closed
  discrete set `base (Ioo n (n+1))`.
- `isCompact_wedge`: every point other than `infty` has a compact open neighbourhood.

## Row (study order)

| property | value | how |
|---|---|---|
| T₀ | 1 | T₁ |
| T₁ | 1 | `instT1Space` (direct) |
| T₂ | 1 | T₃ (Mathlib instance) |
| T₂½ | 1 | T₃ ⇒ T₂½ (Mathlib instance) |
| regular | 1 | `instRegularSpace` (direct) |
| completely regular | 0 | `not_completelyRegularSpace` (direct) |
| normal | 0 | `not_normalSpace` (T₁ ∧ normal ⇒ CR) |
| completely normal | 0 | `not_completelyNormalSpace` (⇒ normal) |
| perfectly normal | 0 | `not_perfectlyNormalSpace` (⇒ normal) |
| first countable | 0 | `not_firstCountableTopology` (direct) |
| second countable | 0 | ⇐ ¬FC |
| separable | 0 | `not_separableSpace` (direct) |
| Lindelöf | 0 | ⇐ ¬countable extent (secondary fact `not_countableExtent`, direct) |
| metrizable | 0 | ⇐ ¬FC |
| compact | 0 | ⇐ ¬Lindelöf |
| σ-compact | 0 | ⇐ ¬Lindelöf |
| countably compact | 0 | ⇐ ¬countable extent (via limit point compact) |
| sequentially compact | 0 | ⇐ ¬countably compact |
| weakly locally compact | 0 | `not_weaklyLocallyCompactSpace` (direct) |

Minimal direct facts: T₁, regular, ¬CR, ¬FC, ¬separable, ¬countable extent, ¬WLC. Everything else
follows by existing content theorems or by Mathlib instances. The Lean file also states every
negative value as a one-line corollary.

## Next

Integration (not done here): move the file to `Spaces/Mysior.lean` and add it to the root import.
Add `content/spaces/mysior-space/` with the facts above. Possibly add a bibliography entry for
Mysior's paper to `data/sources/index.yaml`.
