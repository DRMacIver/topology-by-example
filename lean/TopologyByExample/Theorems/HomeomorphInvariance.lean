/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.Connectedness

/-!
# Invariance of properties under homeomorphism

Every topological property is, by definition, preserved by homeomorphisms. This file records the
fact, in one uniform shape, for each property the project studies: for a homeomorphism
`e : X ≃ₜ Y`, the space `X` has the property if and only if `Y` does. Most statements follow from
Mathlib's results on embeddings, quotient maps or homeomorphisms; the properties stated by a
formula (countable chain condition, countable extent, limit point compactness, ω-boundedness) and
the two orderability properties are transported by hand.

The file also shows that a space with at most one point is homeomorphic to the empty space or to
the one-point space.

## Main statements

* `TopologyByExample.Homeomorph.compactSpace_iff`, `TopologyByExample.Homeomorph.t2Space_iff`,
  and so on: each property is invariant under homeomorphism.
* `TopologyByExample.Homeomorph.linearlyOrderable_iff`,
  `TopologyByExample.Homeomorph.completeLinearlyOrderable_iff`: carrying the order along the
  homeomorphism shows that being (completely) linearly orderable is invariant.
* `TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton`: a space with at most one
  point is homeomorphic to `Empty` or to `Unit`.

## Tags

homeomorphism, topological property, invariance

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample

namespace Homeomorph

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compactness is invariant under homeomorphism. -/
theorem compactSpace_iff (e : X ≃ₜ Y) : CompactSpace X ↔ CompactSpace Y :=
  ⟨fun _ ↦ e.symm.isClosedEmbedding.compactSpace, fun _ ↦ e.isClosedEmbedding.compactSpace⟩

/-- If `e.symm` is strictly monotone for linear orders on `X` and `Y` and `X` carries its order
topology, then so does `Y`. -/
private theorem orderTopology_of_strictMono [LinearOrder X] [OrderTopology X] [LinearOrder Y]
    (e : X ≃ₜ Y) (he : StrictMono e.symm) : OrderTopology Y := by
  refine ⟨?_⟩
  rw [e.symm.isInducing.eq_induced]
  refine he.induced_topology_eq_preorder ?_
  rw [e.symm.surjective.range_eq]
  exact ordConnected_univ

private theorem linearlyOrderable_of (e : X ≃ₜ Y)
    (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    ∃ o : LinearOrder Y, letI := o; OrderTopology Y := by
  obtain ⟨o, ho⟩ := h
  classical
  let : LinearOrder Y := e.symm.toEquiv.linearOrder
  exact ⟨_, orderTopology_of_strictMono e fun _ _ h ↦ h⟩

/-- Being linearly orderable (carrying the order topology of some linear order) is invariant under
homeomorphism. -/
theorem linearlyOrderable_iff (e : X ≃ₜ Y) :
    (∃ o : LinearOrder X, letI := o; OrderTopology X) ↔
      ∃ o : LinearOrder Y, letI := o; OrderTopology Y :=
  ⟨linearlyOrderable_of e, linearlyOrderable_of e.symm⟩

private theorem completeLinearlyOrderable_of (e : X ≃ₜ Y)
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ∃ o : CompleteLinearOrder Y, letI := o; OrderTopology Y := by
  obtain ⟨o, ho⟩ := h
  classical
  let cl : CompleteLattice Y := e.symm.toEquiv.completeLattice
  let lo : LinearOrder Y := e.symm.toEquiv.linearOrder
  let o' : CompleteLinearOrder Y := { cl, lo, LinearOrder.toBiheytingAlgebra Y with }
  exact ⟨o', orderTopology_of_strictMono e fun _ _ h ↦ h⟩

/-- Being completely linearly orderable (carrying the order topology of some complete linear
order) is invariant under homeomorphism. -/
theorem completeLinearlyOrderable_iff (e : X ≃ₜ Y) :
    (∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) ↔
      ∃ o : CompleteLinearOrder Y, letI := o; OrderTopology Y :=
  ⟨completeLinearlyOrderable_of e, completeLinearlyOrderable_of e.symm⟩

/-- Complete normality is invariant under homeomorphism. -/
theorem completelyNormalSpace_iff (e : X ≃ₜ Y) :
    CompletelyNormalSpace X ↔ CompletelyNormalSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.completelyNormalSpace, fun _ ↦ e.isInducing.completelyNormalSpace⟩

/-- Complete regularity is invariant under homeomorphism. -/
theorem completelyRegularSpace_iff (e : X ≃ₜ Y) :
    CompletelyRegularSpace X ↔ CompletelyRegularSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.completelyRegularSpace, fun _ ↦ e.isInducing.completelyRegularSpace⟩

/-- Preconnectedness is invariant under homeomorphism. -/
theorem preconnectedSpace_iff (e : X ≃ₜ Y) : PreconnectedSpace X ↔ PreconnectedSpace Y :=
  ⟨fun _ ↦ e.surjective.denseRange.preconnectedSpace e.continuous,
    fun _ ↦ e.symm.surjective.denseRange.preconnectedSpace e.symm.continuous⟩

private theorem countableChainCondition_of (e : X ≃ₜ Y)
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (S : Set (Set Y)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  have hc : ((fun s ↦ e ⁻¹' s) '' S).Countable := by
    refine h _ ?_ ?_
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨(hS s hs).1.preimage e.continuous,
        e.surjective.nonempty_preimage.2 (hS s hs).2⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      exact (hd hs ht fun hst ↦ hne (hst ▸ rfl)).preimage e
  convert hc.image (fun t ↦ e.symm ⁻¹' t)
  rw [image_image]
  simp [← preimage_comp]

/-- The countable chain condition (every family of pairwise disjoint nonempty open sets is
countable) is invariant under homeomorphism. -/
theorem countableChainCondition_iff (e : X ≃ₜ Y) :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ↔
      ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable :=
  ⟨countableChainCondition_of e, countableChainCondition_of e.symm⟩

/-- A homeomorphism carries an accumulation point of the preimage of a set to an accumulation
point of the set. -/
private theorem accPt_apply (e : X ≃ₜ Y) {x : X} {s : Set Y} (h : AccPt x (𝓟 (e ⁻¹' s))) :
    AccPt (e x) (𝓟 s) := by
  rw [accPt_iff_frequently] at h ⊢
  rw [← e.map_nhds_eq, Filter.frequently_map]
  exact h.mono fun y hy ↦ ⟨e.injective.ne hy.1, hy.2⟩

private theorem countableExtent_of (e : X ≃ₜ Y)
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (s : Set Y) (hs : ¬ s.Countable) :
    ∃ y, AccPt y (𝓟 s) := by
  have : ¬ (e ⁻¹' s).Countable := fun hc ↦ hs (by simpa using hc.image e)
  obtain ⟨x, hx⟩ := h _ this
  exact ⟨e x, accPt_apply e hx⟩

/-- Countable extent (every uncountable set has an accumulation point) is invariant under
homeomorphism. -/
theorem countableExtent_iff (e : X ≃ₜ Y) :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s) :=
  ⟨countableExtent_of e, countableExtent_of e.symm⟩

/-- Countability of the underlying set is invariant under homeomorphism. -/
theorem countable_iff (e : X ≃ₜ Y) : Countable X ↔ Countable Y :=
  ⟨fun _ ↦ e.symm.injective.countable, fun _ ↦ e.injective.countable⟩

/-- Countable compactness is invariant under homeomorphism. -/
theorem countablyCompactSpace_iff (e : X ≃ₜ Y) :
    CountablyCompactSpace X ↔ CountablyCompactSpace Y := by
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ ⟨?_⟩⟩
  · rw [← e.surjective.range_eq, ← image_univ]
    exact h.isCountablyCompact_univ.image e.continuous
  · rw [← e.symm.surjective.range_eq, ← image_univ]
    exact h.isCountablyCompact_univ.image e.symm.continuous

/-- Discreteness is invariant under homeomorphism. -/
theorem discreteTopology_iff (e : X ≃ₜ Y) : DiscreteTopology X ↔ DiscreteTopology Y :=
  ⟨fun _ ↦ e.discreteTopology, fun _ ↦ e.symm.discreteTopology⟩

/-- Finiteness of the underlying set is invariant under homeomorphism. -/
theorem finite_iff (e : X ≃ₜ Y) : Finite X ↔ Finite Y :=
  ⟨fun _ ↦ .of_injective _ e.symm.injective, fun _ ↦ .of_injective _ e.injective⟩

/-- First countability is invariant under homeomorphism. -/
theorem firstCountableTopology_iff (e : X ≃ₜ Y) :
    FirstCountableTopology X ↔ FirstCountableTopology Y :=
  ⟨fun _ ↦ e.symm.isInducing.firstCountableTopology,
    fun _ ↦ e.isInducing.firstCountableTopology⟩

/-- Being a Fréchet–Urysohn space is invariant under homeomorphism. -/
theorem frechetUrysohnSpace_iff (e : X ≃ₜ Y) : FrechetUrysohnSpace X ↔ FrechetUrysohnSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.frechetUrysohnSpace, fun _ ↦ e.isInducing.frechetUrysohnSpace⟩

/-- Hereditary Lindelöfness is invariant under homeomorphism. -/
theorem hereditarilyLindelofSpace_iff (e : X ≃ₜ Y) :
    HereditarilyLindelofSpace X ↔ HereditarilyLindelofSpace Y := by
  refine ⟨fun _ ↦ ⟨fun t _ ↦ ?_⟩, fun _ ↦ ⟨fun t _ ↦ ?_⟩⟩
  · rw [← e.image_preimage t]
    exact (HereditarilyLindelofSpace.isLindelof _).image e.continuous
  · rw [← e.symm.image_preimage t]
    exact (HereditarilyLindelofSpace.isLindelof _).image e.symm.continuous

/-- Indiscreteness is invariant under homeomorphism. -/
theorem indiscreteTopology_iff (e : X ≃ₜ Y) : IndiscreteTopology X ↔ IndiscreteTopology Y :=
  ⟨fun _ ↦ e.symm.isInducing.indiscreteTopology, fun _ ↦ e.isInducing.indiscreteTopology⟩

private theorem limitPointCompact_of (e : X ≃ₜ Y)
    (h : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (s : Set Y) (hs : s.Infinite) :
    ∃ y, AccPt y (𝓟 s) := by
  have : (e ⁻¹' s).Infinite := fun hf ↦ hs (by simpa using hf.image e)
  obtain ⟨x, hx⟩ := h _ this
  exact ⟨e x, accPt_apply e hx⟩

/-- Limit point compactness (every infinite set has an accumulation point) is invariant under
homeomorphism. -/
theorem limitPointCompact_iff (e : X ≃ₜ Y) :
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ↔
      ∀ s : Set Y, s.Infinite → ∃ y, AccPt y (𝓟 s) :=
  ⟨limitPointCompact_of e, limitPointCompact_of e.symm⟩

/-- The Lindelöf property is invariant under homeomorphism. -/
theorem lindelofSpace_iff (e : X ≃ₜ Y) : LindelofSpace X ↔ LindelofSpace Y := by
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ ⟨?_⟩⟩
  · rw [← e.surjective.range_eq, ← image_univ]
    exact h.isLindelof_univ.image e.continuous
  · rw [← e.symm.surjective.range_eq, ← image_univ]
    exact h.isLindelof_univ.image e.symm.continuous

/-- Local connectedness is invariant under homeomorphism. -/
theorem locallyConnectedSpace_iff (e : X ≃ₜ Y) :
    LocallyConnectedSpace X ↔ LocallyConnectedSpace Y :=
  ⟨fun _ ↦ e.symm.isOpenEmbedding.locallyConnectedSpace,
    fun _ ↦ e.isOpenEmbedding.locallyConnectedSpace⟩

/-- Local path connectedness is invariant under homeomorphism. -/
theorem locallyPathConnectedSpace_iff (e : X ≃ₜ Y) :
    LocallyPathConnectedSpace X ↔ LocallyPathConnectedSpace Y :=
  ⟨fun _ ↦ e.locallyPathConnectedSpace, fun _ ↦ e.symm.locallyPathConnectedSpace⟩

/-- Metrizability is invariant under homeomorphism. -/
theorem metrizableSpace_iff (e : X ≃ₜ Y) :
    TopologicalSpace.MetrizableSpace X ↔ TopologicalSpace.MetrizableSpace Y :=
  ⟨fun _ ↦ e.symm.isEmbedding.metrizableSpace, fun _ ↦ e.isEmbedding.metrizableSpace⟩

/-- Normality is invariant under homeomorphism. -/
theorem normalSpace_iff (e : X ≃ₜ Y) : NormalSpace X ↔ NormalSpace Y :=
  ⟨fun _ ↦ e.normalSpace, fun _ ↦ e.symm.normalSpace⟩

private theorem omegaBounded_of (e : X ≃ₜ Y)
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) (s : Set Y) (hs : s.Countable) :
    IsCompact (closure s) := by
  have hc : (e ⁻¹' s).Countable := by rw [← e.image_symm]; exact hs.image e.symm
  rw [← e.image_preimage s, ← e.image_closure]
  exact (h _ hc).image e.continuous

/-- Being ω-bounded (every countable set has compact closure) is invariant under
homeomorphism. -/
theorem omegaBounded_iff (e : X ≃ₜ Y) :
    (∀ s : Set X, s.Countable → IsCompact (closure s)) ↔
      ∀ s : Set Y, s.Countable → IsCompact (closure s) :=
  ⟨omegaBounded_of e, omegaBounded_of e.symm⟩

/-- Path preconnectedness (any two points are joined by a path) is invariant under
homeomorphism. -/
theorem pathPreconnectedSpace_iff (e : X ≃ₜ Y) :
    PathPreconnectedSpace X ↔ PathPreconnectedSpace Y :=
  pathPreconnectedSpace_congr e

/-- Perfect normality is invariant under homeomorphism. -/
theorem perfectlyNormalSpace_iff (e : X ≃ₜ Y) :
    PerfectlyNormalSpace X ↔ PerfectlyNormalSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.perfectlyNormalSpace, fun _ ↦ e.isInducing.perfectlyNormalSpace⟩

/-- The R₀ property is invariant under homeomorphism. -/
theorem r0Space_iff (e : X ≃ₜ Y) : R0Space X ↔ R0Space Y :=
  ⟨fun _ ↦ e.symm.isInducing.r0Space, fun _ ↦ e.isInducing.r0Space⟩

/-- Regularity is invariant under homeomorphism. -/
theorem regularSpace_iff (e : X ≃ₜ Y) : RegularSpace X ↔ RegularSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.regularSpace, fun _ ↦ e.isInducing.regularSpace⟩

/-- Second countability is invariant under homeomorphism. -/
theorem secondCountableTopology_iff (e : X ≃ₜ Y) :
    SecondCountableTopology X ↔ SecondCountableTopology Y :=
  ⟨fun _ ↦ e.symm.isInducing.secondCountableTopology,
    fun _ ↦ e.isInducing.secondCountableTopology⟩

/-- Separability is invariant under homeomorphism. -/
theorem separableSpace_iff (e : X ≃ₜ Y) :
    TopologicalSpace.SeparableSpace X ↔ TopologicalSpace.SeparableSpace Y :=
  ⟨fun _ ↦ e.surjective.denseRange.separableSpace e.continuous,
    fun _ ↦ e.symm.surjective.denseRange.separableSpace e.symm.continuous⟩

/-- Being a sequential space is invariant under homeomorphism. -/
theorem sequentialSpace_iff (e : X ≃ₜ Y) : SequentialSpace X ↔ SequentialSpace Y :=
  ⟨fun _ ↦ e.isQuotientMap.sequentialSpace, fun _ ↦ e.symm.isQuotientMap.sequentialSpace⟩

/-- Sequential compactness is invariant under homeomorphism. -/
theorem seqCompactSpace_iff (e : X ≃ₜ Y) : SeqCompactSpace X ↔ SeqCompactSpace Y := by
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ ⟨?_⟩⟩
  · rw [← e.surjective.range_eq, ← image_univ]
    exact h.isSeqCompact_univ.image e.continuous.seqContinuous
  · rw [← e.symm.surjective.range_eq, ← image_univ]
    exact h.isSeqCompact_univ.image e.symm.continuous.seqContinuous

/-- σ-compactness is invariant under homeomorphism. -/
theorem sigmaCompactSpace_iff (e : X ≃ₜ Y) : SigmaCompactSpace X ↔ SigmaCompactSpace Y :=
  ⟨fun _ ↦ e.symm.isClosedEmbedding.sigmaCompactSpace,
    fun _ ↦ e.isClosedEmbedding.sigmaCompactSpace⟩

/-- The T₀ property is invariant under homeomorphism. -/
theorem t0Space_iff (e : X ≃ₜ Y) : T0Space X ↔ T0Space Y :=
  ⟨fun _ ↦ e.t0Space, fun _ ↦ e.symm.t0Space⟩

/-- The T₁ property is invariant under homeomorphism. -/
theorem t1Space_iff (e : X ≃ₜ Y) : T1Space X ↔ T1Space Y :=
  ⟨fun _ ↦ e.t1Space, fun _ ↦ e.symm.t1Space⟩

/-- The Hausdorff property is invariant under homeomorphism. -/
theorem t2Space_iff (e : X ≃ₜ Y) : T2Space X ↔ T2Space Y :=
  ⟨fun _ ↦ e.t2Space, fun _ ↦ e.symm.t2Space⟩

/-- Total disconnectedness is invariant under homeomorphism. -/
theorem totallyDisconnectedSpace_iff (e : X ≃ₜ Y) :
    TotallyDisconnectedSpace X ↔ TotallyDisconnectedSpace Y := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ ?_⟩
  · rw [← e.symm.isEmbedding.isTotallyDisconnected_range, e.symm.surjective.range_eq]
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ
  · rw [← e.isEmbedding.isTotallyDisconnected_range, e.surjective.range_eq]
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ

private theorem totallySeparatedSpace_of (e : X ≃ₜ Y) [TotallySeparatedSpace X] :
    TotallySeparatedSpace Y := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro y y' hne
  obtain ⟨U, hU, hy, hy'⟩ :=
    exists_isClopen_of_totally_separated (e.symm.injective.ne hne)
  exact ⟨e.symm ⁻¹' U, hU.preimage e.symm.continuous, hy, hy'⟩

/-- Total separatedness is invariant under homeomorphism. -/
theorem totallySeparatedSpace_iff (e : X ≃ₜ Y) :
    TotallySeparatedSpace X ↔ TotallySeparatedSpace Y :=
  ⟨fun _ ↦ totallySeparatedSpace_of e, fun _ ↦ totallySeparatedSpace_of e.symm⟩

/-- The Urysohn (T₂½) property is invariant under homeomorphism. -/
theorem t25Space_iff (e : X ≃ₜ Y) : T25Space X ↔ T25Space Y :=
  ⟨fun _ ↦ e.t25Space, fun _ ↦ e.symm.t25Space⟩

/-- Weak local compactness is invariant under homeomorphism. -/
theorem weaklyLocallyCompactSpace_iff (e : X ≃ₜ Y) :
    WeaklyLocallyCompactSpace X ↔ WeaklyLocallyCompactSpace Y :=
  ⟨fun _ ↦ e.symm.isClosedEmbedding.weaklyLocallyCompactSpace,
    fun _ ↦ e.isClosedEmbedding.weaklyLocallyCompactSpace⟩

private theorem zeroDimensionalSpace_of (e : X ≃ₜ Y) [ZeroDimensionalSpace X] :
    ZeroDimensionalSpace Y := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ hU.isOpen) ?_
  intro y U hy hU
  obtain ⟨V, hV, hyV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show e.symm y ∈ e.symm.symm ⁻¹' U from by simpa using hy) (hU.preimage e.continuous)
  refine ⟨e.symm ⁻¹' V, hV.preimage e.symm.continuous, hyV, fun z hz ↦ ?_⟩
  simpa using hVU hz

/-- Zero-dimensionality (a base of clopen sets) is invariant under homeomorphism. -/
theorem zeroDimensionalSpace_iff (e : X ≃ₜ Y) :
    ZeroDimensionalSpace X ↔ ZeroDimensionalSpace Y :=
  ⟨fun _ ↦ zeroDimensionalSpace_of e, fun _ ↦ zeroDimensionalSpace_of e.symm⟩

/-- Having at most one point is invariant under homeomorphism. -/
theorem subsingleton_iff (e : X ≃ₜ Y) : Subsingleton X ↔ Subsingleton Y :=
  e.toEquiv.subsingleton_congr

end Homeomorph

/-- A space with at most one point is homeomorphic to the empty space or to the one-point
space. -/
theorem nonempty_homeomorph_empty_or_unit_of_subsingleton (X : Type*) [TopologicalSpace X]
    [Subsingleton X] : Nonempty (X ≃ₜ Empty) ∨ Nonempty (X ≃ₜ Unit) := by
  rcases isEmpty_or_nonempty X with _ | ⟨⟨x⟩⟩
  · exact .inl ⟨Homeomorph.empty⟩
  · have : Unique X := uniqueOfSubsingleton x
    exact .inr ⟨Homeomorph.homeomorphOfUnique X Unit⟩

end TopologyByExample
