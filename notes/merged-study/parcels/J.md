# Parcels J1 and J2: the Franklin–Rajagopalan space (Lean)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Status: **stages 1–7 done** (normality not attempted, as allowed). No `sorry`, no warnings under
`lake build TopologyByExample.Wip.FranklinRajagopalan`, `lake exe runLinter` passes, and every main
declaration depends only on `propext`, `Classical.choice`, `Quot.sound` (`#print axioms`).

File: `lean/TopologyByExample/Wip/FranklinRajagopalan.lean` (825 lines, one file). It sits in `Wip/` at the
coordinator's request; it is to be moved to `Spaces/FranklinRajagopalan.lean` (only the module path changes; the
namespace is `TopologyByExample.FranklinRajagopalan`). It is not imported from the root file. It imports
`TopologyByExample.Axioms.TowerNumber` and nothing was added to `Towers.lean` or `TowerNumber.lean`.

## Presentation

- `FranklinRajagopalan : Type := ℕ ⊕ towerLength.ToType`; `abbrev Index := towerLength.ToType`. Points are
  `nat n` and `index i` (`@[match_pattern]`), with a `cases_eliminator`, so `cases x with | nat n | index i`.
- **Shifted tower.** The basis uses `shiftedTower i := tower (succ i)`, which is again a tower of the same length
  (`isTower_shiftedTower`, via `IsTower.comp`). The reason is that the first member of `tower` may be cofinite, and
  then the first index would be isolated and ℕ would not be dense. With the shift every `cotower i := (shiftedTower i)ᶜ`
  is infinite (`infinite_cotower`). Prose can still say "the complements of a tower of length 𝔱".
- Lower bounds are `g : WithBot Index`, with `⊥` meaning no lower bound. `lowCotower ⊥ = ∅` and
  `lowCotower γ = cotower γ`.
- `basic g i F = index '' {j | g < j ∧ j ≤ i} ∪ nat '' ((cotower i \ lowCotower g) \ F)`, with `F : Finset ℕ`.
  `downSet i := basic ⊥ i ∅`.
- Topology `TopologicalSpace.mkOfNhds nhdsFilter`, where `nhdsFilter (nat n) = pure`, and
  `nhdsFilter (index i) = ⨅ p with p.1 < i, 𝓟 (basic p.1 i p.2)`. API: `nhds_nat`, `hasBasis_nhds_index`
  (index type `WithBot Index × Finset ℕ`, predicate `p.1 < i`), `basic_mem_nhds`, `isOpen_basic` (any `g`),
  `exists_basic_subset` (the "almost" bookkeeping: shrink a basic set into another by enlarging `F`).

## Declarations (namespace `TopologyByExample.FranklinRajagopalan`)

### Stage 1: type, topology, neighbourhoods (J1)
- `cotower_almostSubset`, `infinite_cotower_sdiff`, `infinite_cotower`, `exists_infinite_inter_cotower`,
  `lowCotower_almostSubset`: the almost increasing family.
- `nhds_eq_nhdsFilter`, `nhds_nat` (naturals isolated), `hasBasis_nhds_index`, `basic_mem_nhds`, `isOpen_basic`,
  `isOpen_singleton_nat`, `isOpen_image_nat` (every set of naturals is open), `isOpen_range_nat`,
  `isClosed_range_index`.

### Stage 2: Hausdorff, separable (J1)
- `instT2Space` (backs value `t2`).
- `dense_range_nat`, `instSeparableSpace` (backs value `separable`); `isDiscrete_range_nat` (fact/result: ℕ is
  open, dense, discrete).

### Stage 3: compactness of basic sets (J1)
- `isCompact_downSet` (well-founded induction, via `exists_isCompact_subset_downSet`), `isCompact_basic`,
  `isClopen_basic`, `basic_bot_eq`, `basic_coe_eq`.
- `instLocallyCompactSpace`, `instWeaklyLocallyCompactSpace` (backs value `weakly-locally-compact`),
  `instTotallySeparatedSpace` (result: zero-dimensional-style; basic sets are compact open, hence clopen).

### Stage 4: not compact (J1)
- `not_isCompact_range_index` (the indices are closed and not compact), `not_compactSpace` (backs value
  `compact` false).

### Stage 5: sequential compactness (J2)
- `exists_tendsto_nat`: van Douwen's argument (least `i` with infinitely many terms in `cotower i`).
- `exists_tendsto_index`: monotone subsequence (Erdős–Szekeres `exists_increasing_or_nonincreasing_subseq`), limit
  its least upper bound.
- `instSeqCompactSpace` (backs value `sequentially-compact`), `instCountablyCompactSpace` (result: countably compact,
  not compact).

### Stage 6: first countability, both cases (J2)
- `firstCountableTopology_of_towerNumber_eq (h : 𝔱 = Cardinal.aleph 1) : FirstCountableTopology FranklinRajagopalan`
  (case `[tower-number-aleph-one] → true`).
- `not_firstCountableTopology_of_towerNumber_ne (h : 𝔱 ≠ Cardinal.aleph 1) : ¬FirstCountableTopology FranklinRajagopalan`
  (case `[~tower-number-aleph-one] → false`).

### Stage 7: results for the page
- `isClosedEmbedding_index : letI := Preorder.topology Index; IsClosedEmbedding index` (the indices form a closed
  copy of the ordinal 𝔱 with its order topology). Stated with `letI` because no global topology on
  `towerLength.ToType` exists and the `concreteInstances` linter rejects an instance argument.
- `isCompact_closure_image_index`: every countable set of indices has compact closure.
- Not attempted: normality (van Douwen's proof needs "of two disjoint closed sets of indices one is bounded", a
  club-style argument; feasible but not cheap).

## For the content step and parcel K
- Space values: `t2` (`instT2Space`), `separable` (`instSeparableSpace`), `weakly-locally-compact`
  (`instWeaklyLocallyCompactSpace`), `compact` false (`not_compactSpace`), `sequentially-compact`
  (`instSeqCompactSpace`), `first-countable` independent with the two cases above. Countably compact, ¬Lindelöf,
  ¬σ-compact, ¬second countable, ¬metrizable are derived by the content's theorems (Mathlib gives countably compact
  from the instance directly if wanted).
- The space is nonempty (`Inhabited` instance, `nat 0`), in case a `nonempty` condition is needed.
- Countable power (K): `ℕ → FranklinRajagopalan` gets T2, separable, sequentially compact through the existing
  transfers; ¬WLC needs FR noncompact (`not_compactSpace`) and nonempty; first countability transfers both ways with
  the same hypotheses `𝔱 = ℵ₁` / `𝔱 ≠ ℵ₁`.
