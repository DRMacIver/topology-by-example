/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenIntersections
import Mathlib.Tactic.TypeStar

/-!
# Unions and clopen images of open intersections

Combine families by pairwise unions. An embedding with clopen range
also allows the image of the whole family, adding the range itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {κ : Cardinal.{u}} {s t : Set X} {F : Set X → Set X} {G : Set Y → Set Y}

namespace HasOpenIntersection

/-- Form all pairwise unions if the operation preserves binary unions. -/
theorem union (hs : HasOpenIntersection s F κ) (ht : HasOpenIntersection t F κ)
    (hκ : ℵ₀ ≤ κ) (he : ∀ u, u ⊆ F u) (hF : ∀ u v, F (u ∪ v) = F u ∪ F v) :
    HasOpenIntersection (s ∪ t) F κ := by
  obtain ⟨U, ho, hu, hm⟩ := hs
  obtain ⟨V, hp, hv, hn⟩ := ht
  let W (p : Set X × Set X) := p.1 ∪ p.2
  have hm' : #(U ×ˢ V : Set (Set X × Set X)) ≤ κ := by
    rw [mk_setProd]
    exact (mul_le_mul' hm hn).trans_eq (mul_eq_self hκ)
  refine ⟨W '' (U ×ˢ V), ?_, Subset.antisymm ?_ ?_, mk_image_le.trans hm'⟩
  · rintro _ ⟨⟨u, v⟩, ⟨ha, hb⟩, rfl⟩
    exact ⟨(ho _ ha).1.union (hp _ hb).1, union_subset_union (ho _ ha).2 (hp _ hb).2⟩
  · intro x hx
    by_cases h : x ∈ s
    · exact Or.inl h
    rw [← hu] at h
    simp only [mem_iInter, not_forall] at h
    obtain ⟨u, ha, h⟩ := h
    refine Or.inr (hv.subset (mem_iInter₂.mpr fun v hb ↦ ?_))
    have hw := mem_iInter₂.mp hx _ (mem_image_of_mem W
      (show (u, v) ∈ U ×ˢ V from ⟨ha, hb⟩))
    change x ∈ F (u ∪ v) at hw
    rw [hF] at hw
    exact hw.resolve_left h
  intro x hx
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨⟨u, v⟩, ⟨ha, hb⟩, rfl⟩
  exact he _ (union_subset_union (ho _ ha).2 (hp _ hb).2 hx)


/-- Transfer by an open embedding when the operations agree on images and fix the range. -/
theorem image (h : HasOpenIntersection s F κ) {f : X → Y} (ho : IsOpenEmbedding f)
    (hκ : ℵ₀ ≤ κ) (he : ∀ v, v ⊆ G v) (hr : G (range f) ⊆ range f)
    (hp : ∀ u, f ⁻¹' G (f '' u) ⊆ F u) : HasOpenIntersection (f '' s) G κ := by
  obtain ⟨U, hu, ha, hm⟩ := h
  refine ⟨insert (range f) (Set.image f '' U), ?_, Subset.antisymm ?_ ?_,
    mk_insert_le.trans ((add_le_add (mk_image_le.trans hm)
      (one_le_aleph0.trans hκ)).trans_eq (add_eq_self hκ))⟩
  · rintro v (rfl | ⟨u, h, rfl⟩)
    · exact ⟨ho.isOpen_range, image_subset_range _ _⟩
    exact ⟨ho.isOpenMap _ (hu u h).1, image_mono (hu u h).2⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := hr (mem_iInter₂.mp hy _ (Or.inl rfl))
    refine mem_image_of_mem _ (ha.subset (mem_iInter₂.mpr fun u h ↦ ?_))
    exact hp u (mem_iInter₂.mp hy _ (Or.inr (mem_image_of_mem _ h)))
  intro y hy
  refine mem_iInter₂.mpr ?_
  rintro v (rfl | ⟨u, h, rfl⟩)
  · exact he _ (image_subset_range _ _ hy)
  exact he _ (image_mono (hu u h).2 hy)

/-- An open embedding preserves ordinary open intersections. -/
theorem image_id (h : HasOpenIntersection s id κ) {f : X → Y} (ho : IsOpenEmbedding f)
    (hκ : ℵ₀ ≤ κ) : HasOpenIntersection (f '' s) id κ :=
  h.image ho hκ (fun _ ↦ Subset.rfl) Subset.rfl
    (fun u ↦ (Set.preimage_image_eq u ho.injective).subset)

/-- A clopen embedding preserves intersections of closures of neighbourhoods. -/
theorem image_closure (h : HasOpenIntersection s closure κ) {f : X → Y}
    (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f) (hκ : ℵ₀ ≤ κ) :
    HasOpenIntersection (f '' s) closure κ :=
  h.image ho hκ (fun _ ↦ subset_closure) hc.isClosed_range.closure_eq.subset
    (fun u ↦ (hc.isEmbedding.closure_eq_preimage_closure_image u).symm.subset)

end HasOpenIntersection

end TopologyByExample.Cardinals
