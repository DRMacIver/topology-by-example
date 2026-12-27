/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointBranches

/-!
# The Pytkeev property for maximal almost disjoint families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

open FilterTree

private theorem hits {A : Set ℕ} (ha : ¬ mad.Small A) :
    {C ∈ infiniteMADFamily | (C ∩ A).Infinite}.Infinite := by
  intro hf
  let H := {C ∈ infiniteMADFamily | (C ∩ A).Infinite}
  have hi : (A \ ⋃₀ H).Infinite :=
    fun h ↦ ha ((mad_small A).mpr ⟨H, fun _ he ↦ he.1, hf, h⟩)
  obtain ⟨C, hc, h⟩ := maximal_infiniteMADFamily.meets_infinite _ hi
  have hh : C ∈ H := ⟨hc, h.mono (inter_subset_inter_right C sdiff_subset)⟩
  obtain ⟨d, hd, _, hn⟩ := h.nonempty
  exact hn (mem_sUnion.mpr ⟨C, hh, hd⟩)

theorem mad_pytkeev : PytkeevSpace mad.Domain := by
  refine mad.pytkeev_iff.mpr fun A ha ↦ ?_
  let C := (hits ha).natEmbedding
  let B (n : ℕ) := ((C n.unpair.1).val ∩ A) \ Iio n.unpair.2
  refine ⟨B, fun n ↦ ⟨fun _ h ↦ h.1.2,
    (C n.unpair.1).property.2.sdiff (finite_Iio _)⟩, ?_⟩
  intro S hs
  obtain ⟨H, hh, hf, he⟩ := (mad_small S).mp hs
  have hi := (infinite_range_of_injective (Subtype.val_injective.comp C.injective))
  obtain ⟨_, ⟨i, rfl⟩, hn⟩ := hi.exists_notMem_finite hf
  have hc : ((C i).val ∩ S).Finite := by
    apply (he.union (hf.biUnion fun T ht ↦ maximal_infiniteMADFamily.finite_inter
      (C i).property.1 (hh ht) (fun h ↦ hn (show (C i).val ∈ H by rwa [h])))).subset
    rintro d ⟨hd, hs⟩
    by_cases hu : d ∈ ⋃₀ H
    · obtain ⟨T, ht, hm⟩ := mem_sUnion.mp hu
      exact Or.inr (mem_iUnion₂.mpr ⟨T, ht, hd, hm⟩)
    exact Or.inl ⟨hs, hu⟩
  obtain ⟨m, hm⟩ := hc.bddAbove
  refine ⟨Nat.pair i (m + 1), ?_⟩
  simp only [B, Nat.unpair_pair]
  exact fun d hd h ↦ hd.2 (Nat.lt_succ_of_le (hm ⟨hd.1.1, h⟩))

theorem mad_tree_pytkeev : PytkeevSpace FamilyTree :=
  (mad.pytkeev_tree (familyFilter infiniteMADFamily) (fun _ ↦ Iff.rfl)).mpr mad_pytkeev

end TopologyByExample.IdealPoint
