/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
import Mathlib.Order.Minimal
import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.Zorn
import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Axioms.ConsolidatedPart01
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle04`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.FiniteSupportFilters
section _Consolidated_001

/-!
# Finite support extensions of two ultrafilter spaces

Both extensions are countable, ultraconnected and anticompact. The single ultrafilter
space gives a scattered extension without weak local compactness or radiality. The free
ultrafilter topology gives a non-Baire extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample.FiniteSupportExtension

/-- An isolated point in the trace on the open subspace remains isolated in the given set.
For a set of vertices alone, choose one with inclusion-minimal support. -/
theorem scatteredSpace_of_scatteredSpace {Y : Type*} [TopologicalSpace Y] [ScatteredSpace Y] :
    ScatteredSpace (FiniteSupportExtension Y) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  by_cases h : (base ⁻¹' s).Nonempty
  · obtain ⟨y, hy, U, hU, hi⟩ := ScatteredSpace.exists_isolated h
    obtain ⟨V, hVU, hV, hyV⟩ := mem_nhds_iff.mp hU
    refine ⟨base y, hy, base '' V, (isOpenEmbedding_base.isOpenMap V hV).mem_nhds
      ⟨y, hyV, rfl⟩, ?_⟩
    rintro _ ⟨⟨z, hz, rfl⟩, hzs⟩
    exact congrArg base (hi ⟨hVU hz, hzs⟩)
  have hv : ∃ F, vertex F ∈ s := by
    obtain ⟨y | F, hx⟩ := hs
    · exact (h ⟨y, hx⟩).elim
    · exact ⟨F, hx⟩
  obtain ⟨F, hF, hmin⟩ := exists_minimal_of_wellFoundedLT (fun F ↦ vertex F ∈ s) hv
  refine ⟨vertex F, hF, chart F, (isOpen_chart F).mem_nhds
    (vertex_mem_chart.mpr (Finset.Subset.refl _)), ?_⟩
  rintro (y | G) ⟨hg, hgs⟩
  · exact (h ⟨y, hgs⟩).elim
  · have hGF := vertex_mem_chart.mp hg
    exact congrArg vertex (le_antisymm hGF (hmin hgs hGF))

/-- The finite support extension of the single free ultrafilter space. -/
abbrev SingleFilter := FiniteSupportExtension (SingleUltrafilter (hyperfilter ℕ))

namespace SingleFilter

/-- Every compact subset of the extension is finite. -/
theorem anticompactSpace : AnticompactSpace SingleFilter := by
  have := SingleUltrafilter.anticompactSpace_hyperfilter
  infer_instance

/-- No injective sequence in the extension converges. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence SingleFilter := by
  have := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- The original space has only one nonisolated point, so the extension is scattered. -/
theorem scatteredSpace : ScatteredSpace SingleFilter := by
  have := scatteredSpace_of_forall_ne_isOpen_singleton
    (SingleUltrafilter.point (hyperfilter ℕ)) fun _ ↦ SingleUltrafilter.isOpen_singleton_of_ne
  exact scatteredSpace_of_scatteredSpace

private theorem not_discrete_base : ¬DiscreteTopology (SingleUltrafilter (hyperfilter ℕ)) :=
  fun _ ↦ SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ) (isOpen_discrete _)

/-- The open subspace is totally disconnected and nondiscrete. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace SingleFilter := by
  intro h
  have := SingleUltrafilter.totallySeparatedSpace_hyperfilter
  have := (isOpenEmbedding_base (Y := SingleUltrafilter (hyperfilter ℕ))).locallyConnectedSpace
  exact not_discrete_base discreteTopology_of_locallyConnectedSpace

/-- The original countable T₁ subspace would be discrete in a P-space. -/
theorem not_pSpace : ¬PSpace SingleFilter := by
  intro h
  have := SingleUltrafilter.totallySeparatedSpace_hyperfilter
  have := PSpace.of_isInducing
    (isOpenEmbedding_base (Y := SingleUltrafilter (hyperfilter ℕ))).isEmbedding.isInducing
  exact not_discrete_base PSpace.discreteTopology_of_countable

private theorem not_alexandrovDiscrete : ¬AlexandrovDiscrete SingleFilter := by
  intro h
  apply not_pSpace
  constructor
  intro s hs
  obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
  exact isOpen_iInter ho

/-- Weak local compactness would give each point a finite neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace SingleFilter := by
  intro h
  have := anticompactSpace
  exact not_alexandrovDiscrete alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace

/-- A sequential anticompact space is Alexandrov discrete. -/
theorem not_sequentialSpace : ¬SequentialSpace SingleFilter := by
  intro h
  have := anticompactSpace
  exact not_alexandrovDiscrete alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace

/-- The extension fails first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology SingleFilter :=
  fun _ ↦ not_sequentialSpace inferInstance

/-- Countability would turn radiality into the Fréchet–Urysohn property. -/
theorem not_radialSpace : ¬RadialSpace SingleFilter := by
  intro h
  have : CountablyTightSpace SingleFilter := ⟨fun A _ hx ↦ ⟨A, subset_rfl, to_countable _, hx⟩⟩
  have := CompactHausdorff.radial_countablyTight_frechetUrysohn (X := SingleFilter)
  exact not_sequentialSpace inferInstance

end SingleFilter

/-- The finite support extension of the free ultrafilter topology on the naturals. -/
abbrev CrowdedFilter := FiniteSupportExtension (UltrafilterTopology (hyperfilter ℕ))

namespace CrowdedFilter

/-- Every compact subset of the extension is finite. -/
theorem anticompactSpace : AnticompactSpace CrowdedFilter := by
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  infer_instance

/-- No injective sequence in the extension converges. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence CrowdedFilter := by
  have := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- The countable open subspace is T₁ and has no isolated points, so it fails the
Baire property. -/
theorem not_baireSpace : ¬BaireSpace CrowdedFilter := by
  intro h
  let Y := UltrafilterTopology (hyperfilter ℕ)
  have : Nonempty Y := ⟨(UltrafilterTopology.equivNat _).symm 0⟩
  have : T1Space Y := UltrafilterTopology.t1Space_hyperfilter
  have := (isOpenEmbedding_base (Y := Y)).baireSpace
  have hd (x : Y) : Dense ({x}ᶜ : Set Y) := by
    refine dense_compl_singleton_iff_not_open.mpr fun ho ↦ ?_
    exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite
      (finite_singleton x) (UltrafilterTopology.mem_filter_of_isOpen ho (singleton_nonempty x))
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton) hd).nonempty
  exact mem_iInter.mp hx x rfl

end CrowdedFilter

end TopologyByExample.FiniteSupportExtension

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FranklinRajagopalan
section _Consolidated_002

/-!
# The Franklin–Rajagopalan space

Fix a tower `T` of least length `𝔱` (see `TopologyByExample.tower`), reindexed so that each
complement is infinite, and let `cotower i` be the complement of its `i`-th member: the sets
`cotower i` are infinite and strictly almost increasing, and every infinite subset of `ℕ` meets
one of them in an infinite set. The *Franklin–Rajagopalan space* has as points the natural numbers
and the indices of the tower. Natural numbers are isolated. A basic neighbourhood of an index `i`
is `basic g i F`: the indices `j` with `g < j ≤ i`, together with the natural numbers in
`cotower i` but not in `cotower g` and not in the finite set `F`, where `g < i` is an index or
`⊥` (when nothing is removed below).

The space is Hausdorff and separable (the natural numbers are dense). Each basic set is compact
and open (for `downSet i = basic ⊥ i ∅` by well-founded induction on `i`), so the space is
locally compact and totally separated. The indices form a closed copy of the well order `𝔱`
with its order topology, which has no last point, so the space is not compact; but every
countable set of indices has compact closure. The space is sequentially compact, by van Douwen's
argument: a sequence of natural numbers taking each value finitely often has a subsequence
converging to the least index `i` such that infinitely many terms lie in `cotower i`, and a
sequence of indices has a monotone subsequence, converging to its supremum.

Its first countability is independent of ZFC: it is first countable exactly when `𝔱 = ℵ₁`. If
`𝔱 = ℵ₁` every index has only countably many predecessors, hence countably many basic
neighbourhoods. If `𝔱 > ℵ₁` the index `ω₁` has no countable neighbourhood basis.

## Main definitions

* `TopologyByExample.FranklinRajagopalan`: the space, `ℕ ⊕ towerLength.ToType`, with points
  `FranklinRajagopalan.nat n` and `FranklinRajagopalan.index i`.
* `TopologyByExample.FranklinRajagopalan.cotower`: the almost increasing family.
* `TopologyByExample.FranklinRajagopalan.basic`: the basic sets.
* `TopologyByExample.FranklinRajagopalan.downSet`: the basic sets with no lower bound.

## Main statements

* `TopologyByExample.FranklinRajagopalan.nhds_nat`,
  `TopologyByExample.FranklinRajagopalan.hasBasis_nhds_index`,
  `TopologyByExample.FranklinRajagopalan.isOpen_basic`: the neighbourhoods.
* Instances: `T2Space`, `TopologicalSpace.SeparableSpace`, `LocallyCompactSpace`,
  `WeaklyLocallyCompactSpace`, `TotallySeparatedSpace`, `SeqCompactSpace`,
  `CountablyCompactSpace`.
* `TopologyByExample.FranklinRajagopalan.isCompact_basic`,
  `TopologyByExample.FranklinRajagopalan.isClopen_basic`,
  `TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic`: basic sets are compact
  and clopen.
* `TopologyByExample.FranklinRajagopalan.not_compactSpace`,
  `TopologyByExample.FranklinRajagopalan.not_sigmaCompactSpace`: the space is not compact, and not
  σ-compact.
* `TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact`: a compact set has its
  indices bounded.
* `TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq` and
  `TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne`: the space
  is first countable if `𝔱 = ℵ₁`, and not first countable otherwise.
* `TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index`: the indices are a closed copy
  of the well order `𝔱`.
* `TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index`: countable sets of indices
  have compact closure.
* `TopologyByExample.FranklinRajagopalan.isOpen_range_nat`,
  `TopologyByExample.FranklinRajagopalan.dense_range_nat`,
  `TopologyByExample.FranklinRajagopalan.isDiscrete_range_nat`,
  `TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat`: the natural numbers
  are open, dense and discrete.

## Separation axioms

The space is normal but not perfectly normal, and it is not completely normal whenever
`𝔠 < 2 ^ 𝔱` (for instance under `𝔱 = 𝔠`, and so under the continuum hypothesis).

*Normality.* Every strictly increasing sequence of indices converges to its supremum, which is an
index since countable sets of indices are bounded. So of two disjoint closed sets at most one has
unboundedly many indices: otherwise choose indices alternately from the two, increasing, and their
common limit lies in both. A closed set `A` whose indices lie below `α` is compact: only finitely
many of its natural numbers lie outside `cotower α`, since infinitely many would have a
subsequence converging to an index of `A`, which has `downSet α` as a neighbourhood. So `A` lies in
the compact set `downSet α` together with finitely many points. A compact set and a disjoint
closed set in a regular space have disjoint neighbourhoods. (This is van Douwen's route, *The
integers and topology*, in *Handbook of Set-Theoretic Topology*, Example 7.1.)

*Perfect normality.* The indices form a closed copy of the well order `𝔱`, whose countable
subsets are bounded; such a well order is not perfectly normal, and perfect normality passes to
subspaces.

*Complete normality.* The successor indices form a discrete subspace of cardinality `𝔱` of a
separable space; in a separable completely normal space every discrete subspace `D` has
`2 ^ #D ≤ 𝔠`.

* `TopologyByExample.FranklinRajagopalan.instNormalSpace`: the space is normal.
* `TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace`: it is not perfectly normal.
* `TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum`: if it is completely
  normal then `2 ^ 𝔱 ≤ 𝔠`; consequently
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt`,
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum` and
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one`.

## Implementation notes

The tower is `i ↦ tower (succ i)` rather than `tower` itself, so that every `cotower i` is
infinite (the first member of `tower` may be cofinite). Lower bounds of basic sets range over
`WithBot Index`, with `⊥` standing for "no lower bound".

## References

* E. K. van Douwen, *The integers and topology*, in *Handbook of Set-Theoretic Topology*
  (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984, Example 7.1 (p. 133).
* J. E. Vaughan, *Countably compact and sequentially compact spaces*, in *Handbook of
  Set-Theoretic Topology*, Example 2.11 (pp. 574–575).
* S. P. Franklin and M. Rajagopalan, *Some examples in topology*, Trans. Amer. Math. Soc. 155
  (1971), 305–314.

## Tags

Franklin–Rajagopalan space, tower, tower number, sequentially compact, locally compact,
first countable, independence

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Order
open scoped TopologyByExample Ordinal

namespace TopologyByExample

/-- The Franklin–Rajagopalan space: the natural numbers, all isolated, together with the indices
of a tower of least length `𝔱`. The topology is the instance
`FranklinRajagopalan.instTopologicalSpace`. -/
def FranklinRajagopalan : Type := ℕ ⊕ towerLength.ToType

namespace FranklinRajagopalan

/-- The index type of the Franklin–Rajagopalan space, the well order `towerLength.ToType` of type
`𝔱`. -/
abbrev Index : Type := towerLength.ToType

/-! ### The almost increasing family -/

/-- The tower `i ↦ tower (succ i)`, a reindexing of `TopologyByExample.tower` all of whose
members have infinite complement. -/
def shiftedTower (i : Index) : Set ℕ := tower (succ i)

/-- `shiftedTower` is a tower. -/
theorem isTower_shiftedTower : IsTower shiftedTower :=
  isTower_tower.comp succ_strictMono fun i ↦ ⟨succ i, mem_range_self i, le_succ i⟩

/-- The complement of the `i`-th member of `shiftedTower`. These sets are infinite, strictly
almost increasing, and every infinite subset of `ℕ` meets one of them in an infinite set. -/
def cotower (i : Index) : Set ℕ := (shiftedTower i)ᶜ

/-- `cotower` is almost increasing. -/
theorem cotower_almostSubset {i j : Index} (h : i ≤ j) : cotower i ⊆* cotower j :=
  isTower_shiftedTower.compl_almostSubset_compl h

/-- `cotower` is strictly almost increasing. -/
theorem infinite_cotower_sdiff {i j : Index} (h : i < j) : (cotower j \ cotower i).Infinite :=
  isTower_shiftedTower.infinite_compl_sdiff_compl h

/-- Each `cotower i` is infinite. -/
theorem infinite_cotower (i : Index) : (cotower i).Infinite :=
  isTower_tower.infinite_compl_of_lt (lt_succ i)

/-- Every infinite subset of `ℕ` meets some `cotower i` in an infinite set. -/
theorem exists_infinite_inter_cotower {S : Set ℕ} (hS : S.Infinite) :
    ∃ i, (S ∩ cotower i).Infinite :=
  isTower_shiftedTower.exists_infinite_inter_compl hS

/-- `cotower γ` for `g = γ`, and `∅` for `g = ⊥`. -/
def lowCotower (g : WithBot Index) : Set ℕ := {n | ∃ γ : Index, g = γ ∧ n ∈ cotower γ}

/-- `lowCotower ⊥ = ∅`. -/
@[simp]
theorem lowCotower_bot : lowCotower ⊥ = ∅ := by
  ext n
  simp [lowCotower]

/-- `lowCotower γ = cotower γ`. -/
@[simp]
theorem lowCotower_coe (γ : Index) : lowCotower γ = cotower γ := by
  ext n
  simp [lowCotower]

/-- `lowCotower` is almost increasing. -/
theorem lowCotower_almostSubset {g g' : WithBot Index} (h : g ≤ g') :
    lowCotower g ⊆* lowCotower g' := by
  induction g with
  | bot => simp [almostSubset_iff]
  | coe γ =>
    induction g' with
    | bot => exact absurd h (by simp)
    | coe δ => simpa using cotower_almostSubset (WithBot.coe_le_coe.1 h)

/-! ### Points -/

/-- The natural number `n` as a point of the space. -/
@[match_pattern] def nat (n : ℕ) : FranklinRajagopalan := Sum.inl n

/-- The index `i` as a point of the space. -/
@[match_pattern] def index (i : Index) : FranklinRajagopalan := Sum.inr i

/-- Recursor for `FranklinRajagopalan` using the forms `nat n` and `index i`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : FranklinRajagopalan → Sort*} (nat : ∀ n, C (nat n))
    (index : ∀ i, C (index i)) : ∀ x : FranklinRajagopalan, C x
  | Sum.inl n => nat n
  | Sum.inr i => index i

/-- `nat` is injective. -/
theorem nat_injective : Function.Injective nat := Sum.inl_injective

/-- `index` is injective. -/
theorem index_injective : Function.Injective index := Sum.inr_injective

/-- `nat` is injective. -/
@[simp]
theorem nat_inj {m n : ℕ} : nat m = nat n ↔ m = n := nat_injective.eq_iff

/-- `index` is injective. -/
@[simp]
theorem index_inj {i j : Index} : index i = index j ↔ i = j := index_injective.eq_iff

/-- A natural number is not an index. -/
@[simp]
theorem nat_ne_index (n : ℕ) (i : Index) : nat n ≠ index i := nofun

/-- An index is not a natural number. -/
@[simp]
theorem index_ne_nat (n : ℕ) (i : Index) : index i ≠ nat n := nofun

/-- The space is nonempty. -/
instance : Inhabited FranklinRajagopalan := ⟨nat 0⟩

/-! ### Basic sets -/

/-- The basic set `B(g, i, F)`: the indices `j` with `g < j ≤ i`, together with the natural
numbers in `cotower i`, not in `lowCotower g` and not in `F`. For `g < i` these form a
neighbourhood basis at `index i`. -/
def basic (g : WithBot Index) (i : Index) (F : Finset ℕ) : Set FranklinRajagopalan :=
  index '' {j | g < j ∧ j ≤ i} ∪ nat '' ((cotower i \ lowCotower g) \ F)

/-- Membership of an index in a basic set. -/
@[simp]
theorem index_mem_basic {g : WithBot Index} {i j : Index} {F : Finset ℕ} :
    index j ∈ basic g i F ↔ g < j ∧ j ≤ i := by
  simp [basic]

/-- Membership of a natural number in a basic set. -/
@[simp]
theorem nat_mem_basic {g : WithBot Index} {i : Index} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic g i F ↔ n ∈ cotower i ∧ n ∉ lowCotower g ∧ n ∉ F := by
  simp [basic, and_assoc]

/-- An index lies in its basic sets. -/
theorem index_mem_basic_self {g : WithBot Index} {i : Index} (hg : g < i) (F : Finset ℕ) :
    index i ∈ basic g i F :=
  index_mem_basic.2 ⟨hg, le_rfl⟩

/-- Basic sets shrink as the finite set grows. -/
theorem basic_anti {g : WithBot Index} {i : Index} {F F' : Finset ℕ} (h : F ⊆ F') :
    basic g i F' ⊆ basic g i F := by
  intro x hx
  cases x with
  | nat n =>
    simp only [nat_mem_basic] at hx ⊢
    exact ⟨hx.1, hx.2.1, fun hn ↦ hx.2.2 (h hn)⟩
  | index j => simpa using hx

/-- A basic set at `j` with a larger lower bound is, after removing finitely many natural
numbers, contained in a basic set at `i ≥ j`. -/
theorem exists_basic_subset {g g' : WithBot Index} {i j : Index} (hg : g ≤ g') (hji : j ≤ i)
    (F : Finset ℕ) : ∃ F' : Finset ℕ, F ⊆ F' ∧ basic g' j F' ⊆ basic g i F := by
  have hfin : ((cotower j \ cotower i) ∪ (lowCotower g \ lowCotower g')).Finite :=
    (cotower_almostSubset hji).union (lowCotower_almostSubset hg)
  refine ⟨F ∪ hfin.toFinset, Finset.subset_union_left, fun x hx ↦ ?_⟩
  cases x with
  | nat n =>
    simp only [nat_mem_basic, Finset.mem_union, Set.Finite.mem_toFinset, mem_union, Set.mem_sdiff,
      not_or, not_and, not_not] at hx ⊢
    obtain ⟨hj, hg', hF, h1, h2⟩ := hx
    exact ⟨h1 hj, fun h ↦ hg' (h2 h), hF⟩
  | index k =>
    simp only [index_mem_basic] at hx ⊢
    exact ⟨hg.trans_lt hx.1, hx.2.trans hji⟩

/-! ### The topology -/

/-- The neighbourhood filters of the Franklin–Rajagopalan space: natural numbers are isolated, and
the basic sets `basic g i F` with `g < i` generate the neighbourhoods of `index i`. -/
def nhdsFilter : FranklinRajagopalan → Filter FranklinRajagopalan
  | Sum.inl n => pure (nat n)
  | Sum.inr i => ⨅ (p : WithBot Index × Finset ℕ) (_ : p.1 < i), 𝓟 (basic p.1 i p.2)

/-- The basic sets `basic g i F` with `g < i` are a basis of `nhdsFilter (index i)`. -/
theorem hasBasis_nhdsFilter_index (i : Index) :
    (nhdsFilter (index i)).HasBasis (fun p : WithBot Index × Finset ℕ ↦ p.1 < i)
      fun p ↦ basic p.1 i p.2 := by
  refine hasBasis_biInf_principal' (fun p hp q hq ↦ ?_) ⟨(⊥, ∅), WithBot.bot_lt_coe i⟩
  obtain ⟨F₁, -, h₁⟩ := exists_basic_subset (le_max_left p.1 q.1) le_rfl p.2 (i := i)
  obtain ⟨F₂, -, h₂⟩ := exists_basic_subset (le_max_right p.1 q.1) le_rfl q.2 (i := i)
  exact ⟨(max p.1 q.1, F₁ ∪ F₂), max_lt hp hq,
    (basic_anti Finset.subset_union_left).trans h₁, (basic_anti Finset.subset_union_right).trans h₂⟩

/-- A basic set is in the neighbourhood filter of each of its points. -/
theorem basic_mem_nhdsFilter {g : WithBot Index} {i : Index} {F : Finset ℕ}
    {x : FranklinRajagopalan} (hx : x ∈ basic g i F) : basic g i F ∈ nhdsFilter x := by
  cases x with
  | nat n => exact mem_pure.2 hx
  | index j =>
    rw [index_mem_basic] at hx
    obtain ⟨F', -, hF'⟩ := exists_basic_subset le_rfl hx.2 F (g := g)
    exact mem_of_superset ((hasBasis_nhdsFilter_index j).mem_of_mem (i := (g, F')) hx.1) hF'

/-- The Franklin–Rajagopalan topology, given by its neighbourhood filters. -/
instance instTopologicalSpace : TopologicalSpace FranklinRajagopalan := .mkOfNhds nhdsFilter

/-- The neighbourhood filters of the space are the filters `nhdsFilter x`. -/
theorem nhds_eq_nhdsFilter (x : FranklinRajagopalan) : 𝓝 x = nhdsFilter x := by
  refine TopologicalSpace.nhds_mkOfNhds _ _ (fun x ↦ ?_) fun x s hs ↦ ?_
  · cases x with
    | nat n => exact le_rfl
    | index i =>
      exact pure_le_iff.2 fun s hs ↦ by
        obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_index i).mem_iff.1 hs
        exact hps (index_mem_basic_self hp _)
  · cases x with
    | nat n => exact eventually_pure.2 hs
    | index i =>
      obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_index i).mem_iff.1 hs
      filter_upwards [(hasBasis_nhdsFilter_index i).mem_of_mem hp] with y hy
      exact mem_of_superset (basic_mem_nhdsFilter hy) hps

/-- A natural number is an isolated point. -/
theorem nhds_nat (n : ℕ) : 𝓝 (nat n) = pure (nat n) :=
  nhds_eq_nhdsFilter (nat n)

/-- The basic sets `basic g i F` with `g < i` form a basis of the neighbourhoods of `index i`. -/
theorem hasBasis_nhds_index (i : Index) :
    (𝓝 (index i)).HasBasis (fun p : WithBot Index × Finset ℕ ↦ p.1 < i)
      fun p ↦ basic p.1 i p.2 := by
  rw [nhds_eq_nhdsFilter]
  exact hasBasis_nhdsFilter_index i

/-- A basic set `basic g i F` with `g < i` is a neighbourhood of `index i`. -/
theorem basic_mem_nhds {g : WithBot Index} {i : Index} (hg : g < i) (F : Finset ℕ) :
    basic g i F ∈ 𝓝 (index i) :=
  (hasBasis_nhds_index i).mem_of_mem (i := (g, F)) hg

/-- Every basic set is open. -/
theorem isOpen_basic (g : WithBot Index) (i : Index) (F : Finset ℕ) : IsOpen (basic g i F) :=
  isOpen_iff_mem_nhds.2 fun x hx ↦ by
    rw [nhds_eq_nhdsFilter]
    exact basic_mem_nhdsFilter hx

/-- A natural number is an isolated point. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen {nat n} :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.2 (nhds_nat n)

/-- Every set of natural numbers is open. -/
theorem isOpen_image_nat (S : Set ℕ) : IsOpen (nat '' S) := by
  rw [← biUnion_of_singleton S, image_iUnion₂]
  simpa using isOpen_biUnion fun n _ ↦ isOpen_singleton_nat n

/-- The set of natural numbers is open. -/
theorem isOpen_range_nat : IsOpen (range nat) := by
  simpa using isOpen_image_nat univ

/-- The set of indices is closed. -/
theorem isClosed_range_index : IsClosed (range index) := by
  refine isOpen_compl_iff.1 ?_
  convert isOpen_range_nat using 1
  ext x
  cases x with
  | nat n => simp
  | index i => simp

/-- A natural number lies in the image of a set of natural numbers iff it lies in the set. -/
theorem nat_mem_image_nat {S : Set ℕ} {n : ℕ} : nat n ∈ nat '' S ↔ n ∈ S :=
  nat_injective.mem_set_image

/-- An index is never in the image of a set of natural numbers. -/
theorem index_notMem_image_nat {S : Set ℕ} {i : Index} : index i ∉ nat '' S := by
  rintro ⟨n, -, h⟩
  exact nat_ne_index n i h

/-! ### Separation -/

/-- Two distinct points have disjoint open neighbourhoods. -/
theorem exists_isOpen_disjoint {x y : FranklinRajagopalan} (hxy : x ≠ y) :
    ∃ u v : Set FranklinRajagopalan, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v := by
  have hnat (m : ℕ) (j : Index) : ∃ u v : Set FranklinRajagopalan, IsOpen u ∧ IsOpen v ∧
      nat m ∈ u ∧ index j ∈ v ∧ Disjoint u v :=
    ⟨{nat m}, basic ⊥ j {m}, isOpen_singleton_nat m, isOpen_basic _ _ _, rfl,
      index_mem_basic_self (WithBot.bot_lt_coe j) _, by simp⟩
  have hidx {i j : Index} (h : i < j) : ∃ u v : Set FranklinRajagopalan, IsOpen u ∧ IsOpen v ∧
      index i ∈ u ∧ index j ∈ v ∧ Disjoint u v := by
    refine ⟨basic ⊥ i ∅, basic i j ∅, isOpen_basic _ _ _, isOpen_basic _ _ _,
      index_mem_basic_self (WithBot.bot_lt_coe i) _,
      index_mem_basic_self (WithBot.coe_lt_coe.2 h) _, Set.disjoint_left.2 fun x hx hx' ↦ ?_⟩
    cases x with
    | nat n =>
      simp only [nat_mem_basic, lowCotower_coe] at hx hx'
      exact hx'.2.1 hx.1
    | index k =>
      simp only [index_mem_basic, WithBot.coe_lt_coe] at hx hx'
      exact (hx'.1.trans_le hx.2).false
  have symm {x y : FranklinRajagopalan} (h : ∃ u v : Set FranklinRajagopalan, IsOpen u ∧
      IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v) :
      ∃ u v : Set FranklinRajagopalan, IsOpen u ∧ IsOpen v ∧ y ∈ u ∧ x ∈ v ∧ Disjoint u v := by
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := h
    exact ⟨v, u, hv, hu, hyv, hxu, huv.symm⟩
  cases x with
  | nat m =>
    cases y with
    | nat n =>
      exact ⟨{nat m}, {nat n}, isOpen_singleton_nat m, isOpen_singleton_nat n, rfl, rfl,
        Set.disjoint_singleton.2 hxy⟩
    | index j => exact hnat m j
  | index i =>
    cases y with
    | nat n => exact symm (hnat n i)
    | index j =>
      rcases lt_or_gt_of_ne fun h ↦ hxy (congrArg index h) with h | h
      · exact hidx h
      · exact symm (hidx h)

/-- The Franklin–Rajagopalan space is Hausdorff. -/
instance instT2Space : T2Space FranklinRajagopalan :=
  ⟨fun _ _ h ↦ exists_isOpen_disjoint h⟩

/-! ### Density of the natural numbers -/

/-- For `g < i`, infinitely many natural numbers lie in `cotower i` but not in `lowCotower g`. -/
theorem infinite_cotower_sdiff_lowCotower {g : WithBot Index} {i : Index} (hg : g < i) :
    (cotower i \ lowCotower g).Infinite := by
  induction g with
  | bot => simpa using infinite_cotower i
  | coe γ => simpa using infinite_cotower_sdiff (WithBot.coe_lt_coe.1 hg)

/-- Every basic neighbourhood of an index contains a natural number. -/
theorem exists_nat_mem_basic {g : WithBot Index} {i : Index} (hg : g < i) (F : Finset ℕ) :
    ∃ n, nat n ∈ basic g i F := by
  obtain ⟨n, hn⟩ := ((infinite_cotower_sdiff_lowCotower hg).sdiff F.finite_toSet).nonempty
  exact ⟨n, nat_mem_basic.2 ⟨hn.1.1, hn.1.2, hn.2⟩⟩

/-- The natural numbers are dense. -/
theorem dense_range_nat : Dense (range nat) := by
  refine dense_iff_inter_open.2 fun s hs ⟨x, hx⟩ ↦ ?_
  cases x with
  | nat n => exact ⟨nat n, hx, n, rfl⟩
  | index i =>
    obtain ⟨p, hp, hps⟩ := (hasBasis_nhds_index i).mem_iff.1 (hs.mem_nhds hx)
    obtain ⟨n, hn⟩ := exists_nat_mem_basic hp p.2
    exact ⟨nat n, hps hn, n, rfl⟩

/-- The Franklin–Rajagopalan space is separable: the natural numbers are a countable dense
set. -/
instance instSeparableSpace : TopologicalSpace.SeparableSpace FranklinRajagopalan :=
  ⟨⟨_, countable_range nat, dense_range_nat⟩⟩

/-- The natural numbers form a discrete subspace. -/
theorem isDiscrete_range_nat : IsDiscrete (range nat) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun _ ⟨n, hn⟩ ↦
    ⟨{nat n}, isOpen_singleton_nat n, by subst hn; simp⟩

/-- The natural numbers form an open, dense, discrete subspace. -/
theorem isOpen_dense_isDiscrete_range_nat :
    IsOpen (range nat) ∧ Dense (range nat) ∧ IsDiscrete (range nat) :=
  ⟨isOpen_range_nat, dense_range_nat, isDiscrete_range_nat⟩

/-! ### Compactness of the basic sets -/

/-- The basic set `basic ⊥ i ∅`: the indices `j ≤ i` and the natural numbers in `cotower i`. -/
def downSet (i : Index) : Set FranklinRajagopalan := basic ⊥ i ∅

/-- Membership of an index in `downSet i`. -/
@[simp]
theorem index_mem_downSet {i j : Index} : index j ∈ downSet i ↔ j ≤ i := by
  simp [downSet]

/-- Membership of a natural number in `downSet i`. -/
@[simp]
theorem nat_mem_downSet {i : Index} {n : ℕ} : nat n ∈ downSet i ↔ n ∈ cotower i := by
  simp [downSet]

/-- `index i` lies in `downSet i`. -/
theorem index_mem_downSet_self (i : Index) : index i ∈ downSet i :=
  index_mem_downSet.2 le_rfl

/-- `downSet i` is open. -/
theorem isOpen_downSet (i : Index) : IsOpen (downSet i) :=
  isOpen_basic _ _ _

/-- `downSet i` is a neighbourhood of `index i`. -/
theorem downSet_mem_nhds (i : Index) : downSet i ∈ 𝓝 (index i) :=
  basic_mem_nhds (WithBot.bot_lt_coe i) ∅

/-- A basic set with no lower bound is `downSet i` with finitely many natural numbers removed. -/
theorem basic_bot_eq (i : Index) (F : Finset ℕ) : basic ⊥ i F = downSet i \ nat '' F := by
  ext x
  cases x with
  | nat n => simp
  | index j => simp

/-- A basic set with lower bound `γ` is `downSet i` with `downSet γ` and finitely many natural
numbers removed. -/
theorem basic_coe_eq (γ i : Index) (F : Finset ℕ) :
    basic γ i F = downSet i \ (downSet γ ∪ nat '' F) := by
  ext x
  cases x with
  | nat n => simp
  | index j => simp [and_comm]

/-- A basic set lies in the corresponding `downSet`. -/
theorem basic_subset_downSet (g : WithBot Index) (i : Index) (F : Finset ℕ) :
    basic g i F ⊆ downSet i := by
  intro x hx
  cases x with
  | nat n => simp_all
  | index j => simp_all

/-- The inductive step for the compactness of `downSet i`: given a basic neighbourhood of
`index i`, the rest of `downSet i` is covered by a compact subset of `downSet i`, provided the
`downSet γ` for `γ < i` are compact. -/
theorem exists_isCompact_subset_downSet {i : Index} (IH : ∀ γ < i, IsCompact (downSet γ))
    {g : WithBot Index} (hg : g < i) (F : Finset ℕ) :
    ∃ L ⊆ downSet i, IsCompact L ∧ downSet i ⊆ basic g i F ∪ L := by
  have hfin : IsCompact (nat '' (↑F ∩ cotower i)) :=
    ((F.finite_toSet.inter_of_left _).image nat).isCompact
  have hfin' : nat '' (↑F ∩ cotower i) ⊆ downSet i := by
    rintro _ ⟨n, hn, rfl⟩
    exact nat_mem_downSet.2 hn.2
  induction g with
  | bot =>
    refine ⟨_, hfin', hfin, fun x hx ↦ ?_⟩
    cases x with
    | nat n =>
      rw [nat_mem_downSet] at hx
      by_cases hn : n ∈ F
      · exact Or.inr (by simp [hn, hx])
      · exact Or.inl (by simp [hn, hx])
    | index j =>
      exact Or.inl (index_mem_basic.2 ⟨WithBot.bot_lt_coe j, index_mem_downSet.1 hx⟩)
  | coe γ =>
    have hγ : γ < i := WithBot.coe_lt_coe.1 hg
    refine ⟨(downSet γ \ nat '' (cotower i)ᶜ) ∪ nat '' (↑F ∩ cotower i), union_subset ?_ hfin',
      ((IH γ hγ).diff (isOpen_image_nat _)).union hfin, fun x hx ↦ ?_⟩
    · intro x hx
      cases x with
      | nat n => simpa using hx.2
      | index j => exact index_mem_downSet.2 ((index_mem_downSet.1 hx.1).trans hγ.le)
    · cases x with
      | nat n =>
        rw [nat_mem_downSet] at hx
        by_cases hnγ : n ∈ cotower γ
        · exact Or.inr (Or.inl (by simp [hnγ, hx]))
        by_cases hn : n ∈ F
        · exact Or.inr (Or.inr (by simp [hn, hx]))
        · exact Or.inl (by simp [hn, hx, hnγ])
      | index j =>
        rw [index_mem_downSet] at hx
        rcases lt_or_ge γ j with h | h
        · exact Or.inl (index_mem_basic.2 ⟨WithBot.coe_lt_coe.2 h, hx⟩)
        · exact Or.inr (Or.inl ⟨index_mem_downSet.2 h, index_notMem_image_nat⟩)

/-- Each `downSet i` is compact, by well-founded induction on `i`. -/
theorem isCompact_downSet (i : Index) : IsCompact (downSet i) := by
  refine WellFoundedLT.induction (motive := fun i ↦ IsCompact (downSet i)) i fun i IH ↦ ?_
  refine isCompact_of_finite_subcover fun U hUo hU ↦ ?_
  obtain ⟨k, hk⟩ := mem_iUnion.1 (hU (index_mem_downSet_self i))
  obtain ⟨p, hp, hpU⟩ := (hasBasis_nhds_index i).mem_iff.1 ((hUo k).mem_nhds hk)
  obtain ⟨L, hLi, hL, hiL⟩ := exists_isCompact_subset_downSet IH hp p.2
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover U hUo (hLi.trans hU)
  classical
  refine ⟨insert k t, fun x hx ↦ ?_⟩
  rcases hiL hx with h | h
  · exact mem_biUnion (Finset.mem_insert_self k t) (hpU h)
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht h)
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

/-- Every basic set is compact. -/
theorem isCompact_basic (g : WithBot Index) (i : Index) (F : Finset ℕ) :
    IsCompact (basic g i F) := by
  induction g with
  | bot =>
    rw [basic_bot_eq]
    exact (isCompact_downSet i).diff (isOpen_image_nat _)
  | coe γ =>
    rw [basic_coe_eq]
    exact (isCompact_downSet i).diff ((isOpen_downSet γ).union (isOpen_image_nat _))

/-- Every basic set is clopen. -/
theorem isClopen_basic (g : WithBot Index) (i : Index) (F : Finset ℕ) :
    IsClopen (basic g i F) :=
  ⟨(isCompact_basic g i F).isClosed, isOpen_basic g i F⟩

/-- Every basic set is compact, open and closed. -/
theorem isCompact_and_isClopen_basic (g : WithBot Index) (i : Index) (F : Finset ℕ) :
    IsCompact (basic g i F) ∧ IsClopen (basic g i F) :=
  ⟨isCompact_basic g i F, isClopen_basic g i F⟩

/-- The Franklin–Rajagopalan space is locally compact: every point has a neighbourhood basis of
compact open sets. -/
instance instLocallyCompactSpace : LocallyCompactSpace FranklinRajagopalan := by
  refine ⟨fun x s hs ↦ ?_⟩
  cases x with
  | nat n =>
    exact ⟨{nat n}, (isOpen_singleton_nat n).mem_nhds rfl,
      singleton_subset_iff.2 (mem_of_mem_nhds hs), isCompact_singleton⟩
  | index i =>
    obtain ⟨p, hp, hps⟩ := (hasBasis_nhds_index i).mem_iff.1 hs
    exact ⟨_, basic_mem_nhds hp p.2, hps, isCompact_basic _ _ _⟩

/-- The Franklin–Rajagopalan space is weakly locally compact. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace FranklinRajagopalan :=
  inferInstance

/-- The Franklin–Rajagopalan space is totally separated: two distinct points are separated by a
clopen set. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace FranklinRajagopalan := by
  have hdown (i : Index) : IsClopen (downSet i) := isClopen_basic _ _ _
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  cases x with
  | nat m =>
    exact ⟨{nat m}, ⟨isClosed_singleton, isOpen_singleton_nat m⟩, rfl, fun h ↦ hxy h.symm⟩
  | index i =>
    cases y with
    | nat n =>
      exact ⟨{nat n}ᶜ, ⟨(isOpen_singleton_nat n).isClosed_compl, isClosed_singleton.isOpen_compl⟩,
        by simp, by simp⟩
    | index j =>
      rcases le_or_gt i j with h | h
      · have h' : i < j := h.lt_of_ne fun h ↦ hxy (congrArg index h)
        exact ⟨downSet i, hdown i, index_mem_downSet_self i, by simpa using h'⟩
      · exact ⟨(downSet j)ᶜ, (hdown j).compl, by simpa using h, by simp⟩

/-! ### Noncompactness -/

/-- The set of indices is closed but not compact. -/
theorem not_isCompact_range_index : ¬IsCompact (range index) := by
  intro h
  obtain ⟨t, ht⟩ := h.elim_finite_subcover downSet isOpen_downSet
    (by rintro _ ⟨i, rfl⟩; exact mem_iUnion.2 ⟨i, index_mem_downSet_self i⟩)
  obtain ⟨j, hj⟩ := exists_forall_lt_of_countable_towerLength t.countable_toSet
  obtain ⟨i, hi, hji⟩ := mem_iUnion₂.1 (ht ⟨j, rfl⟩)
  exact (hj i hi).not_ge (index_mem_downSet.1 hji)

/-- The Franklin–Rajagopalan space is not compact: the indices form a closed set, covered by the
open sets `downSet i` with no finite subcover. -/
theorem not_compactSpace : ¬CompactSpace FranklinRajagopalan := fun _ ↦
  not_isCompact_range_index isClosed_range_index.isCompact

/-! ### Sequential compactness -/

/-- **Van Douwen's argument.** A sequence of natural numbers taking each value only finitely
often has a subsequence converging to an index: the least index `i` such that infinitely many
terms lie in `cotower i`. -/
theorem exists_tendsto_nat {v : ℕ → ℕ} (hv : ∀ m, {k | v k = m}.Finite) :
    ∃ i, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun k ↦ nat (v (φ k))) atTop (𝓝 (index i)) := by
  have hpre {S : Set ℕ} (hS : S.Finite) : (v ⁻¹' S).Finite :=
    (hS.biUnion fun m _ ↦ hv m).subset fun k hk ↦ mem_biUnion (x := v k) hk rfl
  have hrange : (range v).Infinite := fun h ↦ infinite_univ (by simpa using hpre h)
  obtain ⟨i₀, hi₀⟩ := exists_infinite_inter_cotower hrange
  have hne : {i | (v ⁻¹' cotower i).Infinite}.Nonempty := by
    refine ⟨i₀, fun h ↦ hi₀ ((h.image v).subset ?_)⟩
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, hk, rfl⟩
  set M := wellFounded_lt.min _ hne
  have hM : (v ⁻¹' cotower M).Infinite := wellFounded_lt.min_mem _ hne
  have hlow {g : WithBot Index} (hg : g < M) : (v ⁻¹' lowCotower g).Finite := by
    induction g with
    | bot => simp
    | coe γ =>
      rw [lowCotower_coe]
      by_contra h
      exact wellFounded_lt.not_lt_min _ (x := γ) h (WithBot.coe_lt_coe.1 hg)
  obtain ⟨φ, hφ, hφM⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hM)
  refine ⟨M, φ, hφ, (hasBasis_nhds_index M).tendsto_right_iff.2 fun p hp ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  refine (((hlow hp).union (hpre p.2.finite_toSet)).preimage hφ.injective.injOn).subset
    fun k hk ↦ ?_
  simp only [mem_ofPred_eq, nat_mem_basic, not_and_or, not_not] at hk
  rcases hk with hk | hk | hk
  · exact absurd (hφM k) hk
  · exact Or.inl hk
  · exact Or.inr hk

/-- A sequence of indices has a subsequence converging to an index: a monotone subsequence
converges to its supremum, which exists since countable sets of indices are bounded. -/
theorem exists_tendsto_index (w : ℕ → Index) :
    ∃ i, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun k ↦ index (w (φ k))) atTop (𝓝 (index i)) := by
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· ≤ ·) w
  · have hmono : Monotone (w ∘ g) := by
      refine monotone_nat_of_le_succ fun n ↦ hg n (n + 1) n.lt_succ_self
    obtain ⟨b, hb⟩ := exists_forall_lt_of_countable_towerLength (countable_range (w ∘ g))
    have hne : (upperBounds (range (w ∘ g))).Nonempty := ⟨b, fun _ hj ↦ (hb _ hj).le⟩
    set i := wellFounded_lt.min _ hne
    have hi : i ∈ upperBounds (range (w ∘ g)) := wellFounded_lt.min_mem _ hne
    refine ⟨i, g, g.strictMono, (hasBasis_nhds_index i).tendsto_right_iff.2 fun p hp ↦ ?_⟩
    have hle (k : ℕ) : w (g k) ≤ i := hi ⟨k, rfl⟩
    induction hq : p.1 with
    | bot => exact .of_forall fun k ↦ by simp [hle k]
    | coe γ =>
      rw [hq] at hp
      have hγ : γ ∉ upperBounds (range (w ∘ g)) :=
        fun h ↦ wellFounded_lt.not_lt_min _ h (WithBot.coe_lt_coe.1 hp)
      simp only [mem_upperBounds, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
        Function.comp_apply, not_forall, not_le] at hγ
      obtain ⟨k₀, hk₀⟩ := hγ
      filter_upwards [eventually_ge_atTop k₀] with k hk
      rw [index_mem_basic, WithBot.coe_lt_coe]
      exact ⟨hk₀.trans_le (hmono hk), hle k⟩
  · exfalso
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := wellFounded_lt.has_min (range (w ∘ g)) ⟨_, mem_range_self 0⟩
    exact hk _ ⟨k + 1, rfl⟩ (not_le.1 (hg k (k + 1) k.lt_succ_self))

/-- The Franklin–Rajagopalan space is sequentially compact. -/
instance instSeqCompactSpace : SeqCompactSpace FranklinRajagopalan := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hnat : ∃ᶠ n in atTop, ∃ m, u n = nat m
  · obtain ⟨φ₁, hφ₁, hu⟩ := extraction_of_frequently_atTop hnat
    choose v hv using hu
    by_cases hrep : ∃ m, {k | v k = m}.Infinite
    · obtain ⟨m, hm⟩ := hrep
      obtain ⟨φ₂, hφ₂, hvm⟩ :=
        extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hm)
      refine ⟨nat m, mem_univ _, φ₁ ∘ φ₂, hφ₁.comp hφ₂, tendsto_const_nhds.congr fun k ↦ ?_⟩
      simp [hv, hvm]
    · push Not at hrep
      obtain ⟨i, φ₂, hφ₂, ht⟩ := exists_tendsto_nat hrep
      exact ⟨index i, mem_univ _, φ₁ ∘ φ₂, hφ₁.comp hφ₂, ht.congr fun k ↦ by simp [hv]⟩
  · have hidx : ∀ᶠ n in atTop, ∃ i, u n = index i := (not_frequently.1 hnat).mono fun n hn ↦ by
      cases h : u n with
      | nat m => exact absurd ⟨m, h⟩ hn
      | index i => exact ⟨i, rfl⟩
    obtain ⟨φ₁, hφ₁, hu⟩ := extraction_of_eventually_atTop hidx
    choose w hw using hu
    obtain ⟨i, φ₂, hφ₂, ht⟩ := exists_tendsto_index w
    exact ⟨index i, mem_univ _, φ₁ ∘ φ₂, hφ₁.comp hφ₂, ht.congr fun k ↦ by simp [hw]⟩

/-- The Franklin–Rajagopalan space is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace FranklinRajagopalan :=
  inferInstance

/-! ### First countability: `𝔱 = ℵ₁` -/

/-- **If `𝔱 = ℵ₁`, the Franklin–Rajagopalan space is first countable**: every proper initial
segment of the indices is countable, so the basic neighbourhoods of each index are countably
many. -/
theorem firstCountableTopology_of_towerNumber_eq (h : 𝔱 = Cardinal.aleph 1) :
    FirstCountableTopology FranklinRajagopalan := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n =>
    rw [nhds_nat]
    infer_instance
  | index i =>
    have hc : (Iio (i : WithBot Index)).Countable := by
      refine (((countable_Iio_of_towerNumber_eq h i).image ((↑) : Index → WithBot Index)).insert
        ⊥).mono fun g hg ↦ ?_
      induction g with
      | bot => exact mem_insert _ _
      | coe γ => exact mem_insert_of_mem _ ⟨γ, WithBot.coe_lt_coe.1 hg, rfl⟩
    have hb : (𝓝 (index i)).HasCountableBasis (fun p : WithBot Index × Finset ℕ ↦ p.1 < i)
        fun p ↦ basic p.1 i p.2 :=
      ⟨hasBasis_nhds_index i, (hc.prod countable_univ).mono fun p (hp : p.1 < i) ↦
        (⟨hp, mem_univ _⟩ : p ∈ Iio (i : WithBot Index) ×ˢ univ)⟩
    exact hb.isCountablyGenerated

/-- **If `𝔱 ≠ ℵ₁`, the Franklin–Rajagopalan space is not first countable**: the index `ω₁` has
no countable neighbourhood basis. Countably many basic neighbourhoods of it have lower bounds
below some `β < ω₁`, and the basic neighbourhood with lower bound `β` contains none of them, since
each contains `β`. -/
theorem not_firstCountableTopology_of_towerNumber_ne (h : 𝔱 ≠ Cardinal.aleph 1) :
    ¬FirstCountableTopology FranklinRajagopalan := by
  intro hfc
  obtain ⟨i, hi, -⟩ := exists_not_countable_Iio_of_towerNumber_ne h
  obtain ⟨x, hx⟩ := (𝓝 (index i)).exists_antitone_basis
  choose p hp hpx using fun n ↦ (hasBasis_nhds_index i).mem_iff.1 (hx.mem n)
  have hc (n : ℕ) : ∃ c < ω₁, ∀ γ : Index, (p n).1 = γ → towerOrd γ ≤ c := by
    induction hq : (p n).1 with
    | bot => exact ⟨0, lt_of_le_of_lt zero_le Ordinal.omega0_lt_omega_one, by simp⟩
    | coe γ =>
      refine ⟨towerOrd γ, ?_, fun δ hδ ↦ by rw [WithBot.coe_inj.1 hδ]⟩
      have := hp n
      rw [hq, WithBot.coe_lt_coe] at this
      exact hi ▸ towerOrd_lt_towerOrd.2 this
  choose c hcω hcγ using hc
  set b := succ (⨆ n, c n)
  have hb : b < ω₁ := (Cardinal.isSuccLimit_omega 1).succ_lt (Ordinal.iSup_lt_omega_one hcω)
  set β : Index := Ordinal.ToType.mk ⟨b, hb.trans (hi ▸ towerOrd_lt_towerLength i)⟩
  have hβ : towerOrd β = b := towerOrd_mk _
  have hβi : β < i := towerOrd_lt_towerOrd.1 (by rw [hβ, hi]; exact hb)
  have hpβ (n : ℕ) : (p n).1 < β := by
    induction hq : (p n).1 with
    | bot => exact WithBot.bot_lt_coe β
    | coe γ =>
      refine WithBot.coe_lt_coe.2 (towerOrd_lt_towerOrd.1 ?_)
      rw [hβ]
      exact ((hcγ n γ hq).trans (Ordinal.le_iSup c n)).trans_lt (lt_succ _)
  obtain ⟨n, -, hn⟩ := hx.toHasBasis.mem_iff.1 (basic_mem_nhds (WithBot.coe_lt_coe.2 hβi) ∅)
  have hmem := index_mem_basic.1 (hn (hpx n (index_mem_basic.2 ⟨hpβ n, hβi.le⟩)))
  exact lt_irrefl _ hmem.1

/-! ### The indices as a subspace -/

/-- The indices `j` with `g < j ≤ i` are the indices in `basic g i F`. -/
theorem preimage_index_basic (g : WithBot Index) (i : Index) (F : Finset ℕ) :
    index ⁻¹' basic g i F = {j : Index | g < j ∧ j ≤ i} := by
  ext j
  simp

/-- **The indices form a closed copy of the well order `𝔱`**: for the order topology on the
indices (`Preorder.topology`), `index` is a closed embedding. -/
theorem isClosedEmbedding_index :
    letI := Preorder.topology Index
    IsClosedEmbedding index := by
  let := Preorder.topology Index
  have : OrderTopology Index := ⟨rfl⟩
  refine ⟨⟨isInducing_iff_nhds.2 fun i ↦ Filter.ext fun s ↦ ?_, index_injective⟩,
    isClosed_range_index⟩
  rw [((hasBasis_nhds_index i).comap index).mem_iff]
  simp only [preimage_index_basic]
  constructor
  · intro hs
    by_cases hl : ∃ l, l < i
    · obtain ⟨l, u, ⟨hli, hiu⟩, hlu⟩ :=
        (mem_nhds_iff_exists_Ioo_subset' hl (exists_gt i)).1 hs
      exact ⟨(l, ∅), WithBot.coe_lt_coe.2 hli, fun j hj ↦
        hlu ⟨WithBot.coe_lt_coe.1 hj.1, hj.2.trans_lt hiu⟩⟩
    · push Not at hl
      refine ⟨(⊥, ∅), WithBot.bot_lt_coe i, fun j hj ↦ ?_⟩
      rw [le_antisymm hj.2 (hl j)]
      exact mem_of_mem_nhds hs
  · rintro ⟨p, hp, hps⟩
    refine mem_of_superset ?_ hps
    induction hq : p.1 with
    | bot =>
      refine mem_of_superset (isOpen_Iio.mem_nhds (lt_succ i)) fun j hj ↦ ?_
      exact ⟨WithBot.bot_lt_coe j, lt_succ_iff.1 hj⟩
    | coe γ =>
      rw [hq] at hp
      refine mem_of_superset (Ioo_mem_nhds (WithBot.coe_lt_coe.1 hp) (lt_succ i)) fun j hj ↦ ?_
      exact ⟨WithBot.coe_lt_coe.2 hj.1, lt_succ_iff.1 hj.2⟩

/-- Every countable set of indices has compact closure: it lies in some `downSet i`, which is
compact. -/
theorem isCompact_closure_image_index {s : Set Index} (hs : s.Countable) :
    IsCompact (closure (index '' s)) := by
  obtain ⟨i, hi⟩ := exists_forall_lt_of_countable_towerLength hs
  refine (isCompact_downSet i).of_isClosed_subset isClosed_closure
    (closure_minimal ?_ (isCompact_downSet i).isClosed)
  rintro _ ⟨j, hj, rfl⟩
  exact index_mem_downSet.2 (hi j hj).le

open Cardinal

/-! ### Increasing sequences of indices -/

/-- If each `S n` is a cofinal set of indices, there is a strictly increasing sequence with
`c n ∈ S n`. -/
theorem exists_strictMono_forall_mem {S : ℕ → Set Index} (h : ∀ n α, ∃ j ∈ S n, α < j) :
    ∃ c : ℕ → Index, StrictMono c ∧ ∀ n, c n ∈ S n := by
  choose f hfS hf using h
  obtain ⟨x₀⟩ := (inferInstance : Nonempty Index)
  let c : ℕ → Index := fun n ↦ Nat.rec (f 0 x₀) (fun n d ↦ f (n + 1) d) n
  refine ⟨c, strictMono_nat_of_lt_succ fun n ↦ hf (n + 1) (c n), fun n ↦ ?_⟩
  cases n <;> exact hfS _ _

/-- A strictly increasing sequence of indices converges to its supremum `s`, which is not a
successor. -/
theorem exists_tendsto_of_strictMono {c : ℕ → Index} (hc : StrictMono c) :
    ∃ s, (∀ k, s ≠ succ k) ∧ Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s)) := by
  obtain ⟨b, hb⟩ := exists_forall_lt_of_countable_towerLength (countable_range c)
  have hne : (upperBounds (range c)).Nonempty := ⟨b, fun _ hj ↦ (hb _ hj).le⟩
  set s := wellFounded_lt.min _ hne
  have hs : s ∈ upperBounds (range c) := wellFounded_lt.min_mem _ hne
  have hlt (n : ℕ) : c n < s := (hc n.lt_succ_self).trans_le (hs ⟨n + 1, rfl⟩)
  have hgt {g : Index} (hg : g < s) : ∃ n, g < c n := by
    have : g ∉ upperBounds (range c) := fun h ↦ wellFounded_lt.not_lt_min _ h hg
    simp only [mem_upperBounds, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
      not_forall, not_le] at this
    exact this
  refine ⟨s, fun k hk ↦ ?_, (hasBasis_nhds_index s).tendsto_right_iff.2 fun p hp ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hgt (hk ▸ lt_succ k)
    exact (hlt n).not_ge (hk ▸ succ_le_of_lt hn)
  · have : ∃ n₀, p.1 < c n₀ := by
      induction hq : p.1 with
      | bot => exact ⟨0, WithBot.bot_lt_coe _⟩
      | coe γ =>
        rw [hq] at hp
        obtain ⟨n, hn⟩ := hgt (WithBot.coe_lt_coe.1 hp)
        exact ⟨n, WithBot.coe_lt_coe.2 hn⟩
    obtain ⟨n₀, hn₀⟩ := this
    filter_upwards [eventually_ge_atTop n₀] with n hn
    exact index_mem_basic.2 ⟨hn₀.trans_le (WithBot.coe_le_coe.2 (hc.monotone hn)), (hlt n).le⟩

/-- If each `S n` is a cofinal set of indices, there is a strictly increasing sequence with
`c n ∈ S n`, converging to an index that is not a successor. -/
theorem exists_tendsto_of_forall_exists_gt {S : ℕ → Set Index} (h : ∀ n α, ∃ j ∈ S n, α < j) :
    ∃ c : ℕ → Index, (∀ n, c n ∈ S n) ∧ ∃ s, (∀ k, s ≠ succ k) ∧
      Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s)) := by
  obtain ⟨c, hc, hcS⟩ := exists_strictMono_forall_mem h
  exact ⟨c, hcS, exists_tendsto_of_strictMono hc⟩

/-- A basic neighbourhood of a successor index `succ k` contains no other index. -/
theorem eq_succ_of_index_mem_basic {k j : Index} {F : Finset ℕ}
    (h : index j ∈ basic k (succ k) F) : j = succ k := by
  rw [index_mem_basic, WithBot.coe_lt_coe] at h
  exact le_antisymm h.2 (succ_le_of_lt h.1)

/-! ### Normality -/

/-- A closed set whose indices are all at most `α` is compact: it lies in `downSet α` together
with finitely many natural numbers. -/
theorem isCompact_of_isClosed_of_forall_le {A : Set FranklinRajagopalan} (hA : IsClosed A)
    {α : Index} (h : ∀ j, index j ∈ A → j ≤ α) : IsCompact A := by
  set S := {n | nat n ∈ A ∧ n ∉ cotower α}
  have hS : S.Finite := by
    by_contra hS
    let v : ℕ → ℕ := fun k ↦ (Set.Infinite.natEmbedding S hS k : ℕ)
    have hvinj : Function.Injective v := fun a b hab ↦
      (Set.Infinite.natEmbedding S hS).injective (Subtype.ext hab)
    have hvS (k : ℕ) : v k ∈ S := (Set.Infinite.natEmbedding S hS k).property
    obtain ⟨i, φ, -, ht⟩ := exists_tendsto_nat (v := v) fun m ↦
      (finite_singleton m).preimage hvinj.injOn
    have hi : index i ∈ A := hA.mem_of_tendsto ht (.of_forall fun k ↦ (hvS _).1)
    obtain ⟨k, hk⟩ := (ht.eventually ((isOpen_downSet α).mem_nhds
      (index_mem_downSet.2 (h i hi)))).exists
    exact (hvS (φ k)).2 (nat_mem_downSet.1 hk)
  refine (isCompact_downSet α).union (hS.image nat).isCompact |>.of_isClosed_subset hA
    fun x hx ↦ ?_
  cases x with
  | nat n =>
    by_cases hn : n ∈ cotower α
    · exact Or.inl (nat_mem_downSet.2 hn)
    · exact Or.inr ⟨n, ⟨hx, hn⟩, rfl⟩
  | index j => exact Or.inl (index_mem_downSet.2 (h j hx))

/-- Of two disjoint closed sets, at least one has its indices bounded: otherwise indices chosen
alternately from the two, increasing, converge to an index lying in both. -/
theorem exists_forall_le_of_disjoint {A B : Set FranklinRajagopalan} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    (∃ α, ∀ j, index j ∈ A → j ≤ α) ∨ ∃ α, ∀ j, index j ∈ B → j ≤ α := by
  by_contra hcon
  simp only [not_or, not_exists, not_forall, not_le, exists_prop] at hcon
  obtain ⟨hA', hB'⟩ := hcon
  obtain ⟨c, hcS, s, -, ht⟩ := exists_tendsto_of_forall_exists_gt
    (S := fun n ↦ if Even n then index ⁻¹' A else index ⁻¹' B) fun n α ↦ by
      split_ifs
      · exact hA' α
      · exact hB' α
  have hmem (C : Set FranklinRajagopalan) (hC : IsClosed C) (f : ℕ → ℕ)
      (hf : Tendsto f atTop atTop) (hfC : ∀ k, index (c (f k)) ∈ C) : index s ∈ C :=
    hC.mem_of_tendsto (ht.comp hf) (.of_forall hfC)
  refine disjoint_left.1 hAB
    (hmem A hA (fun k ↦ 2 * k) (StrictMono.tendsto_atTop fun a b h ↦ by omega) fun k ↦ ?_)
    (hmem B hB (fun k ↦ 2 * k + 1) (StrictMono.tendsto_atTop fun a b h ↦ by omega) fun k ↦ ?_)
  · simpa [even_two_mul] using hcS (2 * k)
  · simpa [Nat.not_even_two_mul_add_one] using hcS (2 * k + 1)

/-- The Franklin–Rajagopalan space is regular, being locally compact and Hausdorff. -/
instance instRegularSpace : RegularSpace FranklinRajagopalan := inferInstance

/-- **The Franklin–Rajagopalan space is normal.** Of two disjoint closed sets one has bounded
indices, so is compact, and a compact set and a disjoint closed set in a regular space have
disjoint neighbourhoods. -/
instance instNormalSpace : NormalSpace FranklinRajagopalan where
  normal A B hA hB hAB := by
    rcases exists_forall_le_of_disjoint hA hB hAB with ⟨α, h⟩ | ⟨α, h⟩
    · exact SeparatedNhds.of_isCompact_isClosed (isCompact_of_isClosed_of_forall_le hA h) hB hAB
    · exact (SeparatedNhds.of_isCompact_isClosed (isCompact_of_isClosed_of_forall_le hB h) hA
        hAB.symm).symm

/-- The Franklin–Rajagopalan space is T₀. -/
example : T0Space FranklinRajagopalan := inferInstance

/-- The Franklin–Rajagopalan space is T₁. -/
example : T1Space FranklinRajagopalan := inferInstance

/-- The Franklin–Rajagopalan space is Urysohn. -/
instance instT25Space : T25Space FranklinRajagopalan := inferInstance

/-- The Franklin–Rajagopalan space is completely regular. -/
instance instCompletelyRegularSpace : CompletelyRegularSpace FranklinRajagopalan :=
  inferInstance

/-! ### Perfect normality -/

/-- **The Franklin–Rajagopalan space is not perfectly normal**: its indices form a closed copy of
the well order `𝔱`, in which countable sets are bounded, and such a well order is not perfectly
normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinRajagopalan := fun _ ↦ by
  let := Preorder.topology Index
  have : OrderTopology Index := ⟨rfl⟩
  exact not_perfectlyNormalSpace_of_bddAbove_of_countable
    (fun _ hs ↦ isTower_shiftedTower.bddAbove_of_countable hs)
    isClosedEmbedding_index.isInducing.perfectlyNormalSpace

/-! ### Complete normality -/

/-- The successor indices form a discrete subspace. -/
theorem discreteTopology_range_index_succ :
    DiscreteTopology (range fun k : Index ↦ index (succ k)) := by
  rw [← isDiscrete_iff_discreteTopology, isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨k, rfl⟩
  refine ⟨basic k (succ k) ∅, isOpen_basic _ _ _, subset_antisymm ?_ ?_⟩
  · rintro _ ⟨hx, j, rfl⟩
    simp only at hx ⊢
    rw [mem_singleton_iff, eq_succ_of_index_mem_basic hx]
  · rintro _ rfl
    exact ⟨index_mem_basic_self (WithBot.coe_lt_coe.2 (lt_succ k)) _, k, rfl⟩

/-- **If the Franklin–Rajagopalan space is completely normal, then `2 ^ 𝔱 ≤ 𝔠`.** The successor
indices form a discrete subspace of cardinality `𝔱` of a separable space. -/
theorem two_pow_towerNumber_le_continuum (h : CompletelyNormalSpace FranklinRajagopalan) :
    2 ^ 𝔱 ≤ 𝔠 := by
  have := discreteTopology_range_index_succ
  have hmk : #(range fun k : Index ↦ index (succ k)) = 𝔱 := by
    rw [mk_range_eq (fun k : Index ↦ index (succ k))
        (index_injective.comp (succ_strictMono (α := Index)).injective),
      mk_toType_towerLength]
  exact hmk ▸ two_pow_mk_le_continuum_of_completelyNormalSpace

/-- If `𝔠 < 2 ^ 𝔱`, the Franklin–Rajagopalan space is not completely normal. -/
theorem not_completelyNormalSpace_of_continuum_lt (h : 𝔠 < 2 ^ 𝔱) :
    ¬CompletelyNormalSpace FranklinRajagopalan := fun hcn ↦
  h.not_ge (two_pow_towerNumber_le_continuum hcn)

/-- If `𝔱 = 𝔠` (for instance under the continuum hypothesis, or Martin's axiom), the
Franklin–Rajagopalan space is not completely normal. -/
theorem not_completelyNormalSpace_of_towerNumber_eq_continuum (h : 𝔱 = 𝔠) :
    ¬CompletelyNormalSpace FranklinRajagopalan :=
  not_completelyNormalSpace_of_continuum_lt (h ▸ cantor 𝔱)

/-- Under the continuum hypothesis the Franklin–Rajagopalan space is not completely normal. -/
theorem not_completelyNormalSpace_of_continuum_eq_aleph_one (h : Cardinal.continuum.{0} = ℵ₁) :
    ¬CompletelyNormalSpace FranklinRajagopalan :=
  not_completelyNormalSpace_of_towerNumber_eq_continuum
    (le_antisymm towerNumber_le_continuum (h.le.trans aleph_one_le_towerNumber))

/-! ### Compact sets -/

/-- A compact set of the Franklin–Rajagopalan space has its indices bounded: they form a compact
set of the well order of indices, with its order topology. -/
theorem exists_forall_le_of_isCompact {K : Set FranklinRajagopalan} (hK : IsCompact K) :
    ∃ α, ∀ j, index j ∈ K → j ≤ α := by
  let := Preorder.topology Index
  have : OrderTopology Index := ⟨rfl⟩
  obtain ⟨α, hα⟩ := (isClosedEmbedding_index.isCompact_preimage hK).bddAbove
  exact ⟨α, fun j hj ↦ hα hj⟩

/-- The Franklin–Rajagopalan space is not σ-compact: otherwise it would be Lindelöf, and a
countably compact Lindelöf space is compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace FranklinRajagopalan := fun _ ↦
  not_compactSpace LindelofSpace.compactSpace

end FranklinRajagopalan

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Order
open scoped TopologyByExample

/-! ### The Franklin–Rajagopalan space -/

namespace FranklinRajagopalan

/-- **The Franklin–Rajagopalan space is scattered**: a set containing a natural number has it as
an isolated point, and a set of indices has its least index `i` isolated in it, since `downSet i`
contains no smaller index. -/
instance instScatteredSpace : ScatteredSpace FranklinRajagopalan := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hn : ∃ n, nat n ∈ s
  · obtain ⟨n, hn⟩ := hn
    exact ⟨nat n, hn, {nat n}, (isOpen_singleton_nat n).mem_nhds rfl, inter_subset_left⟩
  push Not at hn
  have hne : (index ⁻¹' s).Nonempty := by
    obtain ⟨x, hx⟩ := hs
    cases x with
    | nat n => exact absurd hx (hn n)
    | index i => exact ⟨i, hx⟩
  obtain ⟨i, his, hmin⟩ := wellFounded_lt.has_min _ hne
  refine ⟨index i, his, downSet i, downSet_mem_nhds i, ?_⟩
  rintro x ⟨hxd, hxs⟩
  cases x with
  | nat n => exact absurd hxs (hn n)
  | index j =>
    rw [le_antisymm (index_mem_downSet.1 hxd) (not_lt.1 (hmin j hxs))]
    rfl

end FranklinRajagopalan

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FranklinRajagopalanInitial
section _Consolidated_003

/-!
# The first `ω₁` levels of the Franklin–Rajagopalan space

The open subspace `FR₁` of the Franklin–Rajagopalan space `FR` consisting of the natural numbers
and the indices whose ordinal is countable. When `𝔱 = ℵ₁` it is the whole space; in general it is
a ZFC example of a separable, first countable, normal space that is not Lindelöf.

It is Hausdorff and locally compact (an open subspace of `FR`), separable (the natural numbers are
dense), and first countable in ZFC, since every index in it has countably many predecessors. Its
indices form a closed copy of `ω₁`, so it is neither Lindelöf nor perfectly normal.

*Normality.* An increasing sequence of indices below `ω₁` converges to its supremum, which is
again below `ω₁`; so of two disjoint closed sets one has its indices bounded by some `b < ω₁`. Such
a closed set `A` is the union of the compact set `A ∩ downSetOf b` and the set `A \ downSetOf b`,
which consists of natural numbers, hence is open, and is closed; a compact set together with a
disjoint clopen set has disjoint neighbourhoods from any disjoint closed set in a regular space.
(Unlike in `FR`, `A` itself need not be compact: when `𝔱 > ℵ₁` a pseudo-intersection of the first
`ω₁` members of the tower is an infinite closed discrete set of natural numbers.)

*Countable and sequential compactness* are independent of ZFC: if `𝔱 = ℵ₁` the space is `FR`,
which is sequentially compact; if `𝔱 > ℵ₁` the infinite closed discrete set above shows it is not
countably compact.

*Complete normality.* The successor indices form a discrete subspace of cardinality `ℵ₁` of a
separable space, so if the space is completely normal then `2 ^ ℵ₁ ≤ 𝔠`. It is completely normal
if `FR` is. Whether it is completely normal when `2 ^ ℵ₁ = 𝔠` is open here.

The sum `FR₁ ⊕ ℕ` with the discrete natural numbers has the same values except that it is not
countably (or sequentially) compact, in ZFC. The normality argument uses
`TopologyByExample.separatedNhds_union_of_isCompact_of_isClopen`
(`TopologyByExample.Theorems.Separation`).

## Main definitions

* `TopologyByExample.FranklinRajagopalanInitial`: the space, the subtype of
  `TopologyByExample.FranklinRajagopalan.initialSet`.
* `TopologyByExample.FranklinRajagopalan.initialIndex`: the index of a countable ordinal.
* `TopologyByExample.FranklinRajagopalanInitial.natPoint`,
  `TopologyByExample.FranklinRajagopalanInitial.indexPoint`: the points.
* `TopologyByExample.FranklinRajagopalanInitial.downSetOf`: the compact open sets
  `downSet (initialIndex x)`.

## Main statements

* `TopologyByExample.FranklinRajagopalan.isOpen_initialSet`,
  `TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff`: the subspace is open, and is the
  whole space exactly when `𝔱 = ℵ₁`.
* Instances: `LocallyCompactSpace`, `WeaklyLocallyCompactSpace`, `T2Space`, `SeparableSpace`,
  `FirstCountableTopology`, `NormalSpace`.
* `TopologyByExample.FranklinRajagopalanInitial.isClosedEmbedding_indexPoint`: the indices are a
  closed copy of `ω₁`.
* `TopologyByExample.FranklinRajagopalanInitial.not_lindelofSpace`,
  `TopologyByExample.FranklinRajagopalanInitial.not_compactSpace`,
  `TopologyByExample.FranklinRajagopalanInitial.not_perfectlyNormalSpace`.
* `TopologyByExample.FranklinRajagopalanInitial.countablyCompactSpace_iff`,
  `TopologyByExample.FranklinRajagopalanInitial.seqCompactSpace_iff`: countably and sequentially
  compact exactly when `𝔱 = ℵ₁`.
* `TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum`: if completely
  normal then `2 ^ ℵ₁ ≤ 𝔠`.
* `TopologyByExample.FranklinRajagopalanInitial.instZeroDimensionalSpace`: the space is
  zero-dimensional, a subspace of the zero-dimensional space `FR`.

The values of the sum `FR₁ ⊕ ℕ`
(`TopologyByExample.FranklinRajagopalanInitial.not_countablyCompactSpace_sum_nat` and its
neighbours) are in `TopologyByExample.Spaces.FranklinRajagopalanSums`.

## Tags

Franklin–Rajagopalan space, tower, normal, first countable, separable, not Lindelöf

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Order TopologicalSpace
open Cardinal hiding univ
open scoped TopologyByExample Ordinal

namespace TopologyByExample

namespace FranklinRajagopalan

/-! ### The indices below `ω₁` -/

/-- The index of the tower whose ordinal is the countable ordinal `x`. -/
def initialIndex (x : OmegaOne) : Index :=
  Ordinal.ToType.mk ⟨OmegaOne.toOrd x,
    (OmegaOne.toOrd_lt_omega_one x).trans_le omega_one_le_towerLength⟩

/-- The ordinal of `initialIndex x` is the ordinal of `x`. -/
@[simp]
theorem towerOrd_initialIndex (x : OmegaOne) : towerOrd (initialIndex x) = OmegaOne.toOrd x :=
  towerOrd_mk _

/-- The ordinal of `initialIndex x` is countable. -/
theorem towerOrd_initialIndex_lt (x : OmegaOne) : towerOrd (initialIndex x) < ω₁ := by
  simpa using OmegaOne.toOrd_lt_omega_one x

/-- `initialIndex` is strictly monotone. -/
theorem initialIndex_strictMono : StrictMono initialIndex := fun x y h ↦
  towerOrd_lt_towerOrd.1 (by simpa using OmegaOne.toOrd_lt_toOrd.2 h)

/-- `initialIndex` is injective. -/
theorem initialIndex_injective : Function.Injective initialIndex :=
  initialIndex_strictMono.injective

/-- `initialIndex` reflects and preserves `<`. -/
@[simp]
theorem initialIndex_lt_initialIndex {x y : OmegaOne} :
    initialIndex x < initialIndex y ↔ x < y :=
  initialIndex_strictMono.lt_iff_lt

/-- `initialIndex` reflects and preserves `≤`. -/
@[simp]
theorem initialIndex_le_initialIndex {x y : OmegaOne} :
    initialIndex x ≤ initialIndex y ↔ x ≤ y :=
  initialIndex_strictMono.le_iff_le

/-- Every index with a countable ordinal is `initialIndex x` for some `x`. -/
theorem exists_initialIndex_eq {i : Index} (hi : towerOrd i < ω₁) : ∃ x, initialIndex x = i :=
  ⟨OmegaOne.mk ⟨towerOrd i, hi⟩, towerOrd_injective (by simp)⟩

/-- The range of `initialIndex` is the set of indices with countable ordinal. -/
theorem range_initialIndex : range initialIndex = {i | towerOrd i < ω₁} := by
  ext i
  exact ⟨by rintro ⟨x, rfl⟩; exact towerOrd_initialIndex_lt x, exists_initialIndex_eq⟩

/-- An index with countable ordinal has countably many predecessors. -/
theorem countable_Iio_of_towerOrd_lt {i : Index} (hi : towerOrd i < ω₁) : (Iio i).Countable :=
  ((countable_Iio_of_lt_omega_one hi).preimage towerOrd_injective).mono
    fun _ hj ↦ towerOrd_lt_towerOrd.2 hj

/-- An index with countably many predecessors has a countable neighbourhood basis. -/
theorem isCountablyGenerated_nhds_index {i : Index} (hi : (Iio i).Countable) :
    (𝓝 (index i)).IsCountablyGenerated := by
  have hc : (Iio (i : WithBot Index)).Countable := by
    refine ((hi.image ((↑) : Index → WithBot Index)).insert ⊥).mono fun g hg ↦ ?_
    induction g with
    | bot => exact mem_insert _ _
    | coe γ => exact mem_insert_of_mem _ ⟨γ, WithBot.coe_lt_coe.1 hg, rfl⟩
  have hb : (𝓝 (index i)).HasCountableBasis (fun p : WithBot Index × Finset ℕ ↦ p.1 < i)
      fun p ↦ basic p.1 i p.2 :=
    ⟨hasBasis_nhds_index i, (hc.prod countable_univ).mono fun p (hp : p.1 < i) ↦
      (⟨hp, mem_univ _⟩ : p ∈ Iio (i : WithBot Index) ×ˢ univ)⟩
  exact hb.isCountablyGenerated

/-- If `𝔱 > ℵ₁`, the first `ω₁` members of the tower have an infinite pseudo-intersection: an
infinite set of natural numbers meeting each `cotower i`, for `i` of countable ordinal, in a
finite set. (A tower of length `ω₁` would give `𝔱 = ℵ₁`.) -/
theorem exists_infinite_forall_finite_inter_cotower (h : 𝔱 ≠ ℵ₁) :
    ∃ S : Set ℕ, S.Infinite ∧ ∀ x : OmegaOne, (S ∩ cotower (initialIndex x)).Finite := by
  by_contra hcon
  push Not at hcon
  have hT : IsTower (shiftedTower ∘ initialIndex) :=
    { infinite := fun _ ↦ isTower_shiftedTower.infinite _
      almostSubset_of_le := fun _ _ hxy ↦
        isTower_shiftedTower.almostSubset_of_le (initialIndex_strictMono.monotone hxy)
      infinite_sdiff_of_lt := fun _ _ hxy ↦
        isTower_shiftedTower.infinite_sdiff_of_lt (initialIndex_strictMono hxy)
      exists_not_almostSubset := fun S hS ↦ by
        obtain ⟨x, hx⟩ := hcon S hS
        refine ⟨x, fun hsub ↦ hx ?_⟩
        simpa [almostSubset_iff, cotower, sdiff_eq] using hsub }
  have hmk : #OmegaOne = ℵ₁ := by
    rw [OmegaOne, mk_toType, Ordinal.card_omega]
  exact h (le_antisymm (hmk ▸ towerNumber_le_mk hT) aleph_one_le_towerNumber)

/-- The set of points of the Franklin–Rajagopalan space below `ω₁`: the natural numbers and the
indices with countable ordinal. -/
def initialSet : Set FranklinRajagopalan := range nat ∪ index '' {i | towerOrd i < ω₁}

/-- Every natural number lies in `initialSet`. -/
@[simp]
theorem nat_mem_initialSet (n : ℕ) : nat n ∈ initialSet :=
  Or.inl ⟨n, rfl⟩

/-- An index lies in `initialSet` iff its ordinal is countable. -/
@[simp]
theorem index_mem_initialSet {i : Index} : index i ∈ initialSet ↔ towerOrd i < ω₁ := by
  constructor
  · rintro (⟨n, hn⟩ | ⟨j, hj, hji⟩)
    · exact absurd hn (nat_ne_index n i)
    · rwa [← index_injective hji]
  · exact fun h ↦ Or.inr ⟨i, h, rfl⟩

/-- `downSet i` lies in `initialSet` when `i` has countable ordinal. -/
theorem downSet_subset_initialSet {i : Index} (hi : towerOrd i < ω₁) :
    downSet i ⊆ initialSet := by
  intro x hx
  cases x with
  | nat n => exact nat_mem_initialSet n
  | index j =>
    exact index_mem_initialSet.2 ((towerOrd_le_towerOrd.2 (index_mem_downSet.1 hx)).trans_lt hi)

/-- `initialSet` is open. -/
theorem isOpen_initialSet : IsOpen initialSet := by
  refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
  cases x with
  | nat n =>
    exact mem_of_superset ((isOpen_singleton_nat n).mem_nhds rfl) (singleton_subset_iff.2 hx)
  | index i =>
    exact mem_of_superset (downSet_mem_nhds i)
      (downSet_subset_initialSet (index_mem_initialSet.1 hx))

/-- **`initialSet` is the whole space exactly when `𝔱 = ℵ₁`.** -/
theorem initialSet_eq_univ_iff : initialSet = univ ↔ 𝔱 = ℵ₁ := by
  refine ⟨fun h ↦ ?_, fun h ↦ eq_univ_of_forall fun x ↦ ?_⟩
  · by_contra hne
    obtain ⟨i, hi, -⟩ := exists_not_countable_Iio_of_towerNumber_ne hne
    have : index i ∈ initialSet := by rw [h]; exact mem_univ _
    exact (index_mem_initialSet.1 this).ne hi
  · cases x with
    | nat n => exact nat_mem_initialSet n
    | index i =>
      exact index_mem_initialSet.2
        ((towerNumber_eq_aleph_one_iff_towerLength_eq.1 h) ▸ towerOrd_lt_towerLength i)

end FranklinRajagopalan

open FranklinRajagopalan

/-- The first `ω₁` levels of the Franklin–Rajagopalan space: the open subspace `initialSet` of
the natural numbers and the indices with countable ordinal. -/
abbrev FranklinRajagopalanInitial : Type := FranklinRajagopalan.initialSet

namespace FranklinRajagopalanInitial

/-- The natural number `n` as a point of the space. -/
def natPoint (n : ℕ) : FranklinRajagopalanInitial := ⟨nat n, nat_mem_initialSet n⟩

/-- The index of countable ordinal `x` as a point of the space. -/
def indexPoint (x : OmegaOne) : FranklinRajagopalanInitial :=
  ⟨index (initialIndex x), index_mem_initialSet.2 (towerOrd_initialIndex_lt x)⟩

/-- Every point is a natural number or an index of countable ordinal. -/
theorem natPoint_or_indexPoint (y : FranklinRajagopalanInitial) :
    (∃ n, y = natPoint n) ∨ ∃ x, y = indexPoint x := by
  obtain ⟨z, hz⟩ := y
  cases z with
  | nat n => exact Or.inl ⟨n, rfl⟩
  | index i =>
    obtain ⟨x, rfl⟩ := exists_initialIndex_eq (index_mem_initialSet.1 hz)
    exact Or.inr ⟨x, rfl⟩

/-- `natPoint` is injective. -/
@[simp]
theorem natPoint_inj {m n : ℕ} : natPoint m = natPoint n ↔ m = n := by
  simp [natPoint]

/-- The inclusion into the Franklin–Rajagopalan space is an open embedding. -/
theorem isOpenEmbedding_val :
    IsOpenEmbedding ((↑) : FranklinRajagopalanInitial → FranklinRajagopalan) :=
  isOpen_initialSet.isOpenEmbedding_subtypeVal

/-- A set of natural numbers is open. -/
theorem isOpen_of_forall_eq_natPoint {s : Set FranklinRajagopalanInitial}
    (h : ∀ y ∈ s, ∃ n, y = natPoint n) : IsOpen s := by
  refine isOpen_iff_forall_mem_open.2 fun y hy ↦ ?_
  obtain ⟨n, rfl⟩ := h y hy
  refine ⟨{natPoint n}, singleton_subset_iff.2 hy, ?_, rfl⟩
  have : ((↑) : FranklinRajagopalanInitial → FranklinRajagopalan) ⁻¹' {nat n} =
      {natPoint n} := by
    ext ⟨z, hz⟩
    simp [natPoint, Subtype.ext_iff]
  rw [← this]
  exact (isOpen_singleton_nat n).preimage continuous_subtypeVal

/-! ### Basic properties -/

/-- The space is locally compact, being an open subspace of a locally compact space. -/
instance instLocallyCompactSpace : LocallyCompactSpace FranklinRajagopalanInitial :=
  isOpen_initialSet.locallyCompactSpace

/-- The space is weakly locally compact. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace FranklinRajagopalanInitial :=
  inferInstance

/-- The space is Hausdorff. -/
instance instT2Space : T2Space FranklinRajagopalanInitial := inferInstance

/-- The space is separable, being an open subspace of a separable space (the natural numbers are
dense). -/
instance instSeparableSpace : SeparableSpace FranklinRajagopalanInitial :=
  isOpenEmbedding_val.separableSpace

/-- **The space is first countable, in ZFC**: every index in it has countably many predecessors,
hence countably many basic neighbourhoods. -/
instance instFirstCountableTopology : FirstCountableTopology FranklinRajagopalanInitial := by
  refine ⟨fun ⟨z, hz⟩ ↦ ?_⟩
  rw [nhds_subtype]
  cases z with
  | nat n =>
    rw [nhds_nat]
    infer_instance
  | index i =>
    have := isCountablyGenerated_nhds_index
      (countable_Iio_of_towerOrd_lt (index_mem_initialSet.1 hz))
    infer_instance

/-! ### The indices: a closed copy of `ω₁` -/

/-- **The indices form a closed copy of `ω₁`**: `indexPoint` is a closed embedding. -/
theorem isClosedEmbedding_indexPoint : IsClosedEmbedding indexPoint := by
  let := Preorder.topology Index
  have : OrderTopology Index := ⟨rfl⟩
  have h₁ : IsEmbedding initialIndex := initialIndex_strictMono.isEmbedding_of_ordConnected (by
    rw [range_initialIndex]
    exact ⟨fun _ _ _ hb _ hc ↦ (towerOrd_le_towerOrd.2 hc.2).trans_lt hb⟩)
  have h₂ : IsInducing (index ∘ initialIndex) :=
    (isClosedEmbedding_index.isEmbedding.comp h₁).isInducing
  refine ⟨⟨IsInducing.subtypeVal.of_comp_iff.1 h₂, fun x y h ↦
    initialIndex_injective (index_injective (congrArg Subtype.val h))⟩, ?_⟩
  have : range indexPoint = (↑) ⁻¹' range index := by
    ext ⟨z, hz⟩
    constructor
    · rintro ⟨x, hx⟩
      exact ⟨initialIndex x, congrArg Subtype.val hx⟩
    · rintro ⟨i, rfl⟩
      obtain ⟨x, rfl⟩ := exists_initialIndex_eq (index_mem_initialSet.1 hz)
      exact ⟨x, rfl⟩
  rw [this]
  exact isClosed_range_index.preimage continuous_subtypeVal

/-- **The space is not Lindelöf**: it contains a closed copy of `ω₁`. -/
theorem not_lindelofSpace : ¬LindelofSpace FranklinRajagopalanInitial := by
  have := not_LindelofSpace_iff.1 OmegaOne.not_lindelofSpace
  exact not_LindelofSpace_iff.2 isClosedEmbedding_indexPoint.nonLindelofSpace

/-- The space is not compact. -/
theorem not_compactSpace : ¬CompactSpace FranklinRajagopalanInitial := fun _ ↦
  not_lindelofSpace inferInstance

/-- **The space is not perfectly normal**: it contains a copy of `ω₁`, which is not. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinRajagopalanInitial := fun _ ↦
  OmegaOne.not_perfectlyNormalSpace isClosedEmbedding_indexPoint.isInducing.perfectlyNormalSpace

/-! ### Normality -/

/-- If each `S n` is a cofinal subset of `ω₁`, there is a strictly increasing sequence with
`c n ∈ S n`. -/
theorem exists_strictMono_forall_mem {S : ℕ → Set OmegaOne} (h : ∀ n a, ∃ j ∈ S n, a < j) :
    ∃ c : ℕ → OmegaOne, StrictMono c ∧ ∀ n, c n ∈ S n := by
  choose f hfS hf using h
  let c : ℕ → OmegaOne := fun n ↦ Nat.rec (f 0 ⊥) (fun n d ↦ f (n + 1) d) n
  refine ⟨c, strictMono_nat_of_lt_succ fun n ↦ hf (n + 1) (c n), fun n ↦ ?_⟩
  cases n <;> exact hfS _ _

/-- Of two disjoint closed sets, at least one has its indices bounded below `ω₁`: otherwise
indices chosen alternately from the two, increasing, converge to an index lying in both. -/
theorem exists_forall_le_of_disjoint {A B : Set FranklinRajagopalanInitial} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    (∃ b, ∀ x, indexPoint x ∈ A → x ≤ b) ∨ ∃ b, ∀ x, indexPoint x ∈ B → x ≤ b := by
  by_contra hcon
  simp only [not_or, not_exists, not_forall, not_le, exists_prop] at hcon
  obtain ⟨hA', hB'⟩ := hcon
  obtain ⟨c, hc, hcS⟩ := exists_strictMono_forall_mem
    (S := fun n ↦ if Even n then indexPoint ⁻¹' A else indexPoint ⁻¹' B) fun n a ↦ by
      split_ifs
      · exact hA' a
      · exact hB' a
  have ht : Tendsto (fun n ↦ indexPoint (c n)) atTop (𝓝 (indexPoint (⨆ n, c n))) :=
    (isClosedEmbedding_indexPoint.continuous.tendsto _).comp
      (tendsto_atTop_ciSup hc.monotone (OmegaOne.bddAbove_of_countable (countable_range c)))
  have hmem (C : Set FranklinRajagopalanInitial) (hC : IsClosed C) (f : ℕ → ℕ)
      (hf : Tendsto f atTop atTop) (hfC : ∀ k, indexPoint (c (f k)) ∈ C) :
      indexPoint (⨆ n, c n) ∈ C :=
    hC.mem_of_tendsto (ht.comp hf) (.of_forall hfC)
  refine disjoint_left.1 hAB
    (hmem A hA (fun k ↦ 2 * k) (StrictMono.tendsto_atTop fun a b h ↦ by omega) fun k ↦ ?_)
    (hmem B hB (fun k ↦ 2 * k + 1) (StrictMono.tendsto_atTop fun a b h ↦ by omega) fun k ↦ ?_)
  · simpa [even_two_mul] using hcS (2 * k)
  · simpa [Nat.not_even_two_mul_add_one] using hcS (2 * k + 1)

/-- The points of the space lying in `downSet (initialIndex x)`: the indices up to `x` and the
natural numbers in `cotower (initialIndex x)`. -/
def downSetOf (x : OmegaOne) : Set FranklinRajagopalanInitial :=
  (↑) ⁻¹' downSet (initialIndex x)

/-- `downSetOf x` is open. -/
theorem isOpen_downSetOf (x : OmegaOne) : IsOpen (downSetOf x) :=
  (isOpen_downSet _).preimage continuous_subtypeVal

/-- `downSetOf x` is compact. -/
theorem isCompact_downSetOf (x : OmegaOne) : IsCompact (downSetOf x) := by
  rw [Subtype.isCompact_iff, downSetOf, Subtype.image_preimage_coe,
    inter_eq_right.2 (downSet_subset_initialSet (towerOrd_initialIndex_lt x))]
  exact isCompact_downSet _

/-- An index lies in `downSetOf x` iff it is at most `x`. -/
@[simp]
theorem indexPoint_mem_downSetOf {x y : OmegaOne} : indexPoint y ∈ downSetOf x ↔ y ≤ x := by
  simp [downSetOf, indexPoint]

/-- A closed set whose indices are at most `b` has disjoint neighbourhoods from every disjoint
closed set: it is the union of the compact set of its points in `downSetOf b` and a clopen set of
natural numbers. -/
theorem separatedNhds_of_forall_le {A B : Set FranklinRajagopalanInitial} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) {b : OmegaOne}
    (h : ∀ x, indexPoint x ∈ A → x ≤ b) : SeparatedNhds A B := by
  have hN : ∀ y ∈ A \ downSetOf b, ∃ n, y = natPoint n := by
    rintro y ⟨hyA, hyD⟩
    rcases natPoint_or_indexPoint y with hy | ⟨x, rfl⟩
    · exact hy
    · exact absurd (indexPoint_mem_downSetOf.2 (h x hyA)) hyD
  have hsep := separatedNhds_union_of_isCompact_of_isClopen
    ((isCompact_downSetOf b).of_isClosed_subset (hA.inter (isCompact_downSetOf b).isClosed)
      inter_subset_right)
    ⟨hA.sdiff (isOpen_downSetOf b), isOpen_of_forall_eq_natPoint hN⟩ hB
    (hAB.mono_left inter_subset_left) (hAB.mono_left sdiff_subset)
  rwa [inter_union_sdiff] at hsep

/-- **The space is normal.** Of two disjoint closed sets one has its indices bounded below some
`b < ω₁`; it is then the union of a compact set (its points in `downSetOf b`) and a clopen set of
natural numbers, and such a set has disjoint neighbourhoods from any disjoint closed set. -/
instance instNormalSpace : NormalSpace FranklinRajagopalanInitial where
  normal A B hA hB hAB := by
    rcases exists_forall_le_of_disjoint hA hB hAB with ⟨b, h⟩ | ⟨b, h⟩
    · exact separatedNhds_of_forall_le hA hB hAB h
    · exact (separatedNhds_of_forall_le hB hA hAB.symm h).symm

/-! ### Countable and sequential compactness: independent of ZFC -/

/-- **If `𝔱 = ℵ₁`, the space is the whole Franklin–Rajagopalan space.** -/
def homeomorphOfTowerNumberEq (h : 𝔱 = ℵ₁) : FranklinRajagopalanInitial ≃ₜ FranklinRajagopalan :=
  (Homeomorph.setCongr (initialSet_eq_univ_iff.2 h)).trans (Homeomorph.Set.univ _)

/-- If `𝔱 = ℵ₁`, the space is sequentially compact. -/
theorem seqCompactSpace_of_towerNumber_eq (h : 𝔱 = ℵ₁) :
    SeqCompactSpace FranklinRajagopalanInitial :=
  (homeomorphOfTowerNumberEq h).isClosedEmbedding.seqCompactSpace

/-- If `𝔱 = ℵ₁`, the space is countably compact. -/
theorem countablyCompactSpace_of_towerNumber_eq (h : 𝔱 = ℵ₁) :
    CountablyCompactSpace FranklinRajagopalanInitial :=
  (homeomorphOfTowerNumberEq h).isClosedEmbedding.countablyCompactSpace

/-- **If `𝔱 ≠ ℵ₁`, the space is not countably compact**: an infinite pseudo-intersection of the
first `ω₁` members of the tower is an infinite set of natural numbers meeting each
`downSetOf x` in a finite set, so a sequence enumerating it has no cluster point. -/
theorem not_countablyCompactSpace_of_towerNumber_ne (h : 𝔱 ≠ ℵ₁) :
    ¬CountablyCompactSpace FranklinRajagopalanInitial := fun hcc ↦ by
  obtain ⟨S, hS, hSx⟩ := exists_infinite_forall_finite_inter_cotower h
  let v : ℕ → ℕ := fun k ↦ (hS.natEmbedding S k : ℕ)
  have hvinj : Function.Injective v := fun a b hab ↦
    (hS.natEmbedding S).injective (Subtype.ext hab)
  have hvS (k : ℕ) : v k ∈ S := (hS.natEmbedding S k).property
  obtain ⟨y, -, hy⟩ := (isCountablyCompact_univ_iff.2 hcc).seq_clusterPt
    (fun k ↦ natPoint (v k)) (.of_forall fun _ ↦ mem_univ _)
  have key (U : Set FranklinRajagopalanInitial) (hU : U ∈ 𝓝 y)
      (hfin : {k | natPoint (v k) ∈ U}.Finite) : False :=
    Nat.frequently_atTop_iff_infinite.1 (mapClusterPt_iff_frequently.1 hy U hU) hfin
  rcases natPoint_or_indexPoint y with ⟨n, rfl⟩ | ⟨x, rfl⟩
  · refine key {natPoint n}
      ((isOpen_of_forall_eq_natPoint fun y hy ↦ ⟨n, hy⟩).mem_nhds rfl) ?_
    refine ((finite_singleton n).preimage hvinj.injOn).subset fun k hk ↦ ?_
    simpa using hk
  · refine key (downSetOf x) ((isOpen_downSetOf x).mem_nhds (indexPoint_mem_downSetOf.2 le_rfl))
      (((hSx x).preimage hvinj.injOn).subset fun k hk ↦ ⟨hvS k, ?_⟩)
    simpa [downSetOf, natPoint] using hk

/-- If `𝔱 ≠ ℵ₁`, the space is not sequentially compact. -/
theorem not_seqCompactSpace_of_towerNumber_ne (h : 𝔱 ≠ ℵ₁) :
    ¬SeqCompactSpace FranklinRajagopalanInitial := fun _ ↦
  not_countablyCompactSpace_of_towerNumber_ne h inferInstance

/-- **The space is countably compact exactly when `𝔱 = ℵ₁`.** -/
theorem countablyCompactSpace_iff : CountablyCompactSpace FranklinRajagopalanInitial ↔ 𝔱 = ℵ₁ :=
  ⟨fun hc ↦ by_contra fun h ↦ not_countablyCompactSpace_of_towerNumber_ne h hc,
    countablyCompactSpace_of_towerNumber_eq⟩

/-- **The space is sequentially compact exactly when `𝔱 = ℵ₁`.** -/
theorem seqCompactSpace_iff : SeqCompactSpace FranklinRajagopalanInitial ↔ 𝔱 = ℵ₁ :=
  ⟨fun hc ↦ by_contra fun h ↦ not_seqCompactSpace_of_towerNumber_ne h hc,
    seqCompactSpace_of_towerNumber_eq⟩

/-! ### Complete normality -/

/-- The successor indices form a discrete subspace. -/
theorem discreteTopology_range_indexPoint_succ :
    DiscreteTopology (range fun x : OmegaOne ↦ indexPoint (succ x)) := by
  rw [← isDiscrete_iff_discreteTopology, isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨x, rfl⟩
  obtain ⟨U, hU, hUx⟩ :=
    isClosedEmbedding_indexPoint.isInducing.isOpen_iff.1 (isOpen_singleton_succ x)
  refine ⟨U, hU, subset_antisymm ?_ ?_⟩
  · rintro _ ⟨hyU, z, rfl⟩
    have : succ z ∈ indexPoint ⁻¹' U := hyU
    rw [hUx, mem_singleton_iff] at this
    simp [this]
  · rintro _ rfl
    exact ⟨(hUx.symm ▸ rfl : succ x ∈ indexPoint ⁻¹' U), x, rfl⟩

/-- **If the space is completely normal, then `2 ^ ℵ₁ ≤ 𝔠`**: the successor indices form a
discrete subspace of cardinality `ℵ₁` of a separable space. -/
theorem two_pow_aleph_one_le_continuum (h : CompletelyNormalSpace FranklinRajagopalanInitial) :
    2 ^ (ℵ₁ : Cardinal.{0}) ≤ 𝔠 := by
  have := discreteTopology_range_indexPoint_succ
  have hmk : #(range fun x : OmegaOne ↦ indexPoint (succ x)) = ℵ₁ := by
    rw [mk_range_eq (fun x : OmegaOne ↦ indexPoint (succ x))
      (isClosedEmbedding_indexPoint.injective.comp (succ_strictMono (α := OmegaOne)).injective),
      OmegaOne, mk_toType, Ordinal.card_omega]
  rw [← hmk]
  exact two_pow_mk_le_continuum_of_completelyNormalSpace

/-- If `𝔠 < 2 ^ ℵ₁`, the space is not completely normal. -/
theorem not_completelyNormalSpace_of_continuum_lt (h : 𝔠 < 2 ^ (ℵ₁ : Cardinal.{0})) :
    ¬CompletelyNormalSpace FranklinRajagopalanInitial := fun hcn ↦
  h.not_ge (two_pow_aleph_one_le_continuum hcn)

/-- Under the continuum hypothesis the space is not completely normal. -/
theorem not_completelyNormalSpace_of_continuum_eq_aleph_one (h : Cardinal.continuum.{0} = ℵ₁) :
    ¬CompletelyNormalSpace FranklinRajagopalanInitial :=
  not_completelyNormalSpace_of_continuum_lt (h ▸ cantor ℵ₁)

/-- If the Franklin–Rajagopalan space is completely normal, so is this subspace. -/
theorem completelyNormalSpace_of_completelyNormalSpace
    (h : CompletelyNormalSpace FranklinRajagopalan) :
    CompletelyNormalSpace FranklinRajagopalanInitial :=
  IsInducing.subtypeVal.completelyNormalSpace

/-! ### Compact open countable sets -/

/-- Each `downSetOf x` is countable. -/
theorem countable_downSetOf (x : OmegaOne) : (downSetOf x).Countable := by
  have hIic : (Iic (initialIndex x)).Countable := by
    rw [← insert_Iio]
    exact (countable_Iio_of_towerOrd_lt (towerOrd_initialIndex_lt x)).insert _
  refine ((((countable_range nat).union (hIic.image index))).preimage
    Subtype.val_injective).mono fun ⟨z, hz⟩ hzD ↦ ?_
  cases z with
  | nat n => exact Or.inl ⟨n, rfl⟩
  | index i => exact Or.inr ⟨i, index_mem_downSet.1 hzD, rfl⟩

/-- Every countable set of indices has compact closure: it lies in some `downSetOf b`, which is
compact and closed. -/
theorem isCompact_closure_image_indexPoint {s : Set OmegaOne} (hs : s.Countable) :
    IsCompact (closure (indexPoint '' s)) := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  refine (isCompact_downSetOf b).of_isClosed_subset isClosed_closure
    (closure_minimal ?_ (isCompact_downSetOf b).isClosed)
  rintro _ ⟨x, hx, rfl⟩
  exact indexPoint_mem_downSetOf.2 (hb hx)

/-! ### The remaining separation axioms -/

/-- The space is T₀. -/
example : T0Space FranklinRajagopalanInitial := inferInstance

/-- The space is T₁. -/
example : T1Space FranklinRajagopalanInitial := inferInstance

/-- The space is Urysohn. -/
example : T25Space FranklinRajagopalanInitial := inferInstance

/-- The space is regular. -/
example : RegularSpace FranklinRajagopalanInitial := inferInstance

/-- The space is completely regular. -/
example : CompletelyRegularSpace FranklinRajagopalanInitial := inferInstance

/-! ### Connectedness -/

/-- The initial part of the Franklin–Rajagopalan space is zero-dimensional: it is a subspace of
the zero-dimensional Franklin–Rajagopalan space. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace FranklinRajagopalanInitial :=
  zeroDimensionalSpace_of_isInducing isOpenEmbedding_val.isInducing

end FranklinRajagopalanInitial

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Order
open scoped TopologyByExample

/-! ### The first `ω₁` levels -/

namespace FranklinRajagopalanInitial

open FranklinRajagopalan

/-- **The space is scattered**, as a subspace of the scattered Franklin–Rajagopalan space. -/
instance instScatteredSpace : ScatteredSpace FranklinRajagopalanInitial :=
  ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- **The space is countably paracompact**: its indices form a closed copy of `ω₁`, which is
countably compact, and every other point is isolated. -/
instance instCountablyParacompactSpace : CountablyParacompactSpace FranklinRajagopalanInitial := by
  refine countablyParacompactSpace_of_isCountablyCompact (K := range indexPoint) ?_
    fun y hy ↦ ?_
  · rw [← image_univ]
    exact (isCountablyCompact_univ_iff.2 inferInstance).image
      isClosedEmbedding_indexPoint.continuous
  · rcases natPoint_or_indexPoint y with ⟨n, rfl⟩ | ⟨x, rfl⟩
    · exact isOpen_of_forall_eq_natPoint fun z hz ↦ ⟨n, hz⟩
    · exact absurd (mem_range_self x) hy

/-- If `𝔱 = ℵ₁`, the space is limit point compact, being countably compact. -/
theorem limitPointCompact_of_towerNumber_eq (h : 𝔱 = Cardinal.aleph 1) :
    ∀ s : Set FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  have := countablyCompactSpace_of_towerNumber_eq h
  limitPointCompact_of_countablyCompactSpace

/-- If `𝔱 ≠ ℵ₁`, the space is not limit point compact: it is T₁, so it would be countably
compact. -/
theorem not_limitPointCompact_of_towerNumber_ne (h : 𝔱 ≠ Cardinal.aleph 1) :
    ¬∀ s : Set FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s) := fun hl ↦
  not_countablyCompactSpace_of_towerNumber_ne h (countablyCompactSpace_of_limitPointCompact hl)

/-- If `𝔱 = ℵ₁`, the space is pseudocompact, being countably compact. -/
theorem pseudocompactSpace_of_towerNumber_eq (h : 𝔱 = Cardinal.aleph 1) :
    PseudocompactSpace FranklinRajagopalanInitial :=
  have := countablyCompactSpace_of_towerNumber_eq h
  inferInstance

/-- If `𝔱 ≠ ℵ₁`, the space is not pseudocompact: it is normal, so it would be limit point
compact. -/
theorem not_pseudocompactSpace_of_towerNumber_ne (h : 𝔱 ≠ Cardinal.aleph 1) :
    ¬PseudocompactSpace FranklinRajagopalanInitial := fun _ ↦
  not_limitPointCompact_of_towerNumber_ne h limitPointCompact_of_normalSpace_of_pseudocompactSpace

end FranklinRajagopalanInitial

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.FranklinRajagopalanPoint
section _Consolidated_004

/-!
# The Franklin–Rajagopalan space with a point at infinity on the integers

Let `FR` be the Franklin–Rajagopalan space `TopologyByExample.FranklinRajagopalan`: the natural
numbers, all isolated, together with the indices of a tower `T` of least length `𝔱`, where a
neighbourhood of an index `i` contains almost all natural numbers of a piece
`cotower i \ cotower g` of the complements of the tower (`g < i`). We adjoin one new point
`infty`, whose neighbourhoods are the sets containing `infty` and almost all of some member `T i`
of the tower: the basic neighbourhoods are `{infty} ∪ (T i \ F)` with `F` finite. Since the tower
is almost decreasing these sets form a filter base, and every member is infinite.

The point `infty` is attached to the natural numbers only. Its basic neighbourhood
`{infty} ∪ T i` misses the compact open set `downSet i` (the indices `j ≤ i` and the natural
numbers in `cotower i`), so `downSet i` stays clopen; with the singletons of natural numbers these
clopen sets separate any two points, and the space is totally separated, hence Hausdorff and
Urysohn. The natural numbers are still dense, so the space is separable; and it is the union of
`FR`, which is sequentially compact, and one point, so it is sequentially compact, hence
countably compact. The indices still form a closed set, which is not compact, so the space is
not compact.

It is not regular. If `s` is a neighbourhood of `infty`, containing almost all of `T α`, and
`β > α`, every neighbourhood of `β` contains infinitely many natural numbers of
`cotower β \ cotower α`, a subset of `T α`, so `β` lies in the closure of `s`: the closure of
every neighbourhood of `infty` contains a final segment of the indices. So `infty` cannot be
separated from the closed set of indices.

It is not first countable, in ZFC: countably many basic neighbourhoods of `infty` come from
indices below some `β`, and none of them lies in `{infty} ∪ T β`, since the tower is strictly
almost decreasing. (Unlike `FR` itself, whose first countability is equivalent to `𝔱 = ℵ₁`.)
This is as it must be: a first countable, countably compact Hausdorff space is regular. Nor is it
weakly locally compact: a weakly locally compact Hausdorff space is regular. So it is the
separable analogue of the classical countably compact Hausdorff spaces that are not regular: in
the "Hausdorff, countably compact implies regular" direction, first countability cannot be
dropped.

## Main definitions

* `TopologyByExample.FranklinRajagopalan.towerFilter`: the filter on `ℕ` of the sets almost
  containing a member of the tower.
* `TopologyByExample.FranklinRajagopalanPoint`: the space, `Option FranklinRajagopalan`, with
  points `FranklinRajagopalanPoint.infty` and `↑x` (`FranklinRajagopalanPoint.some`).
* `TopologyByExample.FranklinRajagopalanPoint.nbhdInfty`: the basic neighbourhoods of `infty`.

## Main statements

* `TopologyByExample.FranklinRajagopalanPoint.nhds_some`,
  `TopologyByExample.FranklinRajagopalanPoint.hasBasis_nhds_infty`: the neighbourhoods.
* `TopologyByExample.FranklinRajagopalanPoint.isOpenEmbedding_some`,
  `TopologyByExample.FranklinRajagopalanPoint.denseRange_some`: `FR` is an open dense subspace.
* Instances: `TotallySeparatedSpace`, `T2Space`, `T25Space`, `SeparableSpace`, `SeqCompactSpace`,
  `CountablyCompactSpace`.
* `TopologyByExample.FranklinRajagopalanPoint.exists_forall_some_index_mem_closure`: the closure
  of every neighbourhood of `infty` contains a final segment of the indices.
* `TopologyByExample.FranklinRajagopalanPoint.not_disjoint_nhds_infty_nhdsSet_range_index`:
  `infty` and the closed set of indices have no disjoint neighbourhoods.
* `TopologyByExample.FranklinRajagopalanPoint.not_regularSpace`,
  `TopologyByExample.FranklinRajagopalanPoint.not_firstCountableTopology`,
  `TopologyByExample.FranklinRajagopalanPoint.not_compactSpace`,
  `TopologyByExample.FranklinRajagopalanPoint.not_weaklyLocallyCompactSpace` and
  `TopologyByExample.FranklinRajagopalanPoint.not_exists_isCompact_mem_nhds_infty`.
* Consequences: the space is not normal, completely regular, completely normal, perfectly
  normal, metrizable, Lindelöf, σ-compact or second countable.

## Tags

Franklin–Rajagopalan space, tower, countably compact, sequentially compact, Urysohn, not regular

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace FranklinRajagopalan

/-- The filter on `ℕ` of the sets almost containing some member of the (shifted) tower: the
sets `A` with `shiftedTower i ⊆* A` for some index `i`. -/
def towerFilter : Filter ℕ where
  sets := {A | ∃ i, shiftedTower i ⊆* A}
  univ_sets := ⟨Classical.arbitrary _, almostSubset_of_subset (subset_univ _)⟩
  sets_of_superset := fun ⟨i, hi⟩ h ↦ ⟨i, hi.trans_subset h⟩
  inter_sets := by
    rintro A B ⟨i, hi⟩ ⟨j, hj⟩
    refine ⟨max i j, ?_⟩
    have hA := (isTower_shiftedTower.almostSubset_of_le (le_max_left i j)).trans hi
    have hB := (isTower_shiftedTower.almostSubset_of_le (le_max_right i j)).trans hj
    rw [almostSubset_iff] at hA hB ⊢
    exact (hA.union hB).subset fun n hn ↦ by
      by_cases h : n ∈ A
      · exact Or.inr ⟨hn.1, fun h' ↦ hn.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hn.1, h⟩

/-- Membership in `towerFilter`. -/
theorem mem_towerFilter {A : Set ℕ} : A ∈ towerFilter ↔ ∃ i, shiftedTower i ⊆* A :=
  Iff.rfl

/-- The sets `shiftedTower i \ F`, for an index `i` and a finite set `F`, are a basis of
`towerFilter`. -/
theorem hasBasis_towerFilter :
    towerFilter.HasBasis (fun _ : Index × Finset ℕ ↦ True) fun p ↦ shiftedTower p.1 \ p.2 := by
  refine ⟨fun A ↦ ⟨fun ⟨i, hi⟩ ↦ ?_, fun ⟨p, _, hp⟩ ↦ ⟨p.1, ?_⟩⟩⟩
  · rw [almostSubset_iff] at hi
    refine ⟨(i, hi.toFinset), trivial, fun n hn ↦ ?_⟩
    by_contra h
    exact hn.2 (by simpa using (⟨hn.1, h⟩ : n ∈ shiftedTower i \ A))
  · rw [almostSubset_iff]
    refine p.2.finite_toSet.subset fun n hn ↦ ?_
    by_contra h
    exact hn.2 (hp ⟨hn.1, h⟩)

/-- `towerFilter` is a proper filter: every member of the tower is infinite. -/
instance : towerFilter.NeBot := by
  refine hasBasis_towerFilter.neBot_iff.2 fun {p} _ ↦ ?_
  exact ((isTower_shiftedTower.infinite p.1).sdiff p.2.finite_toSet).nonempty

/-- Every set in `towerFilter` is infinite. -/
theorem infinite_of_mem_towerFilter {A : Set ℕ} (hA : A ∈ towerFilter) : A.Infinite := by
  obtain ⟨i, hi⟩ := hA
  exact hi.infinite (isTower_shiftedTower.infinite i)

end FranklinRajagopalan

open FranklinRajagopalan

/-- The Franklin–Rajagopalan space with one point at infinity on the integers: the points of
`FranklinRajagopalan`, together with a new point `FranklinRajagopalanPoint.infty` whose
neighbourhoods are the sets containing it together with all but finitely many of the natural
numbers in some member `shiftedTower i` of the tower. The topology is the instance
`FranklinRajagopalanPoint.instTopologicalSpace`. -/
def FranklinRajagopalanPoint : Type := Option FranklinRajagopalan

namespace FranklinRajagopalanPoint

/-- The point at infinity. -/
@[match_pattern] def infty : FranklinRajagopalanPoint := Option.none

/-- The inclusion of the Franklin–Rajagopalan space. -/
@[coe, match_pattern] def some : FranklinRajagopalan → FranklinRajagopalanPoint := Option.some

/-- The points of the Franklin–Rajagopalan space are points of the new space. -/
instance : CoeTC FranklinRajagopalan FranklinRajagopalanPoint := ⟨some⟩

/-- The space is nonempty. -/
instance : Inhabited FranklinRajagopalanPoint := ⟨infty⟩

/-- Recursor for `FranklinRajagopalanPoint` using the forms `infty` and `↑x`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : FranklinRajagopalanPoint → Sort*} (infty : C infty)
    (coe : ∀ x : FranklinRajagopalan, C x) : ∀ z : FranklinRajagopalanPoint, C z
  | Option.none => infty
  | Option.some x => coe x

/-- The inclusion is injective. -/
theorem some_injective : Function.Injective some := Option.some_injective _

/-- The inclusion is injective. -/
@[simp, norm_cast]
theorem some_inj {x y : FranklinRajagopalan} : (x : FranklinRajagopalanPoint) = y ↔ x = y :=
  some_injective.eq_iff

/-- A point of the Franklin–Rajagopalan space is not the point at infinity. -/
@[simp]
theorem some_ne_infty (x : FranklinRajagopalan) : (x : FranklinRajagopalanPoint) ≠ infty :=
  nofun

/-- The point at infinity is not a point of the Franklin–Rajagopalan space. -/
@[simp]
theorem infty_ne_some (x : FranklinRajagopalan) : infty ≠ (x : FranklinRajagopalanPoint) :=
  nofun

/-- The points other than `infty` are those of the Franklin–Rajagopalan space. -/
theorem range_some : range some = {infty}ᶜ := by
  ext z
  cases z with
  | infty => simp
  | coe x => simp

/-! ### The topology -/

/-- The neighbourhood filters: those of the Franklin–Rajagopalan space at its points, and at
`infty` the filter of sets containing `infty` and the image of a member of `towerFilter`. -/
def nhdsFilter : FranklinRajagopalanPoint → Filter FranklinRajagopalanPoint
  | Option.none => pure infty ⊔ map (some ∘ nat) towerFilter
  | Option.some x => map some (𝓝 x)

/-- The topology, given by its neighbourhood filters. -/
instance instTopologicalSpace : TopologicalSpace FranklinRajagopalanPoint :=
  .mkOfNhds nhdsFilter

/-- The neighbourhood filters of the space are the filters `nhdsFilter z`. -/
theorem nhds_eq_nhdsFilter (z : FranklinRajagopalanPoint) : 𝓝 z = nhdsFilter z := by
  refine TopologicalSpace.nhds_mkOfNhds _ _ (fun z ↦ ?_) fun z s hs ↦ ?_
  · cases z with
    | infty => exact le_sup_left
    | coe x =>
      change pure (some x) ≤ map some (𝓝 x)
      rw [← map_pure]
      exact map_mono (pure_le_nhds x)
  · cases z with
    | infty =>
      simp only [nhdsFilter, mem_sup, mem_pure, mem_map] at hs
      simp only [nhdsFilter, eventually_sup, eventually_pure, eventually_map]
      refine ⟨by simpa [nhdsFilter] using hs, ?_⟩
      filter_upwards [hs.2] with n hn
      simpa [nhdsFilter, nhds_nat] using hn
    | coe x =>
      simp only [nhdsFilter, mem_map] at hs
      simp only [nhdsFilter, eventually_map]
      filter_upwards [eventually_mem_nhds_iff.2 hs] with y hy
      simpa [nhdsFilter] using hy

/-- The neighbourhoods of a point of the Franklin–Rajagopalan space are the images of its
neighbourhoods there. -/
theorem nhds_some (x : FranklinRajagopalan) :
    𝓝 (x : FranklinRajagopalanPoint) = map some (𝓝 x) :=
  nhds_eq_nhdsFilter _

/-- The neighbourhoods of `infty`: the sets containing `infty` and the image of a member of
`towerFilter`. -/
theorem nhds_infty : 𝓝 infty = pure infty ⊔ map (some ∘ nat) towerFilter :=
  nhds_eq_nhdsFilter _

/-- A natural number is an isolated point. -/
theorem nhds_some_nat (n : ℕ) : 𝓝 (nat n : FranklinRajagopalanPoint) = pure ↑(nat n) := by
  rw [nhds_some, FranklinRajagopalan.nhds_nat, map_pure]

/-- The basic neighbourhood `nbhdInfty i F` of `infty`: `infty` together with the natural numbers
in `shiftedTower i` but not in the finite set `F`. -/
def nbhdInfty (i : Index) (F : Finset ℕ) : Set FranklinRajagopalanPoint :=
  insert infty (some ∘ nat '' (shiftedTower i \ F))

/-- `infty` lies in its basic neighbourhoods. -/
@[simp]
theorem infty_mem_nbhdInfty (i : Index) (F : Finset ℕ) : infty ∈ nbhdInfty i F :=
  mem_insert _ _

/-- A natural number lies in `nbhdInfty i F` iff it lies in `shiftedTower i` and not in `F`. -/
@[simp]
theorem some_nat_mem_nbhdInfty {i : Index} {F : Finset ℕ} {n : ℕ} :
    ↑(nat n) ∈ nbhdInfty i F ↔ n ∈ shiftedTower i ∧ n ∉ F := by
  simp [nbhdInfty, some_injective.eq_iff, nat_injective.eq_iff]

/-- No index lies in a basic neighbourhood of `infty`. -/
@[simp]
theorem some_index_notMem_nbhdInfty (i j : Index) (F : Finset ℕ) :
    ↑(index j) ∉ nbhdInfty i F := by
  simp [nbhdInfty, some_injective.eq_iff]

/-- The sets `nbhdInfty i F` form a basis of the neighbourhoods of `infty`. -/
theorem hasBasis_nhds_infty :
    (𝓝 infty).HasBasis (fun _ : Index × Finset ℕ ↦ True) fun p ↦ nbhdInfty p.1 p.2 := by
  rw [nhds_infty]
  refine ⟨fun s ↦ ?_⟩
  rw [mem_sup, mem_pure, mem_map, hasBasis_towerFilter.mem_iff]
  constructor
  · rintro ⟨hs, p, -, hp⟩
    refine ⟨p, trivial, insert_subset hs ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact hp hn
  · rintro ⟨p, -, hp⟩
    exact ⟨hp (infty_mem_nbhdInfty _ _), p, trivial,
      fun n hn ↦ hp (mem_insert_of_mem _ ⟨n, hn, rfl⟩)⟩

/-- A basic neighbourhood of `infty` is a neighbourhood of `infty`. -/
theorem nbhdInfty_mem_nhds (i : Index) (F : Finset ℕ) : nbhdInfty i F ∈ 𝓝 infty :=
  hasBasis_nhds_infty.mem_of_mem (i := (i, F)) trivial

/-- **The Franklin–Rajagopalan space is an open subspace.** -/
theorem isOpenEmbedding_some : IsOpenEmbedding some := by
  refine ⟨⟨isInducing_iff_nhds.2 fun x ↦ ?_, some_injective⟩, isOpen_iff_mem_nhds.2 ?_⟩
  · rw [nhds_some, comap_map some_injective]
  · rintro _ ⟨x, rfl⟩
    rw [nhds_some]
    exact mem_of_superset (image_mem_map univ_mem) (image_subset_range _ _)

/-- The inclusion is continuous. -/
theorem continuous_some : Continuous some :=
  isOpenEmbedding_some.continuous

/-- The image of an open set of the Franklin–Rajagopalan space is open. -/
theorem isOpen_image_some {s : Set FranklinRajagopalan} (hs : IsOpen s) :
    IsOpen (some '' s) :=
  isOpenEmbedding_some.isOpenMap s hs

/-- The image of a closed set of the Franklin–Rajagopalan space is closed, provided its natural
numbers lie almost inside some `cotower i`, i.e. almost miss some member of the tower. -/
theorem isClosed_image_some {K : Set FranklinRajagopalan} (hK : IsClosed K) {i : Index}
    (hi : {n | nat n ∈ K} ⊆* cotower i) : IsClosed (some '' K) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
  cases z with
  | infty =>
    rw [almostSubset_iff] at hi
    refine mem_of_superset (nbhdInfty_mem_nhds i hi.toFinset) ?_
    rintro _ (rfl | ⟨n, hn, rfl⟩) ⟨y, hy, hyz⟩
    · exact some_ne_infty y hyz
    · rw [Function.comp_apply, some_inj] at hyz
      subst hyz
      exact hn.2 (by simpa using (⟨hy, fun h ↦ h hn.1⟩ : n ∈ {n | nat n ∈ K} \ cotower i))
  | coe x =>
    have hx : x ∉ K := fun h ↦ hz ⟨x, h, rfl⟩
    rw [nhds_some]
    refine mem_of_superset (image_mem_map (hK.isOpen_compl.mem_nhds hx)) ?_
    rintro _ ⟨y, hy, rfl⟩ ⟨y', hy', h⟩
    exact hy (some_injective h ▸ hy')

/-- The image of a basic set is clopen. -/
theorem isClopen_image_basic (g : WithBot Index) (i : Index) (F : Finset ℕ) :
    IsClopen (some '' basic g i F) := by
  refine ⟨isClosed_image_some (i := i) (isClopen_basic g i F).isClosed ?_,
    isOpen_image_some (isOpen_basic g i F)⟩
  exact almostSubset_of_subset fun n hn ↦ (nat_mem_basic.1 hn).1

/-- The image of `downSet i` is clopen. -/
theorem isClopen_image_downSet (i : Index) : IsClopen (some '' downSet i) :=
  isClopen_image_basic _ _ _

/-- A natural number is a clopen point. -/
theorem isClopen_singleton_some_nat (n : ℕ) :
    IsClopen ({↑(nat n)} : Set FranklinRajagopalanPoint) := by
  rw [← image_singleton]
  refine ⟨isClosed_image_some (i := Classical.arbitrary _) isClosed_singleton ?_,
    isOpen_image_some (isOpen_singleton_nat n)⟩
  exact ((finite_singleton n).subset fun m hm ↦ by simpa using hm).almostSubset _

/-! ### Separation -/

/-- Two distinct points are separated by a clopen set. -/
theorem exists_isClopen_mem_notMem {z w : FranklinRajagopalanPoint} (h : z ≠ w) :
    ∃ s, IsClopen s ∧ z ∈ s ∧ w ∉ s := by
  have symm {z w : FranklinRajagopalanPoint} (h : ∃ s, IsClopen s ∧ w ∈ s ∧ z ∉ s) :
      ∃ s, IsClopen s ∧ z ∈ s ∧ w ∉ s := by
    obtain ⟨s, hs, hw, hz⟩ := h
    exact ⟨sᶜ, hs.compl, hz, not_not.2 hw⟩
  -- Each point of the Franklin–Rajagopalan space has a clopen neighbourhood missing `infty`.
  have hpt (x : FranklinRajagopalan) : ∃ s, IsClopen s ∧ (x : FranklinRajagopalanPoint) ∈ s ∧
      infty ∉ s := by
    cases x with
    | nat n => exact ⟨_, isClopen_singleton_some_nat n, rfl, by simp⟩
    | index i => exact ⟨_, isClopen_image_downSet i, ⟨_, index_mem_downSet_self i, rfl⟩, by simp⟩
  cases z with
  | infty =>
    cases w with
    | infty => exact absurd rfl h
    | coe y => exact symm (hpt y)
  | coe x =>
    cases w with
    | infty => exact hpt x
    | coe y =>
      have hxy : x ≠ y := fun h' ↦ h (congrArg _ h')
      cases x with
      | nat m =>
        exact ⟨_, isClopen_singleton_some_nat m, rfl, fun h' ↦ hxy (some_injective h'.symm)⟩
      | index i =>
        cases y with
        | nat n => exact symm ⟨_, isClopen_singleton_some_nat n, rfl,
            fun h' ↦ hxy (some_injective h')⟩
        | index j =>
          rcases lt_or_gt_of_ne fun h' ↦ hxy (congrArg index h') with hij | hij
          · refine ⟨_, isClopen_image_downSet i, ⟨_, index_mem_downSet_self i, rfl⟩, ?_⟩
            rintro ⟨y, hy, hyj⟩
            rw [some_inj] at hyj
            subst hyj
            exact hij.not_ge (index_mem_downSet.1 hy)
          · refine symm ⟨_, isClopen_image_downSet j, ⟨_, index_mem_downSet_self j, rfl⟩, ?_⟩
            rintro ⟨y, hy, hyi⟩
            rw [some_inj] at hyi
            subst hyi
            exact hij.not_ge (index_mem_downSet.1 hy)

/-- The space is totally separated: two distinct points are separated by a clopen set. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace FranklinRajagopalanPoint :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun _ _ h ↦ exists_isClopen_mem_notMem h

/-- The space is Hausdorff. -/
instance instT2Space : T2Space FranklinRajagopalanPoint := inferInstance

/-- The space is Urysohn (T₂½). -/
instance instT25Space : T25Space FranklinRajagopalanPoint :=
  TotallySeparatedSpace.t25Space

/-- The space is T₀. -/
example : T0Space FranklinRajagopalanPoint := inferInstance

/-- The space is T₁. -/
example : T1Space FranklinRajagopalanPoint := inferInstance

/-! ### Density -/

/-- Every basic neighbourhood of `infty` contains a natural number. -/
theorem exists_nat_mem_nbhdInfty (i : Index) (F : Finset ℕ) :
    ∃ n, ↑(nat n) ∈ nbhdInfty i F := by
  obtain ⟨n, hn⟩ := ((isTower_shiftedTower.infinite i).sdiff F.finite_toSet).nonempty
  exact ⟨n, some_nat_mem_nbhdInfty.2 hn⟩

/-- The natural numbers are dense. -/
theorem dense_range_some_nat : Dense (range (some ∘ nat)) := by
  intro z
  cases z with
  | infty =>
    refine (mem_closure_iff_nhds_basis hasBasis_nhds_infty).2 fun p _ ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_mem_nbhdInfty p.1 p.2
    exact ⟨_, ⟨n, rfl⟩, hn⟩
  | coe x =>
    rw [range_comp]
    exact mem_closure_image continuous_some.continuousAt (dense_range_nat x)

/-- **The Franklin–Rajagopalan space is an open dense subspace.** -/
theorem denseRange_some : DenseRange some :=
  dense_range_some_nat.mono (range_comp_subset_range _ _)

/-- The space is separable: the natural numbers are a countable dense set. -/
instance instSeparableSpace : SeparableSpace FranklinRajagopalanPoint :=
  ⟨⟨_, countable_range _, dense_range_some_nat⟩⟩

/-! ### Compactness -/

/-- The space is sequentially compact: a sequence either takes the value `infty` infinitely
often, or has a subsequence in the Franklin–Rajagopalan space, which is sequentially compact. -/
instance instSeqCompactSpace : SeqCompactSpace FranklinRajagopalanPoint := by
  refine isSeqCompact_univ_iff.1 ?_
  have h : univ = some '' univ ∪ {infty} := by
    ext z
    cases z with
    | infty => simp
    | coe x => simp
  rw [h]
  exact (isSeqCompact_univ.image continuous_some.seqContinuous).union isSeqCompact_singleton

/-- The space is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace FranklinRajagopalanPoint :=
  inferInstance

/-- The indices form a closed set. -/
theorem isClosed_range_some_index : IsClosed (range (some ∘ index)) := by
  rw [range_comp]
  refine isClosed_image_some (i := Classical.arbitrary _) isClosed_range_index ?_
  exact almostSubset_of_subset fun n ⟨i, hi⟩ ↦ absurd hi (index_ne_nat n i)

/-- The space is not compact: the indices form a closed set which is not compact. -/
theorem not_compactSpace : ¬CompactSpace FranklinRajagopalanPoint := fun _ ↦ by
  have h := isClosed_range_some_index.isCompact
  rw [range_comp, ← isOpenEmbedding_some.isInducing.isCompact_preimage_iff
    (image_subset_range _ _), preimage_image_eq _ some_injective] at h
  exact not_isCompact_range_index h

/-! ### Failure of regularity -/

/-- **The closure of every neighbourhood of `infty` contains a final segment of the indices.** -/
theorem exists_forall_some_index_mem_closure {s : Set FranklinRajagopalanPoint}
    (hs : s ∈ 𝓝 infty) : ∃ α, ∀ β, α < β → ↑(index β) ∈ closure s := by
  obtain ⟨p, -, hp⟩ := hasBasis_nhds_infty.mem_iff.1 hs
  refine ⟨p.1, fun β hβ ↦ mem_closure_iff_nhds.2 fun t ht ↦ ?_⟩
  rw [nhds_some, mem_map] at ht
  obtain ⟨q, hq, hqt⟩ := (hasBasis_nhds_index β).mem_iff.1 ht
  set g : WithBot Index := max q.1 p.1
  have hg : g < β := max_lt hq (WithBot.coe_lt_coe.2 hβ)
  obtain ⟨F', -, hF'⟩ := exists_basic_subset (le_max_left q.1 (p.1 : WithBot Index)) le_rfl q.2
    (i := β)
  have hfin : (cotower p.1 \ lowCotower g).Finite := by
    simpa [almostSubset_iff] using lowCotower_almostSubset (le_max_right q.1 (p.1 : WithBot Index))
  classical
  obtain ⟨n, hn⟩ := exists_nat_mem_basic hg (F' ∪ p.2 ∪ hfin.toFinset)
  have hn' := nat_mem_basic.1 hn
  simp only [Finset.mem_union, Finite.mem_toFinset, Set.mem_sdiff, not_or, not_and, not_not] at hn'
  obtain ⟨-, hng, ⟨hnF', hnp⟩, hnfin⟩ := hn'
  refine ⟨_, hqt (hF' (basic_anti Finset.subset_union_left
    (basic_anti Finset.subset_union_left hn))), hp ?_⟩
  exact some_nat_mem_nbhdInfty.2 ⟨of_not_not fun h ↦ hng (hnfin h), hnp⟩

/-- **`infty` and the closed set of indices have no disjoint neighbourhoods.** -/
theorem not_disjoint_nhds_infty_nhdsSet_range_index :
    ¬Disjoint (𝓝 infty) (𝓝ˢ (range (some ∘ index))) := by
  intro h
  obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.1 h
  obtain ⟨α, hα⟩ := exists_forall_some_index_mem_closure hs
  obtain ⟨β, hβ⟩ := exists_gt α
  have ht' : t ∈ 𝓝 (↑(index β) : FranklinRajagopalanPoint) :=
    mem_nhdsSet_iff_forall.1 ht _ ⟨β, rfl⟩
  obtain ⟨z, hzt, hzs⟩ := mem_closure_iff_nhds.1 (hα β hβ) t ht'
  exact hst.ne_of_mem hzs hzt rfl

/-- **The space is not regular**: `infty` cannot be separated from the closed set of
indices. -/
theorem not_regularSpace : ¬RegularSpace FranklinRajagopalanPoint := fun _ ↦ by
  refine not_disjoint_nhds_infty_nhdsSet_range_index (disjoint_nhds_nhdsSet.2 ?_)
  rw [isClosed_range_some_index.closure_eq]
  rintro ⟨i, hi⟩
  exact some_ne_infty _ hi

/-! ### First countability -/

/-- **The space is not first countable**, in ZFC: countably many basic neighbourhoods of `infty`
come from indices bounded by some `β`, and none of them lies in `nbhdInfty β ∅`, since the tower
is strictly almost decreasing. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology FranklinRajagopalanPoint := by
  intro _
  obtain ⟨U, hU⟩ := (𝓝 infty).exists_antitone_basis
  choose p _ hp using fun k ↦ hasBasis_nhds_infty.mem_iff.1 (hU.mem k)
  obtain ⟨β, hβ⟩ := exists_forall_lt_of_countable_towerLength (countable_range fun k ↦ (p k).1)
  obtain ⟨k, -, hk⟩ := hU.toHasBasis.mem_iff.1 (nbhdInfty_mem_nhds β ∅)
  have hsub : shiftedTower (p k).1 \ shiftedTower β ⊆ (p k).2 := by
    intro n hn
    by_contra h
    exact hn.2 (some_nat_mem_nbhdInfty.1 (hk (hp k (some_nat_mem_nbhdInfty.2 ⟨hn.1, h⟩)))).1
  exact isTower_shiftedTower.infinite_sdiff_of_lt (hβ _ ⟨k, rfl⟩) ((p k).2.finite_toSet.subset hsub)

/-! ### Weak local compactness -/

/-- A Hausdorff weakly locally compact space is regular (Mathlib's instances). -/
example {X : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X := inferInstance

/-- The space is not weakly locally compact: it is Hausdorff but not regular. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace FranklinRajagopalanPoint :=
  fun _ ↦ not_regularSpace inferInstance

/-- **`infty` has no compact neighbourhood**; every other point has one. -/
theorem not_exists_isCompact_mem_nhds_infty :
    ¬∃ K : Set FranklinRajagopalanPoint, IsCompact K ∧ K ∈ 𝓝 infty := by
  rintro ⟨K, hK, hKn⟩
  refine not_weaklyLocallyCompactSpace ⟨fun z ↦ ?_⟩
  cases z with
  | infty => exact ⟨K, hK, hKn⟩
  | coe x =>
    obtain ⟨L, hL, hLn⟩ := exists_compact_mem_nhds x
    exact ⟨_, hL.image continuous_some, isOpenEmbedding_some.isOpenMap.image_mem_nhds hLn⟩

/-! ### The remaining properties -/

/-- The space is not normal: a normal T₁ space is regular. -/
theorem not_normalSpace : ¬NormalSpace FranklinRajagopalanPoint := fun _ ↦
  not_regularSpace regularSpace_of_t1Space_of_normalSpace

/-- The space is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace FranklinRajagopalanPoint := fun _ ↦
  not_regularSpace inferInstance

/-- The space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace FranklinRajagopalanPoint := fun _ ↦
  not_normalSpace inferInstance

/-- The space is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinRajagopalanPoint := fun _ ↦
  not_normalSpace inferInstance

/-- The space is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace FranklinRajagopalanPoint := fun _ ↦
  not_regularSpace inferInstance

/-- The space is not Lindelöf: a countably compact Lindelöf space is compact. -/
theorem not_lindelofSpace : ¬LindelofSpace FranklinRajagopalanPoint := fun _ ↦
  not_compactSpace LindelofSpace.compactSpace

/-- The space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace FranklinRajagopalanPoint := fun _ ↦
  not_lindelofSpace inferInstance

/-- The space is not second countable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology FranklinRajagopalanPoint :=
  fun _ ↦ not_firstCountableTopology inferInstance

end FranklinRajagopalanPoint

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Order
open scoped TopologyByExample

/-! ### The point at infinity -/

namespace FranklinRajagopalanPoint

open FranklinRajagopalan

/-- **The space is scattered**: a set meeting the Franklin–Rajagopalan space, an open scattered
subspace, has a point isolated in it, and otherwise it is `{infty}`. -/
instance instScatteredSpace : ScatteredSpace FranklinRajagopalanPoint := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases h : (s ∩ range some).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding isOpenEmbedding_some h
  · obtain ⟨z, hz⟩ := hs
    have hinf : s ⊆ {infty} := fun w hw ↦ by
      cases w with
      | infty => rfl
      | coe x => exact absurd ⟨_, hw, x, rfl⟩ h
    exact ⟨z, hz, univ, univ_mem, fun w hw ↦ (hinf hw.2).trans (hinf hz).symm⟩

/-- **The space is not semiregular.** If `V` is regular open and contains `infty`, it contains a
basic neighbourhood `nbhdInfty α F` of `infty`, and its closure contains every index above some
`α'`. For an index `β` above both, a basic set at `β` with lower bound `max α' α`, less finitely
many natural numbers, has its indices in the closure of `V` and its natural numbers in
`nbhdInfty α F`; so `β` lies in the interior of the closure of `V`, which is `V`. Since a basic
neighbourhood of `infty` contains no index, no regular open set containing `infty` lies inside
one. -/
theorem not_semiregularSpace : ¬SemiregularSpace FranklinRajagopalanPoint := by
  intro hX
  let α₀ : Index := Classical.arbitrary _
  obtain ⟨v, hv, hinf, hvN⟩ :=
    (semiregularSpace_iff_isRegularOpen.1 hX).mem_nhds_iff.1 (nbhdInfty_mem_nhds α₀ ∅)
  have hv' : IsRegularOpen v := hv
  have hvn : v ∈ 𝓝 infty := hv'.isOpen.mem_nhds hinf
  obtain ⟨p, -, hp⟩ := hasBasis_nhds_infty.mem_iff.1 hvn
  obtain ⟨α, hα⟩ := exists_forall_some_index_mem_closure hvn
  obtain ⟨β, hβ⟩ := exists_gt (max α p.1)
  have hfin : (shiftedTower (max α p.1) \ shiftedTower p.1).Finite :=
    almostSubset_iff.1 (isTower_shiftedTower.almostSubset_of_le (le_max_right α p.1))
  classical
  have hsub : basic (max α p.1 : Index) β (p.2 ∪ hfin.toFinset) ⊆ some ⁻¹' closure v := by
    intro x hx
    cases x with
    | nat n =>
      rw [nat_mem_basic, lowCotower_coe] at hx
      obtain ⟨-, hng, hnF⟩ := hx
      have hn : n ∈ shiftedTower (max α p.1) := by simpa [cotower] using hng
      have h₁ : n ∉ p.2 := fun h ↦ hnF (Finset.mem_union_left _ h)
      have h₂ : n ∈ shiftedTower p.1 := by_contra fun h ↦
        hnF (Finset.mem_union_right _ (hfin.mem_toFinset.2 ⟨hn, h⟩))
      exact subset_closure (hp (some_nat_mem_nbhdInfty.2 ⟨h₂, h₁⟩))
    | index j =>
      rw [index_mem_basic, WithBot.coe_lt_coe] at hx
      exact hα j ((le_max_left α p.1).trans_lt hx.1)
  have hmem : (↑(index β) : FranklinRajagopalanPoint) ∈ interior (closure v) := by
    rw [mem_interior_iff_mem_nhds, nhds_some, mem_map]
    exact mem_of_superset (basic_mem_nhds (WithBot.coe_lt_coe.2 hβ) _) hsub
  rw [isRegularOpen_iff.1 hv'] at hmem
  exact some_index_notMem_nbhdInfty α₀ β ∅ (hvN hmem)

end FranklinRajagopalanPoint

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.InjectiveMAD
section _Consolidated_005

/-!
# A sequential countably compact space with injectively labelled almost disjoint blocks

On a set of cardinality continuum, choose a maximal almost disjoint family of countably
infinite blocks. Assign distinct labels in the underlying set to all blocks. Take the finest
topology making each block converge to its label along the cofinite filter.

Injectivity makes the space locally countable. Compact sets therefore meet only finitely
many blocks infinitely often, by a diagonal argument. This gives a countable test for
compactness of closures, although some points have no compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.InjectiveMAD

/-- A carrier of size continuum. -/
@[ext]
structure Space where
  /-- The subset of the naturals coding a point. -/
  bits : Set ℕ

private theorem uncountable_univ : ¬(univ : Set Space).Countable := by
  intro h
  obtain ⟨f, hf⟩ := h.exists_eq_range ⟨⟨∅⟩, trivial⟩
  apply Function.cantor_surjective (Space.bits ∘ f)
  intro s
  obtain ⟨n, hn⟩ := hf ▸ (mem_univ (Space.mk s) : Space.mk s ∈ univ)
  exact ⟨n, congrArg Space.bits hn⟩

/-- Almost disjoint families of countably infinite subsets of the carrier. -/
def AlmostDisjoint (F : Set (Set Space)) : Prop :=
  (∀ A ∈ F, A.Countable ∧ A.Infinite) ∧ F.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- Zorn’s lemma provides a maximal family. -/
theorem exists_family : ∃ F, Maximal AlmostDisjoint F := by
  refine zorn_subset {F | AlmostDisjoint F} ?_
  intro c hc hch
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro A ⟨s, hs, hAs⟩
    exact (hc hs).1 A hAs
  · rintro A ⟨s, hs, hAs⟩ B ⟨t, ht, hBt⟩ hne
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 (h hAs) hBt hne
    · exact (hc hs).2 hAs (h hBt) hne

/-- Fix a maximal family. -/
def family := exists_family.choose

/-- A block of the family. -/
abbrev Block := ↥family

/-- Every block is countable. -/
theorem countable_block (A : Block) : A.val.Countable :=
  (exists_family.choose_spec.1.1 _ A.property).1

/-- Every block is infinite. -/
theorem infinite_block (A : Block) : A.val.Infinite :=
  (exists_family.choose_spec.1.1 _ A.property).2

/-- Distinct blocks meet in only finitely many points. -/
theorem finite_inter {A B : Block} (h : A ≠ B) : (A.val ∩ B.val).Finite :=
  exists_family.choose_spec.1.2 A.property B.property (mt Subtype.ext h)

/-- Every infinite set meets some block in infinitely many points. -/
theorem meets_infinite {s : Set Space} (hs : s.Infinite) :
    ∃ A : Block, (A.val ∩ s).Infinite := by
  obtain ⟨t, hts, htc, hti⟩ := hs.exists_subset_countable_infinite
  by_contra! hn
  have ht (A : Set Space) (ha : A ∈ family) : (A ∩ t).Finite :=
    (hn ⟨A, ha⟩).subset (inter_subset_inter_right _ hts)
  have h : AlmostDisjoint (insert t family) := by
    constructor
    · rintro A (rfl | ha)
      · exact ⟨htc, hti⟩
      exact exists_family.choose_spec.1.1 A ha
    · rintro A (rfl | ha) B (rfl | hb) hne
      · exact (hne rfl).elim
      · rw [inter_comm]; exact ht B hb
      · exact ht A ha
      exact exists_family.choose_spec.1.2 ha hb hne
  have hm : t ∈ family := exists_family.choose_spec.2 h (subset_insert _ _) (mem_insert _ _)
  exact hti (by simpa using ht t hm)

private theorem infinite_blocks : (univ : Set Block).Infinite := by
  intro h
  have hc : (⋃ A : Block, A.val).Countable := by
    have : Finite Block := finite_univ_iff.mp h
    exact countable_iUnion countable_block
  have he : (⋃ A : Block, A.val)ᶜ.Finite := by
    by_contra! hi
    obtain ⟨A, hA⟩ := meets_infinite hi
    exact hA (finite_empty.subset fun x hx ↦ hx.2 (mem_iUnion.mpr ⟨A, hx.1⟩))
  exact uncountable_univ (by simpa only [union_compl_self] using hc.union he.countable)

/-- Enumerate the members of a block. -/
def enumerate (A : Block) : ℕ → Space :=
  ((countable_block A).exists_eq_range (infinite_block A).nonempty).choose

private theorem range_enumerate (A : Block) : range (enumerate A) = A.val :=
  ((countable_block A).exists_eq_range (infinite_block A).nonempty).choose_spec.symm

/-- Encode the sequence enumerating a block as a single point. -/
def label (A : Block) : Space :=
  ⟨{n | n.unpair.2 ∈ (enumerate A n.unpair.1).bits}⟩

/-- Different blocks have different labels. -/
theorem label_injective : Function.Injective label := by
  intro A B h
  have he : enumerate A = enumerate B := by
    funext i
    ext j
    have hm := Set.ext_iff.mp (congrArg Space.bits h) (Nat.pair i j)
    simpa [label] using hm
  exact Subtype.ext (by rw [← range_enumerate, ← range_enumerate, he])

/-- An open set containing a label contains all but finitely many points of its block. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ A : Block, label A ∈ U → (A.val \ U).Finite
  isOpen_univ _ _ := by simp
  isOpen_inter U V hu hv A hx := by
    refine ((hu A hx.1).union (hv A hx.2)).subset ?_
    exact fun _ h ↦ (not_and_or.mp h.2).imp (And.intro h.1) (And.intro h.1)
  isOpen_sUnion S h A ha := by
    obtain ⟨U, hu, hx⟩ := ha
    exact (h U hu A hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

instance : T1Space Space where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro A _
    exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

/-- Infinite intersections with a block force its label into the closure. -/
theorem label_accPt {s : Set Space} {A : Block} (h : (A.val ∩ s).Infinite) :
    AccPt (label A) (𝓟 s) := by
  apply accPt_iff_nhds.mpr
  intro U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, hn⟩ := h.exists_notMem_finite ((hv A hx).insert (label A))
  exact ⟨y, ⟨hvu (by_contra fun h' ↦ hn (Or.inr ⟨hy.1, h'⟩)), hy.2⟩, fun he ↦ hn (Or.inl he)⟩

instance instCountablyCompactSpace : CountablyCompactSpace Space where
  isCountablyCompact_univ := by
    apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
    intro s _ hs
    obtain ⟨A, ha⟩ := meets_infinite hs
    exact ⟨_, mem_univ _, label_accPt ha⟩

/-- The cofinite filter on each block converges to its label. -/
theorem tendsto_block (A : Block) :
    Tendsto (Subtype.val : A.val → Space) cofinite (𝓝 (label A)) := by
  intro U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  refine ((hv A hx).preimage Subtype.val_injective.injOn).subset ?_
  exact fun x hn ↦ ⟨x.property, fun h ↦ hn (hvu h)⟩

/-- Completed blocks are compact. -/
theorem compact_block (A : Block) : IsCompact (insert (label A) A.val) := by
  simpa using (tendsto_block A).isCompact_insert_range_of_cofinite

/-- A sequentially closed set includes the labels of every block it meets infinitely often. -/
instance instSequentialSpace : SequentialSpace Space where
  isClosed_of_seq s hs := by
    apply isOpen_compl_iff.mp
    intro A ha
    by_contra! hi
    let e := hi.natEmbedding
    let g (n : ℕ) : A.val := ⟨(e n).val, (e n).property.1⟩
    have hg : Function.Injective g := fun _ _ h ↦
      e.injective (Subtype.ext (congrArg (fun y : A.val ↦ y.val) h))
    apply ha
    exact hs (fun n ↦ not_not.mp (e n).property.2)
      ((tendsto_block A).comp (hg.tendsto_cofinite.mono_left atTop_le_cofinite))

/-- Every subset of a block is closed after adjoining the assigned label. -/
theorem closed_insert_label {A : Block} {s : Set Space} (hs : s ⊆ A.val) :
    IsClosed (insert (label A) s) := by
  apply isOpen_compl_iff.mp
  intro B hb
  have he : B ≠ A := fun h ↦ hb (Or.inl (congrArg label h))
  refine ((finite_inter he).insert (label A)).subset ?_
  intro x hx
  exact (not_not.mp hx.2).imp id fun h ↦ ⟨hx.1, hs h⟩

private theorem limit_eq_label {u : ℕ → Space} {x : Space} (hu : Tendsto u atTop (𝓝 x))
    {A : Block} (h : (A.val ∩ range u).Infinite) : x = label A := by
  by_contra hn
  have hc := closed_insert_label (A := A) (show A.val \ {x} ⊆ A.val from sdiff_subset)
  have hx : x ∉ insert (label A) (A.val \ {x}) := fun h ↦ h.elim hn fun h ↦ h.2 rfl
  obtain ⟨n, hₙ⟩ := eventually_atTop.mp (hu (hc.isOpen_compl.mem_nhds hx))
  apply h
  refine (((finite_Iio n).image u).insert x).subset ?_
  rintro _ ⟨ha, i, rfl⟩
  by_cases hi : i < n
  · exact Or.inr (mem_image_of_mem u hi)
  exact Or.inl (by_contra fun he ↦ hₙ i (not_lt.mp hi) (Or.inr ⟨ha, he⟩))

instance : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto {u x y} hx hy := by
    by_cases h : (range u).Finite
    · have hne (z : Space) (hz : Tendsto u atTop (𝓝 z)) : ∀ᶠ i in atTop, u i = z := by
        have hc := (h.subset (show range u \ {z} ⊆ range u from sdiff_subset)).isClosed
        filter_upwards [hz (hc.isOpen_compl.mem_nhds (show z ∉ range u \ {z} from fun h ↦ h.2 rfl))]
          with i hi
        exact by_contra fun hn ↦ hi ⟨mem_range_self i, hn⟩
      obtain ⟨_, h₁, h₂⟩ := ((hne x hx).and (hne y hy)).exists
      exact h₁.symm.trans h₂
    obtain ⟨A, hA⟩ := meets_infinite h
    exact (limit_eq_label hx hA).trans (limit_eq_label hy hA).symm

instance instKCSpace : KCSpace Space := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace

private def expand (s : Set Space) : Set Space :=
  s ∪ ⋃ A ∈ label ⁻¹' s, A.val

private theorem countable_expand {s : Set Space} (hs : s.Countable) : (expand s).Countable :=
  hs.union ((hs.preimage label_injective).biUnion fun A _ ↦ countable_block A)

/-- Starting with a singleton, repeatedly add all blocks whose labels have been reached. -/
theorem countable_open (x : Space) : ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  let T : ℕ → Set Space := Nat.rec {x} (fun _ ↦ expand)
  refine ⟨⋃ n, T n, ?_, mem_iUnion.mpr ⟨0, rfl⟩, countable_iUnion ?_⟩
  · intro A ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    refine finite_empty.subset fun y hy ↦ ?_
    exact hy.2 (mem_iUnion.mpr ⟨n + 1, Or.inr (mem_biUnion (x := A) hn hy.1)⟩)
  · intro n
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact countable_expand ih

/-- Compact sets have finite covers by countable open sets. -/
theorem countable_of_compact {s : Set Space} (hs : IsCompact s) : s.Countable := by
  choose U ho hm hc using countable_open
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  exact (t.finite_toSet.countable.biUnion (fun x _ ↦ hc x)).mono ht

/-- The uncountable carrier cannot be compact. -/
theorem not_compactSpace : ¬ CompactSpace Space :=
  fun h ↦ uncountable_univ (countable_of_compact h.isCompact_univ)

/-- The blocks meeting the given set infinitely often. -/
def support (s : Set Space) : Set Block := {A | (A.val ∩ s).Infinite}

/-- Diagonalisation against a putative countably infinite list of supporting blocks. -/
theorem finite_support_of_countable {s : Set Space} (h : (support s).Countable) :
    (support s).Finite := by
  by_contra! hi
  have : Countable (support s) := h.to_subtype
  have : Infinite (support s) := hi.to_subtype
  let e := Classical.choice (inferInstance : Nonempty (ℕ ≃ ↥(support s)))
  let A (n : ℕ) := (e n).val
  have hiA : Function.Injective A := Subtype.val_injective.comp e.injective
  have step (n : ℕ) : ∃ x ∈ (A n).val ∩ s, ∀ m < n, x ∉ (A m).val := by
    have hf : (⋃ m ∈ Iio n, (A n).val ∩ (A m).val).Finite :=
      (finite_Iio n).biUnion fun m hm ↦ finite_inter (hiA.ne (show m < n from hm).ne')
    obtain ⟨x, hx, hn⟩ := (show ((A n).val ∩ s).Infinite from
      (e n).property).exists_notMem_finite hf
    exact ⟨x, hx, fun m hm hy ↦ hn (mem_biUnion hm ⟨hx.1, hy⟩)⟩
  choose u hu hne using step
  have huinj : Function.Injective u := by
    intro i j he
    rcases lt_trichotomy i j with hlt | heq | hgt
    · exact (hne j i hlt (he ▸ (hu i).1)).elim
    · exact heq
    exact (hne i j hgt (he.symm ▸ (hu j).1)).elim
  obtain ⟨B, hb⟩ := meets_infinite (infinite_range_of_injective huinj)
  have hb' : B ∈ support s :=
    hb.mono (inter_subset_inter_right _ (range_subset_iff.mpr fun n ↦ (hu n).2))
  obtain ⟨n, hn⟩ := e.surjective ⟨B, hb'⟩
  have he : A n = B := congrArg Subtype.val hn
  apply hb
  refine ((finite_Iic n).image u).subset ?_
  rintro _ ⟨ha, i, rfl⟩
  exact mem_image_of_mem _ (show i ≤ n from le_of_not_gt fun hi ↦ hne i n hi (he.symm ▸ ha))

/-- A compact set contains the labels of its supporting blocks, so there are at most
countably many and hence only finitely many. -/
theorem finite_support_of_compact {s : Set Space} (hs : IsCompact s) : (support s).Finite := by
  apply finite_support_of_countable
  refine ((countable_of_compact hs).preimage label_injective).mono fun A ha ↦ ?_
  exact isClosed_iff_accPt.mp (KCSpace.isClosed_of_isCompact _ hs) _ (label_accPt ha)

/-- A set with finite support lies in a compact set formed by finitely many completed
blocks and finitely many extra points. -/
theorem compact_closure_of_finite_support {s : Set Space} (h : (support s).Finite) :
    IsCompact (closure s) := by
  let K := ⋃ A ∈ support s, insert (label A) A.val
  have hk : IsCompact K := h.isCompact_biUnion fun A _ ↦ compact_block A
  have hf : (s \ K).Finite := by
    by_contra! hi
    obtain ⟨A, ha⟩ := meets_infinite hi
    have hA : A ∈ support s := ha.mono (inter_subset_inter_right _ sdiff_subset)
    exact ha (finite_empty.subset fun _ hx ↦ hx.2.2 (mem_biUnion hA (Or.inr hx.1)))
  have hc := hk.union hf.isCompact
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal
    (fun _ hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩)
    (KCSpace.isClosed_of_isCompact _ hc))

/-- If the closure fails to be compact, countably many supporting blocks already witness it. -/
theorem compact_closure_of_countable (s : Set Space)
    (h : ∀ C ⊆ s, C.Countable → IsCompact (closure C)) : IsCompact (closure s) := by
  apply compact_closure_of_finite_support
  by_contra! hi
  obtain ⟨T, hT, htc, hti⟩ := hi.exists_subset_countable_infinite
  let C := ⋃ A ∈ T, A.val ∩ s
  have hs : C ⊆ s := iUnion₂_subset fun _ _ ↦ inter_subset_right
  have hc : C.Countable := htc.biUnion fun A _ ↦ (countable_block A).mono inter_subset_left
  apply hti
  refine (finite_support_of_compact (h C hs hc)).subset fun A ha ↦ ?_
  refine (show (A.val ∩ s).Infinite from hT ha).mono ?_
  exact fun x hx ↦ ⟨hx.1, subset_closure (mem_biUnion ha hx)⟩

/-- Some block meets the labels infinitely often. A neighbourhood of its label contains
infinitely many labels, so has infinite support. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  have hl : (range label).Infinite := by
    simpa only [image_univ] using infinite_blocks.image label_injective.injOn
  obtain ⟨A, ha⟩ := meets_infinite hl
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (label A)
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hn
  apply ha
  refine ((ho A hm).union ((finite_support_of_compact hk).image label)).subset ?_
  rintro _ ⟨hx, B, rfl⟩
  by_cases hb : label B ∈ U
  · right
    refine ⟨B, ?_, rfl⟩
    apply ((infinite_block B).sdiff (ho B hb)).mono
    exact fun _ hy ↦ ⟨hy.1, hu (by_contra fun hn ↦ hy.2 ⟨hy.1, hn⟩)⟩
  exact Or.inl ⟨hx, hb⟩

end TopologyByExample.InjectiveMAD

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PsiSpace
section _Consolidated_006

/-!
# Spaces associated to almost disjoint families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- The naturals together with one additional point for each member of a family of subsets. -/
inductive PsiSpace (𝒜 : Set (Set ℕ))
  /-- An isolated natural-number point. -/
  | nat (n : ℕ)
  /-- The point attached to a member of the family. -/
  | point (A : 𝒜)

namespace PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- Every family space contains the natural point zero. -/
instance nonempty : Nonempty (PsiSpace 𝒜) := ⟨nat 0⟩

/-- Open sets contain a cofinite tail of every family member whose added point they contain. -/
instance : TopologicalSpace (PsiSpace 𝒜) where
  IsOpen U := ∀ A : 𝒜, point A ∈ U → (A.val \ nat ⁻¹' U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    intro A hA
    simpa only [preimage_inter, sdiff_inter] using (hU A hA.1).union (hV A hA.2)
  isOpen_sUnion S hS := by
    intro A hA
    obtain ⟨U, hUS, hAU⟩ := hA
    apply (hS U hUS A hAU).subset
    intro n hn
    exact ⟨hn.1, fun h => hn.2 ⟨U, hUS, h⟩⟩

/-- The defining criterion for openness. -/
theorem isOpen_iff {U : Set (PsiSpace 𝒜)} :
    IsOpen U ↔ ∀ A : 𝒜, point A ∈ U → (A.val \ nat ⁻¹' U).Finite := Iff.rfl

/-- Natural-number points are isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set (PsiSpace 𝒜)) := by
  intro A hA
  simp at hA

/-- A basic neighbourhood of an added point, after omitting finitely many natural points. -/
def basic (A : 𝒜) (F : Finset ℕ) : Set (PsiSpace 𝒜) :=
  {point A} ∪ nat '' (A.val \ (F : Set ℕ))

/-- The added point belongs to each of its basic neighbourhoods. -/
theorem mem_basic (A : 𝒜) (F : Finset ℕ) : point A ∈ basic A F :=
  Or.inl rfl

/-- No other added point belongs to a basic neighbourhood. -/
theorem inr_mem_basic_iff {A B : 𝒜} {F : Finset ℕ} :
    point B ∈ basic A F ↔ B = A := by
  simp [basic]

/-- The natural points in a basic neighbourhood are precisely the specified tail. -/
theorem inl_mem_basic_iff {A : 𝒜} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic A F ↔ n ∈ A.val ∧ n ∉ F := by
  simp [basic]

/-- Basic neighbourhoods are open, without any almost-disjointness assumption. -/
theorem isOpen_basic (A : 𝒜) (F : Finset ℕ) : IsOpen (basic A F) := by
  intro B hB
  have hBA := inr_mem_basic_iff.mp hB
  subst B
  apply F.finite_toSet.subset
  intro n hn
  by_contra hnF
  exact hn.2 (inl_mem_basic_iff.mpr ⟨hn.1, hnF⟩)

/-- Every open neighbourhood of an added point contains a basic neighbourhood. -/
theorem exists_basic_subset {A : 𝒜} {U : Set (PsiSpace 𝒜)}
    (hU : IsOpen U) (hA : point A ∈ U) : ∃ F : Finset ℕ, basic A F ⊆ U := by
  classical
  let F := (hU A hA).toFinset
  refine ⟨F, ?_⟩
  intro x hx
  rcases hx with hx | ⟨n, hn, rfl⟩
  · simpa only [mem_singleton_iff.mp hx] using hA
  · by_contra hnu
    exact hn.2 (by simpa [F] using (show n ∈ A.val \ nat ⁻¹' U from ⟨hn.1, hnu⟩))

/-- Every singleton is closed in the family space. -/
instance t1Space : T1Space (PsiSpace 𝒜) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  cases x with
  | nat n =>
    intro A hA
    apply (finite_singleton n).subset
    intro m hm
    simpa using not_not.mp hm.2
  | point B =>
    intro A hA
    convert finite_empty (α := ℕ) using 1
    ext n
    simp

/-- If every family member is infinite, the natural-number points are dense. -/
theorem denseRange_nat (h𝒜 : ∀ A ∈ 𝒜, A.Infinite) :
    DenseRange (nat : ℕ → PsiSpace 𝒜) := by
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  cases x with
  | nat n => exact ⟨nat n, hx, ⟨n, rfl⟩⟩
  | point A =>
    obtain ⟨n, hnA, hn⟩ := (h𝒜 A.val A.property).exists_notMem_finite (hU A hx)
    have hnu : nat n ∈ U := by
      by_contra h
      exact hn ⟨hnA, h⟩
    exact ⟨nat n, hnu, ⟨n, rfl⟩⟩

/-- An infinite-member family space is separable. -/
theorem separableSpace (h𝒜 : ∀ A ∈ 𝒜, A.Infinite) : SeparableSpace (PsiSpace 𝒜) :=
  SeparableSpace.of_denseRange nat (denseRange_nat h𝒜)

/-- Almost-disjoint family members have disjoint basic neighbourhoods. -/
theorem disjoint_basic_of_finite_inter {A B : 𝒜} (hAB : A ≠ B)
    (hfin : (A.val ∩ B.val).Finite) :
    Disjoint (basic A hfin.toFinset) (basic B ∅) := by
  classical
  apply Set.disjoint_left.mpr
  intro x hx hy
  cases x with
  | nat n =>
    have hnA := inl_mem_basic_iff.mp hx
    have hnB := inl_mem_basic_iff.mp hy
    exact hnA.2 (by simpa using (show n ∈ A.val ∩ B.val from ⟨hnA.1, hnB.1⟩))
  | point C =>
    exact hAB ((inr_mem_basic_iff.mp hx).symm.trans (inr_mem_basic_iff.mp hy))

/-- An almost-disjoint family produces a Hausdorff space. -/
theorem t2Space (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite) : T2Space (PsiSpace 𝒜) := by
  classical
  constructor
  intro x y hxy
  cases x with
  | nat n =>
    cases y with
    | nat m =>
      exact ⟨{nat n}, {nat m}, isOpen_singleton_nat n, isOpen_singleton_nat m,
        rfl, rfl, disjoint_singleton.mpr hxy⟩
    | point A =>
      refine ⟨{nat n}, basic A {n}, isOpen_singleton_nat n, isOpen_basic A {n},
        rfl, mem_basic A {n}, ?_⟩
      exact disjoint_singleton_left.mpr (by simp [inl_mem_basic_iff])
  | point A =>
    cases y with
    | nat n =>
      refine ⟨basic A {n}, {nat n}, isOpen_basic A {n}, isOpen_singleton_nat n,
        mem_basic A {n}, rfl, ?_⟩
      exact disjoint_singleton_right.mpr (by simp [inl_mem_basic_iff])
    | point B =>
      have hAB : A ≠ B := fun h => hxy (congrArg point h)
      have hfin := h𝒜 A.property B.property (fun h => hAB (Subtype.ext h))
      exact ⟨basic A hfin.toFinset, basic B ∅, isOpen_basic A _, isOpen_basic B _,
        mem_basic A _, mem_basic B _, disjoint_basic_of_finite_inter hAB hfin⟩

/-- A neighbourhood of an added point contains one of its finite-tail basic sets. -/
theorem mem_nhds_point_iff {A : 𝒜} {U : Set (PsiSpace 𝒜)} :
    U ∈ 𝓝 (point A) ↔ ∃ F : Finset ℕ, basic A F ⊆ U := by
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, hAV⟩ := mem_nhds_iff.mp hU
    obtain ⟨F, hF⟩ := exists_basic_subset hV hAV
    exact ⟨F, hF.trans hVU⟩
  · rintro ⟨F, hF⟩
    exact mem_of_superset ((isOpen_basic A F).mem_nhds (mem_basic A F)) hF

/-- The finite-tail sets are a countable neighbourhood basis at an added point. -/
theorem nhds_point_hasBasis (A : 𝒜) :
    (𝓝 (point A)).HasBasis (fun _ : Finset ℕ => True) (basic A) := by
  constructor
  intro U
  simp only [mem_nhds_point_iff, true_and]

/-- Every family space is first countable. -/
instance firstCountableTopology : FirstCountableTopology (PsiSpace 𝒜) where
  nhds_generated_countable x := by
    cases x with
    | nat n =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_singleton_nat n)]
      infer_instance
    | point A => exact (nhds_point_hasBasis A).isCountablyGenerated

/-- The cofinite filter on a tail converges to its attached point. -/
theorem tendsto_nat_cofinite (A : 𝒜) (F : Finset ℕ) :
    Tendsto (fun n : (A.val \ (F : Set ℕ) : Set ℕ) => nat n.val) cofinite (𝓝 (point A)) := by
  classical
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨G, hG⟩ := mem_nhds_point_iff.mp hU
  apply mem_cofinite.mpr
  apply (G.finite_toSet.preimage Subtype.val_injective.injOn).subset
  intro n hn
  by_contra hnG
  exact hn (hG (inl_mem_basic_iff.mpr ⟨n.property.1, hnG⟩))

/-- Every basic neighbourhood of an added point is compact. -/
theorem isCompact_basic (A : 𝒜) (F : Finset ℕ) : IsCompact (basic A F) := by
  have h := (tendsto_nat_cofinite A F).isCompact_insert_range_of_cofinite
  convert h using 1
  ext x
  simp [basic, Set.mem_range, Set.mem_image]

/-- Every family space has a compact neighbourhood at each point. -/
instance weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (PsiSpace 𝒜) where
  exists_compact_mem_nhds x := by
    cases x with
    | nat n => exact ⟨{nat n}, isCompact_singleton,
        (isOpen_singleton_nat n).mem_nhds rfl⟩
    | point A => exact ⟨basic A ∅, isCompact_basic A ∅,
        (isOpen_basic A ∅).mem_nhds (mem_basic A ∅)⟩

/-- Under almost-disjointness, the compact basic neighbourhoods are clopen. -/
theorem isClopen_basic (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite)
    (A : 𝒜) (F : Finset ℕ) : IsClopen (basic A F) := by
  let := t2Space h𝒜
  exact ⟨(isCompact_basic A F).isClosed, isOpen_basic A F⟩

/-- Almost-disjoint family spaces are zero-dimensional. -/
theorem zeroDimensionalSpace (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite) :
    ZeroDimensionalSpace (PsiSpace 𝒜) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  refine ⟨fun U => ⟨fun hU => ?_, ?_⟩⟩
  · cases x with
    | nat n =>
      exact ⟨{nat n}, ⟨⟨isClosed_singleton, isOpen_singleton_nat n⟩, rfl⟩,
        singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩
    | point A =>
      obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hU
      exact ⟨basic A F, ⟨isClopen_basic h𝒜 A F, mem_basic A F⟩, hF⟩
  · rintro ⟨V, ⟨hV, hxV⟩, hVU⟩
    exact mem_of_superset (hV.isOpen.mem_nhds hxV) hVU

/-- Every subset of the added-point set is closed. -/
theorem isClosed_image_point (S : Set 𝒜) : IsClosed (point '' S) := by
  apply isOpen_compl_iff.mp
  intro A hA
  convert finite_empty (α := ℕ) using 1
  ext n
  simp

/-- The added points form a closed discrete subspace. -/
theorem isClosedEmbedding_point [TopologicalSpace 𝒜] [DiscreteTopology 𝒜] :
    IsClosedEmbedding (point : 𝒜 → PsiSpace 𝒜) :=
  .of_continuous_injective_isClosedMap continuous_of_discreteTopology
    (fun _ _ h => point.inj h) (fun S _ => isClosed_image_point S)

/-- The subset consisting of all the added points. -/
def addedPoints : Set (PsiSpace 𝒜) := range point

/-- The added-point set is closed. -/
theorem isClosed_addedPoints : IsClosed (addedPoints (𝒜 := 𝒜)) := by
  simpa only [image_univ, addedPoints] using isClosed_image_point (𝒜 := 𝒜) univ

/-- The subspace of added points has the discrete topology. -/
instance discreteTopology_addedPoints : DiscreteTopology (addedPoints (𝒜 := 𝒜)) := by
  let : TopologicalSpace 𝒜 := ⊥
  let : DiscreteTopology 𝒜 := ⟨rfl⟩
  exact isDiscrete_iff_discreteTopology.mp isClosedEmbedding_point.isInducing.isDiscrete_range

/-- Only the natural points lie outside the added-point set. -/
theorem countable_compl_addedPoints : (addedPoints (𝒜 := 𝒜))ᶜ.Countable := by
  have he : (addedPoints (𝒜 := 𝒜))ᶜ = range nat := by
    ext x
    cases x <;> simp [addedPoints]
  rw [he]
  exact countable_range _

/-- Every family space is countably metacompact. -/
instance countablyMetacompactSpace : CountablyMetacompactSpace (PsiSpace 𝒜) :=
  countablyMetacompactSpace_of_closed_discrete_countable_compl isClosed_addedPoints
    (isDiscrete_iff_discreteTopology.mpr inferInstance) countable_compl_addedPoints

/-- Every nonempty subset of a family space has an isolated point. -/
instance scatteredSpace : ScatteredSpace (PsiSpace 𝒜) := by
  refine ⟨fun s hs => eq_empty_iff_forall_notMem.mpr fun z hz => ?_⟩
  have hnat (n : ℕ) (hn : nat n ∈ s) : False := by
    obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hn) _
      ((isOpen_singleton_nat n).mem_nhds rfl)
    exact hne hy
  cases z with
  | nat n => exact hnat n hz
  | point A =>
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hz) _
      ((isOpen_basic A ∅).mem_nhds (mem_basic A ∅))
    cases y with
    | nat n => exact hnat n hys
    | point B => exact hne (congrArg point (inr_mem_basic_iff.mp hy))

end PsiSpace
end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.PsiPseudocompact
section _Consolidated_007

/-!
# Pseudocompactness of the maximal almost-disjoint family space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- Maximality bounds every continuous real function on the natural-number points. -/
theorem bddAbove_range_nat (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (f : C(PsiSpace 𝒜, ℝ)) : BddAbove (range fun n => f (nat n)) := by
  classical
  by_contra hn
  have hex (n : ℕ) : ∃ m : ℕ, (n : ℝ) < f (nat m) := by
    obtain ⟨r, ⟨m, rfl⟩, hr⟩ := not_bddAbove_iff.mp hn (n : ℝ)
    exact ⟨m, hr⟩
  choose u hu using hex
  have hinf : (range u).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := (hfin.image (fun n => f (nat n))).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hle := hM (mem_image_of_mem (fun n => f (nat n)) (mem_range_self n))
    exact (not_lt_of_ge hle) (hn.trans (hu n))
  obtain ⟨A, hA, hAi⟩ := h𝒜.meets_infinite (range u) hinf
  let a : 𝒜 := ⟨A, hA⟩
  let U : Set (PsiSpace 𝒜) := {x | f x < f (point a) + 1}
  have hU : IsOpen U := isOpen_lt f.continuous continuous_const
  have hpa : point a ∈ U := by dsimp [U]; linarith
  have hF : (A \ nat ⁻¹' U).Finite := hU a hpa
  obtain ⟨N, hN⟩ := exists_nat_gt (f (point a) + 1)
  obtain ⟨v, hv, hvnot⟩ := hAi.exists_notMem_finite
    (hF.union ((finite_Iic N).image u))
  have hfv : f (nat v) < f (point a) + 1 := by
    by_contra h
    exact hvnot (Or.inl ⟨hv.1, h⟩)
  obtain ⟨n, rfl⟩ := hv.2
  have hNn : N < n := by
    by_contra h
    exact hvnot (Or.inr ⟨n, Nat.le_of_not_gt h, rfl⟩)
  have hNn' : (N : ℝ) < n := by exact_mod_cast hNn
  have hnu := hu n
  linarith

/-- Every continuous real function on a maximal almost-disjoint family space is bounded above. -/
theorem bddAbove_range (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (f : C(PsiSpace 𝒜, ℝ)) : BddAbove (range f) := by
  obtain ⟨M, hM⟩ := bddAbove_range_nat h𝒜 f
  refine ⟨M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hsub : range (nat : ℕ → PsiSpace 𝒜) ⊆ {x | f x ≤ M} := by
    rintro _ ⟨n, rfl⟩
    exact hM (mem_range_self n)
  exact closure_minimal hsub (isClosed_le f.continuous continuous_const)
    (denseRange_nat h𝒜.infinite_members x)

/-- The space associated to a maximal almost-disjoint family is pseudocompact. -/
theorem pseudocompactSpace (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    PseudocompactSpace (PsiSpace 𝒜) := by
  constructor
  intro f
  refine ⟨bddAbove_range h𝒜 f, ?_⟩
  obtain ⟨M, hM⟩ := bddAbove_range h𝒜 (-f)
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h := hM (mem_range_self x)
  change -f x ≤ M at h
  linarith

end TopologyByExample.PsiSpace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.MADPsiSpace
section _Consolidated_008

/-!
# The maximal almost-disjoint Ψ-space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- An infinite family space is not countably compact. -/
theorem not_countablyCompactSpace (h𝒜 : 𝒜.Infinite) :
    ¬ CountablyCompactSpace (PsiSpace 𝒜) := by
  intro hc
  let := hc
  let : TopologicalSpace 𝒜 := ⊥
  let : DiscreteTopology 𝒜 := ⟨rfl⟩
  let : CountablyCompactSpace 𝒜 := isClosedEmbedding_point.countablyCompactSpace
  let : Finite 𝒜 := PSpace.finite_of_countablyCompactSpace
  exact h𝒜 (Set.toFinite 𝒜)

/-- The space of an infinite maximal almost-disjoint family is not normal. -/
theorem not_normalSpace (hi : 𝒜.Infinite) (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    ¬ NormalSpace (PsiSpace 𝒜) := by
  intro hn
  let := hn
  let := pseudocompactSpace h𝒜
  exact not_countablyCompactSpace hi (countablyCompactSpace_of_limitPointCompact
    limitPointCompact_of_normalSpace_of_pseudocompactSpace)

/-- The space of an infinite maximal almost-disjoint family is not realcompact. -/
theorem not_realcompactSpace (hi : 𝒜.Infinite) (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    ¬ RealcompactSpace (PsiSpace 𝒜) := by
  intro hr
  let := hr
  let := pseudocompactSpace h𝒜
  let := RealcompactSpace.compactSpace (X := PsiSpace 𝒜)
  exact not_countablyCompactSpace hi inferInstance

end TopologyByExample.PsiSpace

namespace TopologyByExample

/-- A continuum-sized seed family, consisting of the codes along binary branches. -/
def binaryBranchFamily : Set (Set ℕ) := range fun x : ℕ → Bool => (Ellentuck.branch x).val

/-- Distinct binary branches give distinct infinite sets of codes. -/
theorem injective_binaryBranch : Function.Injective (fun x : ℕ → Bool =>
    (Ellentuck.branch x).val) := by
  intro x y hxy
  by_contra hne
  dsimp only at hxy
  have hf := Ellentuck.finite_inter_branch hne
  rw [hxy, inter_self] at hf
  exact (Ellentuck.branch y).property hf

/-- The binary-branch seed family is infinite. -/
theorem infinite_binaryBranchFamily : binaryBranchFamily.Infinite :=
  infinite_range_of_injective injective_binaryBranch

/-- Binary branches give an almost-disjoint seed family. -/
theorem almostDisjoint_binaryBranchFamily : IsAlmostDisjointFamily binaryBranchFamily := by
  constructor
  · rintro A ⟨x, rfl⟩
    exact (Ellentuck.branch x).property
  · rintro A ⟨x, rfl⟩ B ⟨y, rfl⟩ hxy
    exact Ellentuck.finite_inter_branch
      (fun h => hxy (congrArg (fun x => (Ellentuck.branch x).val) h))

/-- A fixed maximal almost-disjoint family extending all the binary-branch sets. -/
noncomputable def infiniteMADFamily : Set (Set ℕ) :=
  Classical.choose almostDisjoint_binaryBranchFamily.exists_maximal_extension

/-- The chosen family contains the binary-branch seed. -/
theorem binaryBranchFamily_subset_infiniteMADFamily : binaryBranchFamily ⊆ infiniteMADFamily :=
  (Classical.choose_spec almostDisjoint_binaryBranchFamily.exists_maximal_extension).1

/-- The chosen maximal almost-disjoint family is infinite. -/
theorem infinite_infiniteMADFamily : infiniteMADFamily.Infinite :=
  infinite_binaryBranchFamily.mono binaryBranchFamily_subset_infiniteMADFamily

/-- The chosen family is maximal almost-disjoint. -/
theorem maximal_infiniteMADFamily : IsMaximalAlmostDisjointFamily infiniteMADFamily :=
  (Classical.choose_spec almostDisjoint_binaryBranchFamily.exists_maximal_extension).2

/-- The Ψ-space of a fixed infinite maximal almost-disjoint family on the naturals. -/
abbrev MADPsiSpace := PsiSpace infiniteMADFamily

namespace MADPsiSpace

/-- The chosen Ψ-space is Hausdorff. -/
instance t2Space : T2Space MADPsiSpace :=
  PsiSpace.t2Space maximal_infiniteMADFamily.finite_inter

/-- The chosen Ψ-space is zero-dimensional. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace MADPsiSpace :=
  PsiSpace.zeroDimensionalSpace maximal_infiniteMADFamily.finite_inter

/-- The natural points form a countable dense subset of the chosen Ψ-space. -/
instance separableSpace : SeparableSpace MADPsiSpace :=
  PsiSpace.separableSpace maximal_infiniteMADFamily.infinite_members

/-- The chosen Ψ-space is pseudocompact. -/
instance pseudocompactSpace : PseudocompactSpace MADPsiSpace :=
  PsiSpace.pseudocompactSpace maximal_infiniteMADFamily

/-- The chosen Ψ-space is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace MADPsiSpace :=
  PsiSpace.not_countablyCompactSpace infinite_infiniteMADFamily

/-- The chosen Ψ-space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace MADPsiSpace :=
  PsiSpace.not_normalSpace infinite_infiniteMADFamily maximal_infiniteMADFamily

/-- The chosen Ψ-space is not realcompact. -/
theorem not_realcompactSpace : ¬ RealcompactSpace MADPsiSpace :=
  PsiSpace.not_realcompactSpace infinite_infiniteMADFamily maximal_infiniteMADFamily

/-- Each binary sequence indexes a point of the chosen maximal-family space. -/
def binaryPoint (x : ℕ → Bool) : MADPsiSpace :=
  PsiSpace.point ⟨(Ellentuck.branch x).val,
    binaryBranchFamily_subset_infiniteMADFamily (mem_range_self x)⟩

/-- The binary-sequence points are distinct. -/
theorem injective_binaryPoint : Function.Injective binaryPoint := by
  intro x y h
  exact injective_binaryBranch
    (congrArg (fun A : infiniteMADFamily => A.val) (PsiSpace.point.inj h))

/-- The chosen Ψ-space has cardinality continuum. -/
theorem cardinality_continuum : Cardinal.mk MADPsiSpace = Cardinal.continuum := by
  have hl := Cardinal.mk_le_of_injective injective_binaryPoint
  have hbin : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
    simp [Cardinal.two_power_aleph0]
  rw [hbin] at hl
  let code : MADPsiSpace → ℕ ⊕ Set ℕ := fun x => match x with
    | PsiSpace.nat n => Sum.inl n
    | PsiSpace.point A => Sum.inr A.val
  have hcode : Function.Injective code := by
    intro x y h
    cases x <;> cases y <;> simp_all only [code, Sum.inl.injEq, Sum.inr.injEq,
      Sum.inl_ne_inr, Sum.inr_ne_inl, PsiSpace.point.injEq]
    exact Subtype.ext h
  have hu := Cardinal.mk_le_of_injective hcode
  have hsum : Cardinal.mk (ℕ ⊕ Set ℕ) = Cardinal.continuum := by
    simp [Cardinal.mk_sum, Cardinal.mk_set,
      Cardinal.two_power_aleph0, Cardinal.aleph0_add_continuum]
  exact le_antisymm (hu.trans_eq hsum) hl

/-- The closed discrete added-point set has at least continuum many points. -/
theorem continuum_le_mk_addedPoints :
    Cardinal.continuum ≤ Cardinal.mk (PsiSpace.addedPoints (𝒜 := infiniteMADFamily)) := by
  let e : (ℕ → Bool) → PsiSpace.addedPoints (𝒜 := infiniteMADFamily) := fun x =>
    ⟨binaryPoint x, ⟨⟨(Ellentuck.branch x).val,
      binaryBranchFamily_subset_infiniteMADFamily (mem_range_self x)⟩, rfl⟩⟩
  have he : Function.Injective e := by
    intro x y h
    exact injective_binaryPoint (congrArg Subtype.val h)
  simpa [Cardinal.two_power_aleph0] using Cardinal.mk_le_of_injective he

/-- The chosen Ψ-space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace MADPsiSpace :=
  PsiSpace.isClosed_addedPoints.not_countablyParacompactSpace_of_continuum_le_mk
    continuum_le_mk_addedPoints

end MADPsiSpace

end TopologyByExample

end

end _Consolidated_008
