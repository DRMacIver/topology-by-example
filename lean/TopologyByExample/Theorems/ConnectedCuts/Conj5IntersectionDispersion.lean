/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersionPair

/-!
# Countable dispersion sets in intersections of Polish connected subspaces

Two connected Polish subspaces of a biconnected space have an intersection
containing a countable dispersion set for at least one of the subspaces.
The ambient space need not be Polish, the subspaces need not be closed,
and dispersion points are not excluded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Conj5IntersectionDispersion

universe u

private theorem subtype_image_compl {X : Type u} {C : Set X} (A : Set C) :
    Subtype.val '' Aᶜ = C \ Subtype.val '' A := by
  rw [image_compl_eq_range_sdiff_image Subtype.val_injective, Subtype.range_coe]

/-- The intersection of two connected Polish subspaces of a biconnected space
contains a countable dispersion set for at least one of those subspaces.
No closedness assumption on either subspace is needed. -/
theorem exists_countable_dispersion_subset_inter_of_polish_biconnected
    {X : Type u} [TopologicalSpace X] [BiconnectedSpace X]
    {C₀ C₁ : Set X} [PolishSpace C₀] [PolishSpace C₁]
    (hC₀ : IsPreconnected C₀) (hC₁ : IsPreconnected C₁) :
    ∃ D : Set X, D.Countable ∧ D ⊆ C₀ ∩ C₁ ∧
      (IsTotallyDisconnected (C₀ \ D) ∨ IsTotallyDisconnected (C₁ \ D)) := by
  classical
  by_contra hn
  let : BiconnectedSpace C₀ := biconnectedSpace_of_isPreconnected hC₀
  let : BiconnectedSpace C₁ := biconnectedSpace_of_isPreconnected hC₁
  let I₀ : Set C₀ := Subtype.val ⁻¹' C₁
  let I₁ : Set C₁ := Subtype.val ⁻¹' C₀
  have hno₀ : ∀ A : Set C₀, A ⊆ I₀ → A.Countable → ¬IsTotallyDisconnected Aᶜ := by
    intro A hAI hAc hAt
    apply hn
    refine ⟨Subtype.val '' A, hAc.image _, ?_, Or.inl ?_⟩
    · rintro x ⟨y, hy, rfl⟩
      exact ⟨y.property, hAI hy⟩
    · rw [← subtype_image_compl A]
      exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hAt
  have hno₁ : ∀ A : Set C₁, A ⊆ I₁ → A.Countable → ¬IsTotallyDisconnected Aᶜ := by
    intro A hAI hAc hAt
    apply hn
    refine ⟨Subtype.val '' A, hAc.image _, ?_, Or.inr ?_⟩
    · rintro x ⟨y, hy, rfl⟩
      exact ⟨hAI hy, y.property⟩
    · rw [← subtype_image_compl A]
      exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hAt
  obtain ⟨Y₀, hY₀g, _, hY₀n, hY₀rob⟩ := exists_robust_subspace I₀ hno₀
  obtain ⟨Y₁, hY₁g, _, hY₁n, hY₁rob⟩ := exists_robust_subspace I₁ hno₁
  let : PolishSpace Y₀ := hY₀g.polishSpace
  let : PolishSpace Y₁ := hY₁g.polishSpace
  let : Nontrivial Y₀ := hY₀n.coe_sort
  let : Nontrivial Y₁ := hY₁n.coe_sort
  let f₀ : Y₀ → X := fun y ↦ y.val.val
  let f₁ : Y₁ → X := fun y ↦ y.val.val
  have hf₀ : IsEmbedding f₀ := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hf₁ : IsEmbedding f₁ := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  apply not_robust_pair f₀ f₁ hf₀ hf₁
  · intro S hSc hSI
    have hsub : Subtype.val '' S ⊆ I₀ := by
      rintro y ⟨z, hzS, rfl⟩
      obtain ⟨w, hw⟩ := hSI ⟨z, hzS, rfl⟩
      change z.val.val ∈ C₁
      change w.val.val = z.val.val at hw
      rw [← hw]
      exact w.val.property
    have hc := (hY₀rob (Subtype.val '' S) hsub (hSc.image _)).1
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [subtype_image_compl S]
    exact hc
  · intro S hSc hSI
    have hsub : Subtype.val '' S ⊆ I₁ := by
      rintro y ⟨z, hzS, rfl⟩
      obtain ⟨w, hw⟩ := hSI ⟨z, hzS, rfl⟩
      change z.val.val ∈ C₀
      change w.val.val = z.val.val at hw
      rw [← hw]
      exact w.val.property
    have hc := (hY₁rob (Subtype.val '' S) hsub (hSc.image _)).1
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [subtype_image_compl S]
    exact hc

end TopologyByExample
