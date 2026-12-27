/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonal
import Mathlib.Tactic.TypeStar

/-!
# Operations on regular Gδ sets

The regular Gδ sets are stable under countable intersections, finite unions
and images in clopen copies. Empty neighbourhood families are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace IsRegularGDelta

/-- Collect all the neighbourhood families into one family. -/
theorem iInter {ι : Type*} [Countable ι] {s : ι → Set X} (h : ∀ i, IsRegularGDelta (s i)) :
    IsRegularGDelta (⋂ i, s i) := by
  choose U hc ho he using h
  refine ⟨⋃ i, U i, countable_iUnion hc, ?_, Subset.antisymm ?_ ?_⟩
  · intro u hu
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu
    exact ⟨(ho i _ hi).1, (iInter_subset s i).trans (ho i _ hi).2⟩
  · intro x hx
    refine mem_iInter.mpr fun i ↦ (he i).subset (mem_iInter₂.mpr fun u hu ↦ ?_)
    exact mem_iInter₂.mp hx _ (mem_iUnion.mpr ⟨i, hu⟩)
  intro x hx
  refine mem_iInter₂.mpr fun u hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu
  exact subset_closure ((ho i u hi).2 (mem_iInter.mp hx i))

/-- Intersect two regular Gδ sets. -/
theorem inter {s t : Set X} (hs : IsRegularGDelta s) (ht : IsRegularGDelta t) :
    IsRegularGDelta (s ∩ t) := by
  have h : ∀ b : Bool, IsRegularGDelta (if b then s else t) := by
    rintro (_ | _) <;> assumption
  have he : (⋂ b : Bool, if b then s else t) = s ∩ t := by
    ext x
    simp [Bool.forall_bool, and_comm]
  rw [← he]
  exact iInter h

/-- For the union take pairwise unions of the two neighbourhood families. -/
theorem union {s t : Set X} (hs : IsRegularGDelta s) (ht : IsRegularGDelta t) :
    IsRegularGDelta (s ∪ t) := by
  obtain ⟨U, hc, ho, he⟩ := hs
  obtain ⟨V, hd, hp, hf⟩ := ht
  let W (p : Set X × Set X) := p.1 ∪ p.2
  refine ⟨W '' (U ×ˢ V), (hc.prod hd).image _, ?_, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨⟨u, v⟩, ⟨hu, hv⟩, rfl⟩
    exact ⟨(ho _ hu).1.union (hp _ hv).1, union_subset_union (ho _ hu).2 (hp _ hv).2⟩
  · intro x hx
    by_cases h : x ∈ s
    · exact Or.inl h
    rw [← he] at h
    simp only [mem_iInter, not_forall] at h
    obtain ⟨u, hu, h⟩ := h
    refine Or.inr (hf.subset (mem_iInter₂.mpr fun v hv ↦ ?_))
    have hw := mem_iInter₂.mp hx _ (mem_image_of_mem W
      (show (u, v) ∈ U ×ˢ V from ⟨hu, hv⟩))
    change x ∈ closure (u ∪ v) at hw
    rw [closure_union] at hw
    exact hw.resolve_left h
  intro x hx
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨⟨u, v⟩, ⟨hu, hv⟩, rfl⟩
  exact subset_closure (union_subset_union (ho _ hu).2 (hp _ hv).2 hx)

/-- A clopen embedding carries regular Gδ sets to regular Gδ sets. -/
theorem image {f : X → Y} (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f)
    {s : Set X} (h : IsRegularGDelta s) : IsRegularGDelta (f '' s) := by
  obtain ⟨U, hm, hu, he⟩ := h
  refine ⟨insert (range f) (Set.image f '' U), (hm.image _).insert _, ?_,
    Subset.antisymm ?_ ?_⟩
  · rintro v (rfl | ⟨u, h, rfl⟩)
    · exact ⟨ho.isOpen_range, image_subset_range _ _⟩
    exact ⟨ho.isOpenMap _ (hu u h).1, image_mono (hu u h).2⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := closure_minimal Subset.rfl hc.isClosed_range
      (mem_iInter₂.mp hy _ (Or.inl rfl))
    refine mem_image_of_mem _ (he.subset (mem_iInter₂.mpr fun u h ↦ ?_))
    rw [hc.isEmbedding.closure_eq_preimage_closure_image]
    exact mem_iInter₂.mp hy _ (Or.inr (mem_image_of_mem _ h))
  intro y hy
  refine mem_iInter₂.mpr ?_
  rintro v (rfl | ⟨u, h, rfl⟩)
  · exact subset_closure (image_subset_range _ _ hy)
  exact subset_closure (image_mono (hu u h).2 hy)

end IsRegularGDelta

end TopologyByExample
