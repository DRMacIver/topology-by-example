/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Spaces.ClosureComplementOriginal`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ClosureComplementChart
section _Consolidated_001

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
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ClosureComplementOriginal
section _Consolidated_002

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
end _Consolidated_002
