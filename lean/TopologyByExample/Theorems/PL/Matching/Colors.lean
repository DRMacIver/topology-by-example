/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Trees

/-!
# Joining triangles across chosen edges

Colour the triangles of a closed surface, starting with a distinct colour for each one.
An edge separating distinct colours may be removed from the spanning graph when those
colours are identified. Thus, keeping a prescribed family of edges, we can arrange that
each of the final colour classes has boundary contained in the prescribed family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

open Surface

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}
  {B E : Finset (Finset V)} {f : Finset V → Finset V}

/-- Every edge separating differently coloured triangles belongs to the specified family. -/
def Separates (K : PreAbstractSimplicialComplex V) (E : Finset (Finset V))
    (f : Finset V → Finset V) : Prop :=
  ∀ e ∈ cells K 2, ∀ t ∈ above (cells K 3) e, ∀ u ∈ above (cells K 3) e, f t ≠ f u → e ∈ E

variable [DecidableEq V]

/-- The triangles of one colour. -/
def region (K : PreAbstractSimplicialComplex V) (f : Finset V → Finset V) (c : Finset V) :=
  {t ∈ cells K 3 | f t = c}

/-- The colour class is a family of triangles. -/
theorem region_subset (K : PreAbstractSimplicialComplex V) (f : Finset V → Finset V)
    (c : Finset V) : region K f c ⊆ cells K 3 :=
  filter_subset _ _

/-- A boundary edge of a colour class separates two distinct colours. -/
theorem Separates.rim_subset (hsep : Separates K E f) (h : SphericalSurface K)
    (c : Finset V) : rim (region K f c) ⊆ E := by
  intro e he
  have he' := mem_rim.mp he
  obtain ⟨t, ht, het⟩ := he'.exists
  obtain ⟨ht3, htc⟩ := mem_filter.mp ht
  have heK : e ∈ cells K 2 := by
    refine mem_cells.mpr ⟨?_, he'.1⟩
    exact (K.isRelLowerSet_faces (mem_cells.mp ht3).1).2 het
      (card_pos.mp (by rw [he'.1]; decide))
  have hlt : #(above (region K f c) e) < #(above (cells K 3) e) := by
    rw [he'.2, h.paired _ heK]; decide
  obtain ⟨u, hu, hu'⟩ := exists_mem_notMem_of_card_lt_card hlt
  refine hsep e heK t (mem_above.mpr ⟨ht3, het⟩) u hu fun htu ↦ hu' ?_
  obtain ⟨hu3, heu⟩ := mem_above.mp hu
  exact mem_above.mpr ⟨mem_filter.mpr ⟨hu3, htu.symm.trans htc⟩, heu⟩

private theorem identify {α β : Type*} [DecidableEq β] {T : Finset α}
    {f : α → β} {a b : β} (ha : a ∈ T.image f) (hb : b ∈ T.image f) (hne : a ≠ b) :
    ∃ g : β → β, g a = g b ∧ #(T.image (g ∘ f)) + 1 = #(T.image f) := by
  let g : β → β := fun x ↦ if x = a then b else x
  have hg : (T.image f).image g = (T.image f).erase a := by
    ext x
    rw [mem_image, mem_erase]
    constructor
    · rintro ⟨y, hy, rfl⟩
      by_cases h : y = a
      · rw [show g y = b from ite_eq_left h]
        exact ⟨hne.symm, hb⟩
      · rw [show g y = y from ite_eq_right h]
        exact ⟨h, hy⟩
    · rintro ⟨hxa, hx⟩
      exact ⟨x, hx, ite_eq_right hxa⟩
  refine ⟨g, ?_, ?_⟩
  · simp only [g, ite_eq_left, ite_eq_right hne.symm]
  · rw [← image_image, hg]
    exact card_erase_add_one ha

private theorem erase_step (h : SphericalSurface K) (hsep : Separates K E f)
    (hspan : Spans K E) {t u e : Finset V} (he : e ∈ cells K 2)
    (ht : t ∈ above (cells K 3) e) (hu : u ∈ above (cells K 3) e) (hne : f t ≠ f u) :
    ∃ f' : Finset V → Finset V, Spans K (E.erase e) ∧ Separates K (E.erase e) f' ∧
      #((cells K 3).image f') + 1 = #((cells K 3).image f) := by
  obtain ⟨ht3, het⟩ := mem_above.mp ht
  obtain ⟨hu3, heu⟩ := mem_above.mp hu
  obtain ⟨g, htu, hcard⟩ :=
    identify (mem_image_of_mem f ht3) (mem_image_of_mem f hu3) hne
  refine ⟨g ∘ f, ?_, ?_, hcard⟩
  · have hr := region_subset K f (f t)
    apply hspan.erase_of_rim ((SphericalSurface.triangles K).mono hr) (h.thin.mono hr)
      (hsep.rim_subset h (f t))
    refine mem_rim.mpr (h.thin.exposed_of_cross hr (mem_cells.mp he).2
      (mem_filter.mpr ⟨ht3, rfl⟩) het hu3 heu ?_)
    exact fun hum ↦ hne (mem_filter.mp hum).2.symm
  · have heq : above (cells K 3) e = {t, u} := by
      symm
      refine eq_of_subset_of_card_le (insert_subset ht (singleton_subset_iff.mpr hu)) ?_
      rw [h.paired _ he, card_eq_two.mpr ⟨t, u, ne_of_apply_ne f hne, rfl⟩]
    have hec (s : Finset V) (hs : s ∈ above (cells K 3) e) : (g ∘ f) s = g (f u) := by
      rw [heq, mem_insert, mem_singleton] at hs
      rcases hs with rfl | rfl
      · exact htu
      · rfl
    intro d hd s hs r hr hdiff
    refine mem_erase.mpr ⟨?_, hsep d hd s hs r hr (fun heq ↦ hdiff (congrArg g heq))⟩
    rintro rfl
    exact hdiff ((hec s hs).trans (hec r hr).symm)

private theorem reduce_colors (h : SphericalSurface K)
    (hB : B ⊆ E) (hE : E ⊆ cells K 2) (hspan : Spans K E)
    (hsep : Separates K E f) (heuler : #E + 2 = #(cells K 1) + #((cells K 3).image f)) :
    ∃ E' f', B ⊆ E' ∧ E' ⊆ cells K 2 ∧ Spans K E' ∧ Separates K B f' ∧
      #E' + 2 = #(cells K 1) + #((cells K 3).image f') := by
  induction E using Finset.strongInductionOn generalizing f with
  | _ E ih =>
    by_cases hdone : Separates K B f
    · exact ⟨E, f, hB, hE, hspan, hdone, heuler⟩
    unfold Separates at hdone
    push Not at hdone
    obtain ⟨e, he, t, ht, u, hu, hne, heB⟩ := hdone
    have heE := hsep e he t ht u hu hne
    obtain ⟨f', hspan', hsep', hc⟩ := erase_step h hsep hspan he ht hu hne
    refine ih _ (erase_ssubset heE) (subset_erase.mpr ⟨hB, heB⟩)
      (Subset.trans (erase_subset _ _) hE) hspan' hsep' ?_
    have := card_erase_add_one heE
    omega

/-- Keeping any prescribed family of edges, there is a connected spanning graph and a
colouring of the triangles such that distinct colours meet only along prescribed edges.
The number of colours records the number of edges in the spanning graph. -/
theorem exists_regions (h : SphericalSurface K) (hB : B ⊆ cells K 2) :
    ∃ E f, B ⊆ E ∧ E ⊆ cells K 2 ∧ Spans K E ∧ Separates K B f ∧
      #E + 2 = #(cells K 1) + #((cells K 3).image f) := by
  refine reduce_colors (f := id) h hB Subset.rfl (spans_cells h) ?_ ?_
  · exact fun _ he _ _ _ _ _ ↦ he
  · rw [image_id]
    exact h.euler.symm

end TopologyByExample.PL.Matching
