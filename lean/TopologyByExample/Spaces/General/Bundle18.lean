/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle08
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Spaces.General.Bundle18`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ClosureComplementSubsets
section _Consolidated_001

/-!
# The real subset giving fourteen closure–complement sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter
namespace TopologyByExample.ClosureComplementSubsets
open ReciprocalSubsets

/-- The rational component includes its left endpoint seven. -/
def rationalPiece : Set ℝ := range (fun q : ℚ ↦ (q : ℝ)) ∩ Ico 7 8

/-- The countable parts of the displayed subset. -/
def exceptional : Set ℝ := reciprocalSet ∪ {9 / 2} ∪ rationalPiece

/-- The original subset in Example 32, item 9. -/
def original : Set ℝ := exceptional ∪ (Ioo 2 3 ∪ Ioo 3 4 ∪ Icc 5 6)

/-- The original real subspace. -/
abbrev OriginalSpace := ↥original

/-- Its complement, with the real subspace topology. -/
abbrev ComplementSpace := ↥(originalᶜ)

/-- The rational component is countable. -/
theorem countable_rationalPiece : rationalPiece.Countable :=
  (countable_range (fun q : ℚ ↦ (q : ℝ))).mono inter_subset_left

/-- All exceptional parts together are countable. -/
theorem countable_exceptional : exceptional.Countable :=
  ((countable_range reciprocal).union (countable_singleton _)).union countable_rationalPiece

/-- The exceptional parts have empty interior. -/
theorem interior_exceptional : interior exceptional = ∅ :=
  interior_eq_empty_iff_dense_compl.mpr (countable_exceptional.dense_compl ℝ)

/-- Closing the positive reciprocal sequence adds exactly zero. -/
theorem closure_reciprocalSet : closure reciprocalSet = FortSpaces.harmonicSet := by
  apply subset_antisymm
  · exact closure_minimal (subset_insert 0 reciprocalSet) FortSpaces.isCompact_harmonicSet.isClosed
  · apply insert_subset_iff.mpr
    refine ⟨?_, subset_closure⟩
    exact mem_closure_of_tendsto (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
      (Eventually.of_forall (fun n ↦ mem_range_self n))

/-- The rational component is dense in the corresponding closed interval. -/
theorem closure_rationalPiece : closure rationalPiece = Icc (7 : ℝ) 8 := by
  apply subset_antisymm
  · exact closure_minimal (fun _ h ↦ ⟨h.2.1, h.2.2.le⟩) isClosed_Icc
  · have hd : Ioo (7 : ℝ) 8 ⊆ closure rationalPiece := by
      apply (Rat.denseRange_cast.open_subset_closure_inter isOpen_Ioo).trans
      apply closure_mono
      intro x hx
      exact ⟨hx.2, hx.1.1.le, hx.1.2⟩
    have hc := closure_minimal hd isClosed_closure
    simpa only [closure_Ioo (by norm_num : (7 : ℝ) ≠ 8)] using hc

/-- The exact closure of the original set. -/
theorem closure_original : closure original =
    FortSpaces.harmonicSet ∪ {9 / 2} ∪ Icc 7 8 ∪ (Icc 2 4 ∪ Icc 5 6) := by
  unfold original exceptional
  rw [closure_union, closure_union, closure_union, closure_reciprocalSet,
    closure_singleton, closure_rationalPiece, closure_union, closure_union,
    closure_Ioo (by norm_num : (2 : ℝ) ≠ 3), closure_Ioo (by norm_num : (3 : ℝ) ≠ 4),
    isClosed_Icc.closure_eq, Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]

/-- The two separated closed interval components have the expected interior. -/
theorem interior_twoIntervals :
    interior (Icc (2 : ℝ) 4 ∪ Icc 5 6) = Ioo 2 4 ∪ Ioo 5 6 := by
  rw [interior_union_of_disjoint_closure]
  · simp only [interior_Icc]
  · rw [isClosed_Icc.closure_eq, isClosed_Icc.closure_eq]
    exact Set.disjoint_left.mpr (fun x hx hy ↦ by linarith [hx.2, hy.1])

/-- Three is omitted from the original set. -/
theorem three_not_mem_original : (3 : ℝ) ∉ original := by
  rintro (((⟨n, hn⟩ | hp) | hq) | ((h23 | h34) | h56))
  · have h := reciprocal_le_one n
    rw [hn] at h
    norm_num at h
  · norm_num at hp
  · have h := hq.2.1
    norm_num at h
  · exact (lt_irrefl _ h23.2)
  · exact (lt_irrefl _ h34.1)
  · have h := h56.1
    norm_num at h

/-- The exact interior of the original set. -/
theorem interior_original : interior original = Ioo (2 : ℝ) 3 ∪ Ioo 3 4 ∪ Ioo 5 6 := by
  apply subset_antisymm
  · have hsub : original ⊆ (Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ exceptional := by
      rintro x (he | ((h23 | h34) | h56))
      · exact Or.inr he
      · exact Or.inl (Or.inl ⟨h23.1.le, by linarith [h23.2]⟩)
      · exact Or.inl (Or.inl ⟨by linarith [h34.1], h34.2.le⟩)
      · exact Or.inl (Or.inr h56)
    have hi := interior_mono hsub
    rw [interior_union_isClosed_of_interior_empty (isClosed_Icc.union isClosed_Icc)
      interior_exceptional, interior_twoIntervals] at hi
    intro x hx
    have hne : x ≠ 3 := fun he ↦ three_not_mem_original (he ▸ interior_subset hx)
    rcases hi hx with h24 | h56
    · rcases lt_or_gt_of_ne hne with h3 | h3
      · exact Or.inl (Or.inl ⟨h24.1, h3⟩)
      · exact Or.inl (Or.inr ⟨h3, h24.2⟩)
    · exact Or.inr h56
  · apply interior_maximal
    · rintro x ((h23 | h34) | h56)
      · exact Or.inr (Or.inl (Or.inl h23))
      · exact Or.inr (Or.inl (Or.inr h34))
      · exact Or.inr (Or.inr ⟨h56.1.le, h56.2.le⟩)
    · exact (isOpen_Ioo.union isOpen_Ioo).union isOpen_Ioo

/-- Closing the interior gives exactly two closed intervals. -/
theorem closure_interior_original : closure (interior original) = Icc (2 : ℝ) 4 ∪ Icc 5 6 := by
  rw [interior_original, closure_union, closure_union,
    closure_Ioo (by norm_num : (2 : ℝ) ≠ 3), closure_Ioo (by norm_num : (3 : ℝ) ≠ 4),
    closure_Ioo (by norm_num : (5 : ℝ) ≠ 6),
    Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]

/-- Taking the interior once more leaves two open intervals. -/
theorem interior_closure_interior_original :
    interior (closure (interior original)) = Ioo (2 : ℝ) 4 ∪ Ioo 5 6 := by
  rw [closure_interior_original, interior_twoIntervals]

/-- The three closed interval components have three open interval interiors. -/
theorem interior_threeIntervals :
    interior ((Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8) =
      (Ioo 2 4 ∪ Ioo 5 6) ∪ Ioo 7 8 := by
  rw [interior_union_of_disjoint_closure]
  · rw [interior_twoIntervals, interior_Icc]
  · rw [(isClosed_Icc.union isClosed_Icc).closure_eq, isClosed_Icc.closure_eq]
    apply Set.disjoint_left.mpr
    rintro x (hx | hx) hy <;> linarith [hx.2, hy.1]

/-- The interior of the closure consists of three open intervals. -/
theorem interior_closure_original : interior (closure original) =
    (Ioo (2 : ℝ) 4 ∪ Ioo 5 6) ∪ Ioo 7 8 := by
  have hc : (FortSpaces.harmonicSet ∪ {(9 : ℝ) / 2}).Countable :=
    ((countable_range reciprocal).insert 0).union (countable_singleton _)
  have he : closure original = ((Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8) ∪
      (FortSpaces.harmonicSet ∪ {9 / 2}) := by
    rw [closure_original]
    ext x
    simp only [mem_union]
    tauto
  rw [he, interior_union_isClosed_of_interior_empty
    ((isClosed_Icc.union isClosed_Icc).union isClosed_Icc)
    (interior_eq_empty_iff_dense_compl.mpr (hc.dense_compl ℝ)), interior_threeIntervals]

/-- Closing that interior gives exactly three closed intervals. -/
theorem closure_interior_closure_original : closure (interior (closure original)) =
    (Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8 := by
  rw [interior_closure_original, closure_union, closure_union,
    closure_Ioo (by norm_num : (2 : ℝ) ≠ 4), closure_Ioo (by norm_num : (5 : ℝ) ≠ 6),
    closure_Ioo (by norm_num : (7 : ℝ) ≠ 8)]

end TopologyByExample.ClosureComplementSubsets

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ClosureComplementChart
section _Consolidated_002

/-!
# Chart properties of the fourteen-set example and its complement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClosureComplementSubsets

private theorem sigma_union {s t : Set ℝ} (hs : IsSigmaCompact s)
    (ht : IsSigmaCompact t) : IsSigmaCompact (s ∪ t) := by
  obtain ⟨K, hK, rfl⟩ := hs
  obtain ⟨L, hL, rfl⟩ := ht
  exact ⟨fun n ↦ K n ∪ L n, fun n ↦ (hK n).union (hL n), iUnion_union_distrib K L⟩

private theorem sigma_open {s : Set ℝ} (hs : IsOpen s) : IsSigmaCompact s := by
  let := hs.locallyCompactSpace
  exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance

/-- The original real subset is a countable union of compact sets. -/
theorem sigmaCompact_original : SigmaCompactSpace OriginalSpace := by
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  have he : IsSigmaCompact exceptional := by
    simpa using isSigmaCompact_biUnion countable_exceptional
      (fun x _ ↦ (isCompact_singleton (x := x)).isSigmaCompact)
  exact sigma_union he (sigma_union
    (sigma_union (sigma_open isOpen_Ioo) (sigma_open isOpen_Ioo))
    isCompact_Icc.isSigmaCompact)

/-- Every point of the original set is positive. -/
theorem positive_of_mem_original {x : ℝ} (hx : x ∈ original) : 0 < x := by
  rcases hx with (((⟨n, rfl⟩ | hx) | hx) | ((hx | hx) | hx))
  · exact div_pos (by norm_num) (by positivity)
  · norm_num at hx
    linarith
  · linarith [hx.2.1]
  · linarith [hx.1]
  · linarith [hx.1]
  · linarith [hx.1]

/-- A nonconstant interval in the original set. -/
def originalInterval (t : unitInterval) : OriginalSpace :=
  ⟨(t : ℝ) + 5, Or.inr (Or.inr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩)⟩

/-- A nonconstant interval in the complement. -/
def complementInterval (t : unitInterval) : ComplementSpace :=
  ⟨(t : ℝ) - 2, fun h ↦ by
    have hp := positive_of_mem_original h
    linarith [t.property.2]⟩

/-- The original interval parametrization is continuous. -/
theorem continuous_originalInterval : Continuous originalInterval :=
  (continuous_subtypeVal.add_const 5).subtype_mk _

/-- The original set is disconnected across the missing point three. -/
theorem not_preconnected_original : ¬PreconnectedSpace OriginalSpace := by
  intro h
  have hp : IsPreconnected original := by
    simpa only [Subtype.range_coe] using
      (isPreconnected_range (continuous_subtypeVal : Continuous (Subtype.val : OriginalSpace → ℝ)))
  have hleft : (5 / 2 : ℝ) ∈ original := Or.inr (Or.inl (Or.inl (by norm_num)))
  have hright : (7 / 2 : ℝ) ∈ original := Or.inr (Or.inl (Or.inr (by norm_num)))
  exact three_not_mem_original (hp.ordConnected.out hleft hright (by norm_num))

/-- The complementary set is disconnected between its negative ray and three. -/
theorem not_preconnected_complement : ¬PreconnectedSpace ComplementSpace := by
  intro h
  have hp : IsPreconnected originalᶜ := by
    simpa only [Subtype.range_coe] using
      (isPreconnected_range (continuous_subtypeVal :
        Continuous (Subtype.val : ComplementSpace → ℝ)))
  have hleft : (-1 : ℝ) ∈ originalᶜ := fun hx ↦ by
    have := positive_of_mem_original hx
    norm_num at this
  have hone : (1 : ℝ) ∈ original := by
    exact Or.inl (Or.inl (Or.inl ⟨0, by norm_num [ReciprocalSubsets.reciprocal]⟩))
  exact hp.ordConnected.out hleft three_not_mem_original (by norm_num : (1 : ℝ) ∈ Icc (-1) 3) hone

/-- The complementary interval parametrization is continuous. -/
theorem continuous_complementInterval : Continuous complementInterval :=
  (continuous_subtypeVal.sub continuous_const).subtype_mk _

private theorem interval_obstruction {X : Type*} [TopologicalSpace X]
    (f : unitInterval → X) (hf : Continuous f) (hne : f 0 ≠ f 1) :
    ¬TotallyPathDisconnectedSpace X := by
  intro h
  exact hne (h.eq_of_joined _ _ ((UnitInterval.joined 0 1).map hf))

/-- The original set contains a nonconstant path. -/
theorem not_totallyPathDisconnected_original : ¬TotallyPathDisconnectedSpace OriginalSpace :=
  interval_obstruction originalInterval continuous_originalInterval (by
    intro h
    have := congrArg Subtype.val h
    norm_num [originalInterval] at this)

/-- The complement contains a nonconstant path. -/
theorem not_totallyPathDisconnected_complement : ¬TotallyPathDisconnectedSpace ComplementSpace :=
  interval_obstruction complementInterval continuous_complementInterval (by
    intro h
    have := congrArg Subtype.val h
    norm_num [complementInterval] at this)

private theorem cardinality_of_interval {s : Set ℝ} (f : unitInterval → s)
    (hf : Function.Injective f) : CardinalityContinuum s := by
  apply le_antisymm
  · simpa only [Cardinal.mk_real] using Cardinal.mk_subtype_le (fun x : ℝ ↦ x ∈ s)
  · simpa only [Cardinal.mk_unitInterval] using Cardinal.mk_le_of_injective hf

/-- The original set has continuum many points. -/
theorem cardinality_original : CardinalityContinuum OriginalSpace :=
  cardinality_of_interval originalInterval (fun _ _ h ↦ Subtype.ext
    (add_right_cancel (congrArg Subtype.val h)))

/-- The complementary set has continuum many points. -/
theorem cardinality_complement : CardinalityContinuum ComplementSpace :=
  cardinality_of_interval complementInterval (fun _ _ h ↦ Subtype.ext
    (sub_left_injective (congrArg Subtype.val h)))

/-- The complement of the original real subset is a G-delta set. -/
theorem isGdelta_complement : IsGδ originalᶜ := by
  unfold original
  rw [compl_union, compl_union, compl_union]
  exact countable_exceptional.isGδ_compl.inter
    (((isOpen_Ioo.isClosed_compl.isGδ).inter
      (isOpen_Ioo.isClosed_compl.isGδ)).inter isClosed_Icc.isOpen_compl.isGδ)

/-- The exact complementary subspace admits a complete compatible metric. -/
theorem completelyMetrizable_complement : IsCompletelyMetrizableSpace ComplementSpace :=
  isGdelta_complement.isCompletelyMetrizableSpace

/-- The original subspace has a countable basis. -/
theorem secondCountable_original : SecondCountableTopology OriginalSpace := inferInstance

/-- The complementary subspace has a countable basis. -/
theorem secondCountable_complement : SecondCountableTopology ComplementSpace := inferInstance

end TopologyByExample.ClosureComplementSubsets

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ClosureComplementClosure
section _Consolidated_003

/-!
# The compact closure in the fourteen-set example

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClosureComplementSubsets

/-- The closure of the original real subset. -/
abbrev ClosureSpace := ↥(closure original)

/-- The compact components other than the reciprocal sequence and its limit. -/
def remainder : Set ℝ := {9 / 2} ∪ Icc 7 8 ∪ (Icc 2 4 ∪ Icc 5 6)

/-- The sequence component is separated from the remaining compact pieces. -/
def closureSplit : ClosureSpace ≃ₜ FortSpaces.harmonicSet ⊕ remainder := by
  have he : closure original = FortSpaces.harmonicSet ∪ remainder := by
    rw [closure_original]
    unfold remainder
    ext x
    simp only [mem_union]
    tauto
  refine (Homeomorph.setCongr he).trans
    (SeparatedRealSubsets.cutHomeomorph _ _ (3 / 2) ?_ ?_)
  · rintro x (hx | ⟨n, rfl⟩)
    · have hx' : x = 0 := hx
      rw [hx']
      norm_num
    · have h := ReciprocalSubsets.reciprocal_le_one n
      change 1 / ((n : ℝ) + 1) < 3 / 2
      change 1 / ((n : ℝ) + 1) ≤ 1 at h
      linarith
  · rintro x ((hx | hx) | (hx | hx))
    · have hx' : x = 9 / 2 := hx
      rw [hx']; norm_num
    · change (3 : ℝ) / 2 < x
      linarith [hx.1]
    · change (3 : ℝ) / 2 < x
      linarith [hx.1]
    · change (3 : ℝ) / 2 < x
      linarith [hx.1]

/-- The closure is compact, as a finite union of compact components. -/
theorem compact_closure : CompactSpace ClosureSpace := by
  apply isCompact_iff_compactSpace.mp
  rw [closure_original]
  exact ((FortSpaces.isCompact_harmonicSet.union isCompact_singleton).union
    isCompact_Icc).union (isCompact_Icc.union isCompact_Icc)

/-- The closure inherits a metric from the real line. -/
theorem metrizable_closure : MetrizableSpace ClosureSpace := inferInstance

/-- The convergent-sequence component is not locally connected. -/
theorem harmonic_not_locallyConnected : ¬LocallyConnectedSpace FortSpaces.harmonicSet := by
  intro h
  obtain ⟨e, _⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have : LocallyConnectedSpace (OnePoint ℕ) := (Homeomorph.locallyConnectedSpace_iff e).mpr h
  have : DiscreteTopology (OnePoint ℕ) := discreteTopology_of_locallyConnectedSpace
  have : Finite (OnePoint ℕ) := finite_of_compact_of_discrete
  exact Infinite.not_finite this

/-- Local connectedness fails on the open convergent-sequence component. -/
theorem not_locallyConnected_closure : ¬LocallyConnectedSpace ClosureSpace := by
  intro h
  have : LocallyConnectedSpace (FortSpaces.harmonicSet ⊕ remainder) :=
    (Homeomorph.locallyConnectedSpace_iff closureSplit).mp h
  exact harmonic_not_locallyConnected
    ((show IsOpenEmbedding (Sum.inl : FortSpaces.harmonicSet →
      FortSpaces.harmonicSet ⊕ remainder) from IsOpenEmbedding.inl).locallyConnectedSpace)

/-- A compact interval inside the closure. -/
def closureInterval (t : unitInterval) : ClosureSpace :=
  ⟨(t : ℝ) + 5, subset_closure (Or.inr (Or.inr
    ⟨by linarith [t.property.1], by linarith [t.property.2]⟩))⟩

/-- The interval parametrization is continuous. -/
theorem continuous_closureInterval : Continuous closureInterval :=
  (continuous_subtypeVal.add_const 5).subtype_mk _

/-- The compact closure is nonempty. -/
theorem nonempty_closure : Nonempty ClosureSpace := ⟨closureInterval 0⟩

/-- The separated sequence component witnesses disconnectedness. -/
theorem not_preconnected_closure : ¬PreconnectedSpace ClosureSpace := by
  intro h
  have : Nonempty FortSpaces.harmonicSet := ⟨⟨0, Or.inl rfl⟩⟩
  have : Nonempty remainder := ⟨⟨9 / 2, Or.inl (Or.inl rfl)⟩⟩
  exact not_preconnectedSpace_sum ((Homeomorph.preconnectedSpace_iff closureSplit).mp h)

/-- The interval component contains a nonconstant path. -/
theorem not_totallyPathDisconnected_closure : ¬TotallyPathDisconnectedSpace ClosureSpace := by
  intro h
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((UnitInterval.joined 0 1).map continuous_closureInterval)
  have := congrArg Subtype.val he
  norm_num [closureInterval] at this

/-- The closure has continuum cardinality. -/
theorem cardinality_closure : CardinalityContinuum ClosureSpace := by
  apply le_antisymm
  · simpa only [Cardinal.mk_real] using Cardinal.mk_subtype_le (fun x : ℝ ↦ x ∈ closure original)
  · have hi : Function.Injective closureInterval := fun _ _ h ↦
      Subtype.ext (add_right_cancel (congrArg Subtype.val h))
    simpa only [Cardinal.mk_unitInterval] using Cardinal.mk_le_of_injective hi

end TopologyByExample.ClosureComplementSubsets

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ClosureComplementOriginal
section _Consolidated_004

/-!
# The open rational obstruction in the fourteen-set example

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClosureComplementSubsets

/-- The open rational interval in the final component. -/
abbrev RationalOpen := Ioo (7 : ℚ) 8

/-- Inclusion of the rational interval into the original real subset. -/
def rationalOpenInclusion (q : RationalOpen) : OriginalSpace :=
  ⟨(q.val : ℝ), Or.inl (Or.inr ⟨⟨q.val, rfl⟩,
    by exact_mod_cast q.property.1.le, by exact_mod_cast q.property.2⟩)⟩

/-- The rational interval is embedded with its usual topology. -/
theorem isEmbedding_rationalOpenInclusion : IsEmbedding rationalOpenInclusion :=
  IsEmbedding.subtypeVal.of_comp_iff.mp
    (Rat.isEmbedding_coe_real.comp IsEmbedding.subtypeVal)

/-- The embedded interval is relatively open in the original set. -/
theorem range_rationalOpenInclusion : range rationalOpenInclusion =
    (Subtype.val ⁻¹' Ioo (7 : ℝ) 8 : Set OriginalSpace) := by
  ext x
  constructor
  · rintro ⟨q, rfl⟩
    change 7 < (q.val : ℝ) ∧ (q.val : ℝ) < 8
    exact_mod_cast q.property
  · intro hx
    change 7 < x.val ∧ x.val < 8 at hx
    have hr : x.val ∈ range (fun q : ℚ ↦ (q : ℝ)) := by
      rcases x.property with (((hrec | hp) | hrat) | ((h23 | h34) | h56))
      · obtain ⟨n, hn⟩ := hrec
        have hb := ReciprocalSubsets.reciprocal_le_one n
        rw [hn] at hb
        exfalso
        linarith [hx.1]
      · have hp' : x.val = 9 / 2 := hp
        exfalso
        linarith [hx.1]
      · exact hrat.1
      · exfalso; linarith [hx.1, h23.2]
      · exfalso; linarith [hx.1, h34.2]
      · exfalso; linarith [hx.1, h56.2]
    obtain ⟨q, hq⟩ := hr
    have hqq : (7 : ℚ) < q ∧ q < 8 := by
      have hh : (7 : ℝ) < (q : ℝ) ∧ (q : ℝ) < 8 := by simpa only [hq] using hx
      exact_mod_cast hh
    exact ⟨⟨q, hqq⟩, Subtype.ext hq⟩

/-- The rational interval is an open subspace of the original set. -/
theorem isOpenEmbedding_rationalOpenInclusion : IsOpenEmbedding rationalOpenInclusion :=
  ⟨isEmbedding_rationalOpenInclusion, by
    rw [range_rationalOpenInclusion]
    exact isOpen_Ioo.preimage continuous_subtypeVal⟩

/-- The open rational interval is nonempty. -/
instance : Nonempty RationalOpen := ⟨⟨15 / 2, by norm_num⟩⟩

/-- No point of the open rational interval is isolated. -/
theorem rationalOpen_not_hasIsolatedPoint : ¬HasIsolatedPoint RationalOpen := by
  rintro ⟨q, hq⟩
  apply Rationals.not_hasIsolatedPoint
  refine ⟨q.val, ?_⟩
  simpa only [image_singleton] using
    isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap {q} hq

/-- The original set is not Baire because it has an open countable crowded subspace. -/
theorem not_baire_original : ¬BaireSpace OriginalSpace := by
  intro h
  have : BaireSpace RationalOpen := isOpenEmbedding_rationalOpenInclusion.baireSpace
  exact rationalOpen_not_hasIsolatedPoint
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace)

/-- The original set is not locally connected because its rational interval is not discrete. -/
theorem not_locallyConnected_original : ¬LocallyConnectedSpace OriginalSpace := by
  intro h
  have : LocallyConnectedSpace RationalOpen :=
    isOpenEmbedding_rationalOpenInclusion.locallyConnectedSpace
  have : DiscreteTopology RationalOpen := discreteTopology_of_locallyConnectedSpace
  exact rationalOpen_not_hasIsolatedPoint ⟨Classical.choice inferInstance, isOpen_discrete _⟩

/-- The isolated point in the original subset. -/
def isolatedOriginal : OriginalSpace := ⟨9 / 2, Or.inl (Or.inl (Or.inr rfl))⟩

/-- The original set is nonempty. -/
theorem nonempty_original : Nonempty OriginalSpace := ⟨isolatedOriginal⟩

/-- The original set inherits a metric from the real line. -/
theorem metrizable_original : MetrizableSpace OriginalSpace := inferInstance

/-- The isolated point makes the original space of second category in itself. -/
theorem hasIsolatedPoint_original : HasIsolatedPoint OriginalSpace := by
  refine ⟨isolatedOriginal, ?_⟩
  have he : ({isolatedOriginal} : Set OriginalSpace) = Subtype.val ⁻¹' Ioo (4 : ℝ) 5 := by
    ext x
    constructor
    · intro hx
      have hx' : x = isolatedOriginal := hx
      subst x
      norm_num [isolatedOriginal]
    · intro hx
      change 4 < x.val ∧ x.val < 5 at hx
      change x = isolatedOriginal
      apply Subtype.ext
      change x.val = 9 / 2
      rcases x.property with (((hr | hp) | hq) | ((h23 | h34) | h56))
      · obtain ⟨n, hn⟩ := hr
        have hb := ReciprocalSubsets.reciprocal_le_one n
        rw [hn] at hb
        linarith [hx.1]
      · exact hp
      · linarith [hx.2, hq.2.1]
      · linarith [hx.1, h23.2]
      · linarith [hx.1, h34.2]
      · linarith [hx.2, h56.1]
  rw [he]
  exact isOpen_Ioo.preimage continuous_subtypeVal

/-- The complement cannot be sigma-compact, since that would make the original set G-delta. -/
theorem not_sigmaCompact_complement : ¬SigmaCompactSpace ComplementSpace := by
  intro h
  obtain ⟨K, hK, hcover⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr h
  have he : original = ⋂ n, (K n)ᶜ := by
    rw [← compl_iUnion, hcover, compl_compl]
  have hg : IsGδ original := by
    rw [he]
    exact IsGδ.iInter (fun n ↦ (hK n).isClosed.isOpen_compl.isGδ)
  have : IsCompletelyMetrizableSpace OriginalSpace := hg.isCompletelyMetrizableSpace
  exact not_baire_original baireSpace_of_isCompletelyMetrizableSpace

end TopologyByExample.ClosureComplementSubsets

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LambdaConnectedness
section _Consolidated_005

/-!
# Connectedness obstructions from the real subspace of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.GillmanJerisonLambda

/-- The embedded real line prevents Λ from being biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace GillmanJerisonLambda :=
  not_biconnected_of_continuous_injective_real real continuous_real isEmbedding_real.injective

/-- Λ has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint GillmanJerisonLambda := by
  intro h
  let := h
  exact not_biconnectedSpace inferInstance

/-- The embedded real line supplies nonconstant paths in Λ. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : TotallyPathDisconnectedSpace ℝ :=
    TotallyPathDisconnectedSpace.of_injective isEmbedding_real.injective continuous_real
  have hs : Subsingleton ℝ := TotallyPathDisconnectedSpace.subsingleton
  exact zero_ne_one (hs.elim 0 1)

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.LambdaProfile
section _Consolidated_006

/-!
# The complete property profile of Gillman–Jerison's Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

end _Consolidated_006

-- Source: TopologyByExample.Spaces.LowerToronto
section _Consolidated_007

/-!
# A Toronto topology on the countable ordinals

Basic neighbourhoods are initial intervals with finitely many points
deleted. Each infinite ordinal is a limit of the sequence of finite
ordinals, and the finite ordinals are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open Ordinal

namespace TopologyByExample.LowerToronto

/-- The countable ordinals. -/
def Space := (ω₁ : Ordinal.{0}).ToType

instance : LinearOrder Space :=
  inferInstanceAs (LinearOrder (ω₁ : Ordinal.{0}).ToType)

instance : WellFoundedLT Space :=
  inferInstanceAs (WellFoundedLT (ω₁ : Ordinal.{0}).ToType)

instance : Uncountable Space := OmegaOne.instUncountable

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (Iic x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    rw [sdiff_inter]
    exact (hu x hx.1).union (hv x hx.2)
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (hs U hu x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun y _ ↦ (finite_singleton x).subset ?_⟩
  exact fun _ h ↦ not_not.mp h.2

private theorem initial (x : Space) {F : Set Space} (hf : F.Finite) :
    IsOpen (Iic x \ F) := by
  intro y hy
  apply hf.subset
  exact fun z hz ↦ by_contra fun h ↦ hz.2
    ⟨mem_Iic.mpr (le_trans (mem_Iic.mp hz.1) (mem_Iic.mp hy.1)), h⟩

private theorem order_type {Y : Set Space} (e : Space ≃ Y) : Nonempty (Space ≃o Y) := by
  have hle : typeLT Y ≤ typeLT Space := type_set_le _
  have hge : typeLT Space ≤ typeLT Y := by
    have h : typeLT Space = (#Space).ord := by
      rw [show typeLT Space = (ω₁ : Ordinal.{0}) from type_toType _]
      change _ = (#(ω₁ : Ordinal.{0}).ToType).ord
      rw [mk_toType, card_omega, ord_aleph]
    rw [h, mk_congr e]
    exact ord_le_type _
  obtain ⟨f⟩ := type_eq.mp (le_antisymm hge hle)
  exact ⟨⟨f.toEquiv, fun {x y} ↦ by
    rw [← not_lt, ← not_lt]
    exact not_congr (f.map_rel_iff)⟩⟩

/-- Increasing enumeration of any uncountable subset gives a homeomorphism. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨e⟩ := order_type b
  let f : Space → Space := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨⟨e.toEquiv, continuous_def.mpr ?_, continuous_def.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    intro x hx
    refine ((hu (f x) hx).preimage hi.injOn).subset ?_
    exact fun y hy ↦ ⟨e.monotone hy.1, hy.2⟩
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  let F := Iic (e.symm y) \ U
  refine ⟨Subtype.val ⁻¹' (Iic y.val \ f '' F), ?_,
    (initial y.val ((hu _ hy).image f)).preimage continuous_subtypeVal, mem_Iic.mpr le_rfl, ?_⟩
  · intro z hz
    by_contra hn
    exact hz.2 ⟨e.symm z, ⟨e.symm.monotone hz.1, hn⟩, by simp [f]⟩
  rintro ⟨x, hx, hx'⟩
  have he : e x = y := Subtype.ext hx'
  exact hx.2 (by simpa [← he] using (show e.symm y ∈ U from hy))

/-- Inclusion of the finite ordinals. -/
def fin (n : ℕ) : Space :=
  OmegaOne.mk ⟨n, (natCast_lt_omega0 n).trans omega0_lt_omega_one⟩

/-- First infinite ordinal. -/
def limit : Space := OmegaOne.mk ⟨omega0, omega0_lt_omega_one⟩

private theorem fin_lt (n : ℕ) : fin n < limit := by
  apply OmegaOne.toOrd_lt_toOrd.mp
  simp [fin, limit, natCast_lt_omega0]

private theorem fin_inj : Function.Injective fin := by
  intro n m h
  simpa [fin] using congrArg OmegaOne.toOrd h

/-- Each finite ordinal is isolated. -/
theorem clopen_fin (n : ℕ) : IsClopen ({fin n} : Set Space) := by
  refine ⟨isClosed_singleton, ?_⟩
  rintro x (rfl : x = fin n)
  refine (((finite_Iic n).image fin).subset ?_).subset sdiff_subset
  intro y hy
  have h : OmegaOne.toOrd y ≤ n := by
    simpa [fin] using OmegaOne.toOrd_le_toOrd.mpr (mem_Iic.mp hy)
  obtain ⟨m, hm⟩ := lt_omega0.mp (h.trans_lt (natCast_lt_omega0 n))
  exact ⟨m, Nat.cast_le.mp (hm ▸ h), OmegaOne.toOrd_injective (by simp [fin, hm])⟩

/-- Every infinite ordinal is a limit of the sequence of finite ordinals. -/
theorem tendsto_fin {x : Space} (h : limit ≤ x) : Tendsto fin atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨N, hN⟩ := ((ho _ hx).preimage fin_inj.injOn).bddAbove
  refine eventually_atTop.mpr ⟨N + 1, fun n hn ↦ hv ?_⟩
  exact by_contra fun he ↦ Nat.not_le_of_lt hn
    (hN (show n ∈ fin ⁻¹' (Iic x \ V) from ⟨(fin_lt _).le.trans h, he⟩))

/-- The minimum of each nonempty subspace is isolated in that subspace. -/
theorem scattered : ScatteredSpace Space :=
  scatteredSpace_of_isOpen_Iic fun x ↦ by simpa using initial x finite_empty

open CoherentTotallyDisconnected in
/-- Two compact saturated sets intersect in the infinite discrete set of finite ordinals. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  let : NoMaxOrder Space := OmegaOne.instNoMaxOrder
  obtain ⟨x, hx⟩ := exists_gt limit
  have hc := h.isCompact_inter _ _ (tendsto_fin le_rfl).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_fin hx.le).isCompact_insert_range (isSaturated_of_t1 _)
  have he : insert limit (range fin) ∩ insert x (range fin) = range fin := by
    ext y
    constructor
    · rintro ⟨rfl | h, rfl | h'⟩
      · exact (hx.ne rfl).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  apply infinite_range_of_injective fin_inj
  apply hc.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  exact ⟨_, (clopen_fin n).2, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩

private def parity (i : ℕ) := ⋃₀ range (fun n : ℕ ↦ ({fin (2 * n + i)} : Set Space))

private theorem parity_cozero (i : ℕ) : IsCozero (parity i) :=
  isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun _ ↦ clopen_zero (clopen_fin _).compl)

private theorem parity_closure (i : ℕ) : limit ∈ closure (parity i) := by
  have h : Tendsto (fun n : ℕ ↦ 2 * n + i) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ show id n ≤ 2 * n + i by simp; omega) tendsto_id
  exact mem_closure_of_tendsto ((tendsto_fin le_rfl).comp h) (Eventually.of_forall
    fun n ↦ mem_sUnion.mpr ⟨_, mem_range_self n, rfl⟩)

/-- The even and odd finite ordinals give disjoint cozero sets with intersecting closures. -/
theorem not_f_space : ¬ FSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := cozero_repr (parity_cozero 0)
  obtain ⟨g, hg⟩ := cozero_repr (parity_cozero 1)
  have hd : Disjoint (parity 0) (parity 1) := by
    apply disjoint_left.mpr
    intro z h₀ h₁
    obtain ⟨_, ⟨n, rfl⟩, hz⟩ := mem_sUnion.mp h₀
    obtain ⟨_, ⟨m, rfl⟩, hy⟩ := mem_sUnion.mp h₁
    have he := fin_inj ((mem_singleton_iff.mp hz).symm.trans (mem_singleton_iff.mp hy))
    omega
  have hh := h.out f g (by rwa [hf, hg])
  rw [hf, hg] at hh
  exact disjoint_left.mp hh (parity_closure 0) (parity_closure 1)

end TopologyByExample.LowerToronto

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ScatteredDoubleSolomon
section _Consolidated_008

/-!
# A double of Solomon's scattered space

The union of the zero graph and the graph of the positive part of the height above the
midpoint consists of two closed copies of Solomon's space. A clopen separation of the two
apexes would pull back to a clopen apex neighbourhood confined to the upper half.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.SolomonSystem.Space

namespace TopologyByExample.ScatteredDoubleSolomon

/-- The two graphs meet exactly at levels at most one half. -/
noncomputable def rise (x : SolomonScattered) : ℝ := max (height x - 1 / 2) 0

/-- The vertical displacement is continuous. -/
theorem continuous_rise : Continuous rise :=
  (continuous_height.sub continuous_const).max continuous_const

/-- The displacement as a continuous map. -/
noncomputable def displacement : C(SolomonScattered, ℝ) := ⟨rise, continuous_rise⟩

/-- The two-sheeted space as a subspace of a Tychonoff product. -/
abbrev Space := DoubleGraph.Space displacement

instance : Nontrivial Space :=
  ⟨⟨DoubleGraph.upper _ apex, DoubleGraph.lower _ apex, fun he ↦ by
    have h := congrArg (fun z : Space ↦ z.val.2) he
    change max (1 - 1 / 2 : ℝ) 0 = 0 at h
    norm_num at h⟩⟩

/-- The two apexes cannot be separated by a clopen partition. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace Space := by
  apply DoubleGraph.not_totallySeparatedSpace _ (p := apex)
  · change max (1 - 1 / 2 : ℝ) 0 ≠ 0
    norm_num
  · intro U hU hp hsub
    apply Solomon.not_clopen_apex_upper_half hU hp
    intro x hx
    by_contra hle
    exact hsub hx (max_eq_right (sub_nonpos.mpr (not_lt.mp hle)))

/-- The closed zero sheet witnesses failure of normality. -/
theorem not_normalSpace : ¬ NormalSpace Space := fun _ ↦
  SolomonScattered.not_normalSpace
    (DoubleGraph.isClosedEmbedding_lower displacement).normalSpace

/-- The closed zero sheet witnesses failure of countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace Space := fun _ ↦
  SolomonScattered.not_countablyMetacompactSpace
    (DoubleGraph.isClosedEmbedding_lower displacement).countablyMetacompactSpace

end TopologyByExample.ScatteredDoubleSolomon

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.SolomonVariantDouble
section _Consolidated_009

/-!
# A countably metacompact double with clopen-inseparable apexes

The two closed sheets retain the countable metacompactness of the space with repeated
isolated levels, while the obstruction to a clopen base separates neither tip from the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.SolomonVariantDouble

/-- The continuous displacement of the second sheet. -/
noncomputable def displacement : C(SolomonVariant.Space, ℝ) :=
  ⟨fun x ↦ max (SolomonVariant.coord x - 1 / 2) 0,
    (SolomonVariant.continuous_coord.sub continuous_const).max continuous_const⟩

/-- The union of the zero sheet and the displaced sheet. -/
abbrev Space := DoubleGraph.Space displacement

private theorem tip_nonzero : displacement SolomonVariant.tip ≠ 0 := by
  change max (SolomonVariant.coord SolomonVariant.tip - 1 / 2) 0 ≠ 0
  rw [SolomonVariant.coord_tip]
  norm_num

instance : Nontrivial Space :=
  ⟨⟨DoubleGraph.upper displacement SolomonVariant.tip,
    DoubleGraph.lower displacement SolomonVariant.tip,
    fun he ↦ tip_nonzero (congrArg (fun z : Space ↦ z.val.2) he)⟩⟩

theorem scatteredSpace : ScatteredSpace Space := by
  let := SolomonVariant.scatteredSpace
  infer_instance

theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let := SolomonVariant.countablyMetacompactSpace
  infer_instance

theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace Space := by
  apply DoubleGraph.not_totallySeparatedSpace displacement tip_nonzero
  intro C hC ht hc
  apply SolomonVariant.not_clopen_tip_upper_half hC ht
  intro x hx
  by_contra hle
  exact hc hx (max_eq_right (sub_nonpos.mpr (not_lt.mp hle)))

end TopologyByExample.SolomonVariantDouble

end

end _Consolidated_009
