/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFan

/-!
# Compact saturated sets and dense open sets in the paired fan

The two hub points share the only infinite least neighbourhood. Every dense
open set contains all the tips, and these form a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PairedFan

open Space

private theorem finite_or_hub (z : Space) :
    (near z).Finite ∨ near z = near (hub false) := by
  cases z with
  | hub _ => exact Or.inr rfl
  | tip _ _ _ => exact Or.inl (finite_range _)
  | endpoint x =>
    left
    refine Set.Finite.insert _ ?_
    refine (finite_range (fun p : Bool × Bool ↦ tip x p.1 p.2)).subset ?_
    rintro _ ⟨b, i, rfl⟩
    exact ⟨(b, i), rfl⟩

private theorem compact_inter_near (z w : Space) : IsCompact (near z ∩ near w) := by
  rcases finite_or_hub z with h | h
  · exact (h.subset inter_subset_left).isCompact
  rcases finite_or_hub w with g | g
  · exact (g.subset inter_subset_right).isCompact
  have he : near (hub false) = nhdsKer {hub false} := by
    ext
    rw [mem_nhdsKer_singleton, spec]
  rw [h, g, inter_self, he]
  exact isCompact_singleton.nhdsKer

private theorem finite_union_near {K : Set Space} (hk : IsCompact K) (hs : IsSaturated K) :
    ∃ F : Set Space, F.Finite ∧ K = ⋃ z ∈ F, near z := by
  have cover : K ⊆ ⋃ z ∈ K, near z := fun z hz ↦ mem_biUnion hz (mem_near z)
  obtain ⟨F, hf, hfin, hsub⟩ := hk.elim_finite_subcover_image (fun z _ ↦ near_open z) cover
  refine ⟨F, hfin, Subset.antisymm hsub (iUnion₂_subset fun z hz w hw ↦ ?_)⟩
  exact isSaturated_iff_forall_specLE.mp hs z (hf hz) w (specLE_iff_specializes.mpr (spec.mpr hw))

/-- Compact saturated sets are finite unions of least neighbourhoods, whose
pairwise intersections are compact. -/
theorem coherent : CoherentSpace Space := by
  constructor
  intro K L hk sk hl sl
  obtain ⟨F, hf, hF⟩ := finite_union_near hk sk
  obtain ⟨G, hg, hG⟩ := finite_union_near hl sl
  rw [hF, hG]
  simp_rw [iUnion_inter, inter_iUnion]
  exact hf.isCompact_biUnion fun z _ ↦ hg.isCompact_biUnion fun w _ ↦ compact_inter_near z w

private theorem has_tip (z : Space) : ∃ x b, tip x b false ∈ near z := by
  cases z with
  | hub _ => exact ⟨0, false, by simp⟩
  | endpoint x => exact ⟨x, false, by simp⟩
  | tip x b _ => exact ⟨x, b, by simp⟩

/-- Every nonempty open set contains a tip, and every dense open set contains
both points of every tip pair. -/
theorem baire : BaireSpace Space := by
  constructor
  intro f ho hd
  refine dense_iff_inter_open.mpr fun U hu ⟨z, hz⟩ ↦ ?_
  obtain ⟨x, b, hx⟩ := has_tip z
  refine ⟨_, near_sub hu hz hx, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := dense_iff_inter_open.mp (hd n) _ (near_open (tip x b false))
    ⟨_, mem_near _⟩
  exact near_sub (ho n) hi (by simp)

end TopologyByExample.PairedFan
