/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Star selections and small refinements

Small point multiplicities turn full point stars into small subcovers.
Star-finite refinements do the same for selections of cover members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

variable {𝒱 : Set (Set X)} {U : ι → Set X}

private theorem small_cover {S : Set (Set X)} (hs : S ⊆ 𝒱) (hb : b.Small S)
    (hcov : ∀ x, ∃ V ∈ S, x ∈ V) (hr : OpenRefinement (range U) 𝒱) :
    ∃ t : Set ι, b.Small t ∧ univ ⊆ ⋃ i ∈ t, U i := by
  have hf (V : S) : ∃ i, V.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hr.refines _ (hs V.property)
    exact ⟨i, h⟩
  choose f hf using hf
  have hm : b.Small (range f) := by
    cases b
    · have : Finite S := (show S.Finite from hb).to_subtype
      exact finite_range f
    · have : Countable S := (show S.Countable from hb).to_subtype
      exact countable_range f
  refine ⟨range f, hm, fun x _ ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨V, hv⟩ : S), hf _ hx⟩

/-- Point-finite or point-countable refinements turn the matching point
selection into a finite or countable subcover. -/
theorem PointStar.subcover (h : PointStar b X) (hr : OpenRefinement (range U) 𝒱)
    (hp : ∀ x, b.Small {V ∈ 𝒱 | x ∈ V}) :
    ∃ t : Set ι, b.Small t ∧ univ ⊆ ⋃ i ∈ t, U i := by
  obtain ⟨A, ha, he⟩ := h 𝒱 hr.isOpen hr.cover
  let S := ⋃ x ∈ A, {V ∈ 𝒱 | x ∈ V}
  have hs : b.Small S := by
    cases b
    · exact Finite.biUnion ha fun x _ ↦ hp x
    · exact Countable.biUnion ha fun x _ ↦ hp x
  have hsub : S ⊆ 𝒱 := by
    intro V hm
    obtain ⟨_, _, hv⟩ := mem_iUnion₂.mp hm
    exact hv.1
  refine small_cover hsub hs (fun x ↦ ?_) hr
  obtain ⟨V, hv, hx, a, hm, hm'⟩ := mem_star.mp (he.symm ▸ mem_univ x : x ∈ star A 𝒱)
  exact ⟨V, mem_iUnion₂.mpr ⟨a, hm, hv, hm'⟩, hx⟩

/-- A star-finite refinement turns either family selection into a small subcover. -/
theorem FamilyStar.subcover (h : FamilyStar b X) (hr : OpenRefinement (range U) 𝒱)
    (hp : ∀ W ∈ 𝒱, {V ∈ 𝒱 | (V ∩ W).Nonempty}.Finite) :
    ∃ t : Set ι, b.Small t ∧ univ ⊆ ⋃ i ∈ t, U i := by
  obtain ⟨A, ha, hb, he⟩ := h 𝒱 hr.isOpen hr.cover
  let S := ⋃ W ∈ A, {V ∈ 𝒱 | (V ∩ W).Nonempty}
  have hs : b.Small S := by
    cases b
    · exact Finite.biUnion hb fun W hw ↦ hp W (ha hw)
    · exact Countable.biUnion hb fun W hw ↦ (hp W (ha hw)).countable
  have hsub : S ⊆ 𝒱 := by
    intro V hm
    obtain ⟨_, _, hv⟩ := mem_iUnion₂.mp hm
    exact hv.1
  refine small_cover hsub hs (fun x ↦ ?_) hr
  obtain ⟨V, hv, hx, W, hw, hn⟩ :=
    mem_family_star.mp (he.symm ▸ mem_univ x : x ∈ star (⋃₀ A) 𝒱)
  exact ⟨V, mem_iUnion₂.mpr ⟨W, hw, hv, hn⟩, hx⟩

omit [TopologicalSpace X] in
private theorem finite_cover (h : ∃ t : Set ι, ClosureCoverSize.finite.Small t ∧
    univ ⊆ ⋃ i ∈ t, U i) : ∃ t : Finset ι, univ ⊆ ⋃ i ∈ t, U i := by
  obtain ⟨t, ht, he⟩ := h
  exact ⟨(show t.Finite from ht).toFinset, by simpa only [Finite.mem_toFinset] using he⟩

omit [TopologicalSpace X] in
private theorem finite_multiplicity
    (hp : ∀ x, {v : 𝒱 | x ∈ (v : Set X)}.Finite) (x : X) :
    {V ∈ 𝒱 | x ∈ V}.Finite := by
  apply ((hp x).image Subtype.val).subset
  exact fun V hv ↦ ⟨⟨V, hv.1⟩, hv.2, rfl⟩

/-- Countable metacompactness suffices for the countable compactness conclusion. -/
theorem StronglyStarCompact.countablyCompact_of_countablyMetacompact
    [CountablyMetacompactSpace X] (h : StronglyStarCompact X) : CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_countable_open_cover'.mpr fun V ho hc ↦ ?_)
  obtain ⟨𝒱, hv, he, hp, hr⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range V) (countable_range V) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact PointStar.subcover h ⟨hv, he, hr⟩ (finite_multiplicity hp)

/-- Metacompact strongly star-compact spaces are compact. -/
theorem StronglyStarCompact.compact [MetacompactSpace X] (h : StronglyStarCompact X) :
    CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun V ho hc ↦ ?_⟩
  obtain ⟨𝒱, hv, he, hp, hr⟩ := MetacompactSpace.pointFinite_refinement
    (range V) (forall_mem_range.mpr ho) (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact finite_cover (PointStar.subcover h ⟨hv, he, hr⟩ (finite_multiplicity hp))

/-- Meta-Lindelöf strongly star-Lindelöf spaces are Lindelöf. -/
theorem StronglyStarLindelof.lindelof [hm : MetaLindelofSpace X] (h : StronglyStarLindelof X) :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun V ho hc ↦ ?_⟩
  obtain ⟨𝒱, hv, hp⟩ := hm.refineCover (range V) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact PointStar.subcover h (hv 0) hp

/-- Strongly paracompact star-compact spaces are compact. -/
theorem StarCompact.compact [hm : StronglyParacompactSpace X] (h : StarCompact X) :
    CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun V ho hc ↦ ?_⟩
  obtain ⟨𝒱, hv, hp⟩ := hm.refineCover (range V) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact finite_cover (FamilyStar.subcover h (hv 0) hp)

/-- Strongly paracompact star-Lindelöf spaces are Lindelöf. -/
theorem StarLindelof.lindelof [hm : StronglyParacompactSpace X] (h : StarLindelof X) :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun V ho hc ↦ ?_⟩
  obtain ⟨𝒱, hv, hp⟩ := hm.refineCover (range V) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact FamilyStar.subcover h (hv 0) hp

end TopologyByExample.StarCover
