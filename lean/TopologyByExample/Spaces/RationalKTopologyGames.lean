/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalKTopology
public import TopologyByExample.Theorems.CountableErrors
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Connectedness and games for the rational K-topology

Deleting arbitrary rational subsets preserves connectedness of the real line,
while each compact connected subset becomes a singleton. The irrational parts
of the usual compact intervals are compact relative to the refined space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RationalKTopology

/-- Two nonempty open sets covering the line meet at an irrational point. -/
theorem preconnectedSpace : PreconnectedSpace RationalKTopology := by
  constructor
  rintro _ _ ⟨U, hU, B, hB, rfl⟩ ⟨V, hV, D, hD, rfl⟩ hcov ⟨x, _, hx⟩ ⟨y, _, hy⟩
  have hc : (univ : Set ℝ) ⊆ U ∪ V := by
    intro t _
    rcases hcov (mem_univ (toReal.symm t)) with ht | ht
    · exact Or.inl (by simpa using ht.1)
    · exact Or.inr (by simpa using ht.1)
  obtain ⟨z, _, hz⟩ := isPreconnected_univ U V hU hV hc
    ⟨toReal x, mem_univ _, hx.1⟩ ⟨toReal y, mem_univ _, hy.1⟩
  obtain ⟨a, ha, haU, haV⟩ := exists_irrational_mem (hU.inter hV) ⟨z, hz⟩
  refine ⟨toReal.symm a, mem_univ _, ?_⟩
  simp only [mem_inter_iff, mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff]
  exact ⟨⟨haU, fun h ↦ ha (hB h)⟩, haV, fun h ↦ ha (hD h)⟩

/-- The real coordinate separates points. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace RationalKTopology := by
  intro h
  have he : toReal (toReal.symm 0) = toReal (toReal.symm 1) :=
    h.apply_eq_apply ⟨toReal, continuous_toReal⟩ (toReal.symm 0) (toReal.symm 1)
  simp at he

private theorem finite_rationals {K : Set RationalKTopology} (hk : IsCompact K) :
    (K ∩ toReal ⁻¹' ratSet).Finite := by
  let D := K ∩ toReal ⁻¹' ratSet
  have hd : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨sheet x, isOpen_sheet x, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, hDy⟩
      exact toReal.injective (by simpa [sheet, show toReal y ∈ ratSet from hDy.2] using hy)
    · rintro rfl
      exact ⟨mem_sheet_self _, hx⟩
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have hc : IsCompact D := hk.inter_right isClosed_ratSet
  have hf := (isCompact_iff_isCompact_univ.mp hc).finite_of_discrete
  exact finite_coe_iff.mp (finite_univ_iff.mp hf)

/-- The real image of a compact connected set cannot contain a nondegenerate interval. -/
theorem punctiformSpace : PunctiformSpace RationalKTopology := by
  refine ⟨fun K hk hconn ↦ ?_⟩
  have hfin := (finite_rationals hk).image toReal
  have hc := hconn.image toReal continuous_toReal.continuousOn
  have no_lt (x y : RationalKTopology) (hx : x ∈ K) (hy : y ∈ K)
      (hlt : toReal x < toReal y) : False := by
    obtain ⟨z, hz, hzI⟩ := exists_irrational_mem isOpen_Ioo (nonempty_Ioo.mpr hlt)
    have hn : z ∉ toReal '' (K ∩ toReal ⁻¹' ratSet) := by
      rintro ⟨a, ha, rfl⟩
      exact hz ha.2
    obtain ⟨q, hq, hnq⟩ := Rat.denseRange_cast.exists_mem_open
      (isOpen_Ioo.sdiff hfin.isClosed) ⟨z, hzI, hn⟩
    obtain ⟨u, hu, he⟩ := hc.Icc_subset (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
      ⟨hq.1.le, hq.2.le⟩
    exact hnq ⟨u, ⟨hu, q, he.symm⟩, he⟩
  intro x hx y hy
  exact toReal.injective (le_antisymm (not_lt.mp (no_lt y x hy hx))
    (not_lt.mp (no_lt x y hx hy)))

/-- The usual real metric controls neighbourhoods up to countable errors. -/
theorem stronglyChoquetSpace : StronglyChoquetSpace RationalKTopology := by
  refine StronglyChoquetSpace.of_countable_errors toReal.symm toReal.symm.injective
    (fun _ ↦ 0) (fun _ ↦ univ) (fun _ ↦ univ_mem) (fun x z _ ↦ ?_) ?_ ?_
  · exact Or.inr (Or.inr ⟨toReal.symm.surjective x, toReal.symm.surjective z, le_rfl⟩)
  · intro y W hW
    obtain ⟨_, hsub, ⟨U, hU, B, hB, rfl⟩, hy⟩ := mem_nhds_iff.mp hW
    refine ⟨U, hU.mem_nhds (by simpa using hy.1), B, countable_ratSet.mono hB, ?_⟩
    intro z hz hzn
    exact hsub (by simpa using (show z ∈ U \ B from ⟨hz, hzn⟩))
  · intro y V hV
    have hv : toReal ⁻¹' V ∈ 𝓝 (toReal.symm y) :=
      continuous_toReal.continuousAt.preimage_mem_nhds (by simpa)
    exact ⟨_, hv, fun z h ↦ by simpa using h⟩

/-- The irrational part of a usual compact set is compact relative to the refined line. -/
private theorem cover_irrationals {K : Set ℝ} (hk : IsCompact K) {U : Set (Set RationalKTopology)}
    (hU : CoverGames.Legal .point U) :
    ∃ V ⊆ U, V.Finite ∧ toReal ⁻¹' (K \ ratSet) ⊆ ⋃₀ V := by
  choose! O hO B hB hrep using fun s hs ↦ isOpen_iff.mp (hU.2.1 s hs)
  have hc : K ⊆ ⋃ s ∈ U, O s := by
    intro y _
    obtain ⟨s, hs, hsub⟩ := hU.2.2.2 {toReal.symm y} ⟨_, rfl⟩
    have hy := hsub (mem_singleton _)
    rw [← hrep s hs] at hy
    exact mem_iUnion₂.mpr ⟨s, hs, by simpa using hy.1⟩
  obtain ⟨V, hv, hf, hcov⟩ := hk.elim_finite_subcover_image hO hc
  refine ⟨V, hv, hf, fun x hx ↦ ?_⟩
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (hcov hx.1)
  refine ⟨s, hs, ?_⟩
  rw [← hrep s (hv hs)]
  exact ⟨hxs, fun h ↦ hx.2 (hB s (hv hs) h)⟩

/-- Add one rational to each relatively compact piece of the irrational part. -/
theorem sigmaRelative : CoverGames.SigmaRelative RationalKTopology := by
  obtain ⟨K, hk, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := ℝ)
  obtain ⟨q, hq⟩ := countable_iff_exists_subset_range.mp countable_ratSet
  refine ⟨fun n ↦ insert (toReal.symm (q n)) (toReal ⁻¹' (K n \ ratSet)),
    eq_univ_of_forall fun x ↦ ?_, fun n U hU ↦ ?_⟩
  · by_cases hx : toReal x ∈ ratSet
    · obtain ⟨n, hn⟩ := hq hx
      exact mem_iUnion.mpr ⟨n, Or.inl (by simp [hn])⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (show toReal x ∈ ⋃ n, K n by rw [hcov]; trivial)
      exact mem_iUnion.mpr ⟨n, Or.inr ⟨hn, hx⟩⟩
  · obtain ⟨V, hv, hf, hsub⟩ := cover_irrationals (hk n) hU
    obtain ⟨v, hvU, hqv⟩ := hU.2.2.2 {toReal.symm (q n)} ⟨_, rfl⟩
    refine ⟨insert v V, insert_subset hvU hv, hf.insert _, ?_⟩
    rw [sUnion_insert]
    exact insert_subset (Or.inl (hqv (mem_singleton _))) (hsub.trans subset_union_right)

end TopologyByExample.RationalKTopology
