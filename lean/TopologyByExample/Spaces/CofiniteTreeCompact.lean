/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTree
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Compact subsets of the tree of cofinite blocks

A compact set meets only finitely many sibling groups, since one point
from each group gives a closed discrete subspace. Within each group every
subset is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteTree

/-- Remove the last step, fixing the root. -/
def parent (x : Space) : Space := List.tail x

@[simp] theorem parent_child (x : Space) (b : Bool) (n : ℕ) :
    parent (child x b n) = x := rfl

private theorem closed_of_injOn {S : Set Space} (hi : InjOn parent S) : IsClosed S := by
  refine isOpen_compl_iff.mp fun x b _ ↦ ?_
  by_cases h : ∃ n, child x b n ∈ S
  · obtain ⟨m, hm⟩ := h
    exact (eventually_ne x b (child x b m)).mono fun n hn hmem ↦ hn (hi hmem hm rfl)
  exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩

/-- Compact sets have only finitely many parents. -/
theorem finite_parents {K : Set Space} (hk : IsCompact K) : (parent '' K).Finite := by
  obtain ⟨S, hs, hi, he⟩ :=
    (show SurjOn parent K (parent '' K) from Subset.rfl).exists_subset_injOn_image_eq
  rw [← he]
  have hS := hk.of_isClosed_subset (closed_of_injOn hi) hs
  let U := fun x : Space ↦ (S \ {x})ᶜ
  obtain ⟨F, hf⟩ := hS.elim_finite_subcover U
    (fun _ ↦ (closed_of_injOn (hi.mono sdiff_subset)).isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, fun h ↦ h.2 rfl⟩)
  apply Set.Finite.image
  refine F.finite_toSet.subset fun x hx ↦ ?_
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hf hx)
  by_contra hn
  exact hm ⟨hx, fun he ↦ hn ((show x = y from he).symm ▸ hy)⟩

private theorem compact_group (K : Set Space) (x : Space) (b : Bool) :
    IsCompact (K ∩ range (child x b)) := by
  classical
  rcases (K ∩ range (child x b)).eq_empty_or_nonempty with h | ⟨y, hy⟩
  · rw [h]; exact isCompact_empty
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hy)
  obtain ⟨N, hn⟩ := eventually_atTop.1 (ho i x b ⟨y, Or.inr hy.2, hi⟩)
  have hf : ((K ∩ range (child x b)) \ U i).Finite := by
    refine ((finite_Iio N).image (child x b)).subset ?_
    rintro _ ⟨⟨_, n, rfl⟩, he⟩
    exact ⟨n, lt_of_not_ge fun h ↦ he (hn n h), rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert i F, fun z hz ↦ ?_⟩
  by_cases he : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, he⟩
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hF ⟨hz, he⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩

/-- Compactness is equivalent to lying in finitely many blocks. -/
theorem compact_iff {K : Set Space} : IsCompact K ↔ (parent '' K).Finite := by
  refine ⟨finite_parents, fun h ↦ ?_⟩
  have he : K = (K ∩ {([] : Space)}) ∪ ⋃ x ∈ parent '' K, ⋃ b, K ∩ range (child x b) := by
    apply Subset.antisymm
    · rintro (_ | ⟨⟨b, n⟩, x⟩) hx
      · exact Or.inl ⟨hx, rfl⟩
      exact Or.inr (mem_iUnion₂.mpr ⟨x, ⟨_, hx, rfl⟩, mem_iUnion.mpr
        ⟨b, hx, n, rfl⟩⟩)
    exact union_subset inter_subset_left (iUnion₂_subset fun _ _ ↦
      iUnion_subset fun _ ↦ inter_subset_left)
  rw [he]
  exact ((finite_singleton _).subset inter_subset_right).isCompact.union
    (h.isCompact_biUnion fun x _ ↦ isCompact_iUnion (compact_group K x))

instance : CoherentSpace Space :=
  ⟨fun _ _ hk _ _ _ ↦ compact_iff.mpr ((finite_parents hk).subset
    (image_mono inter_subset_left))⟩

/-- A neighbourhood of the root meets blocks with infinitely many parents. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro _
  let root : Space := []
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds root
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hm
  have ht := ho [] true ⟨[], self_mem_block _ _, hu⟩
  have avoid : ∀ᶠ n in atTop, ∀ y ∈ parent '' K, child [] true n ≠ y :=
    (eventually_all_finite (finite_parents hk)).mpr fun y _ ↦ eventually_ne _ _ y
  obtain ⟨n, hn, hne⟩ := (ht.and avoid).exists
  obtain ⟨m, h⟩ := (ho (child [] true n) true ⟨_, self_mem_block _ _, hn⟩).exists
  exact hne _ ⟨_, hs h, rfl⟩ rfl

end TopologyByExample.CofiniteTree
