/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SampleTrivialResolutions

/-!
# The three spaces on two points

Only the two singletons are optional open sets. Interchanging the two points
identifies the cases with just one open singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.SmallCardinalities

variable {X : Type*} [TopologicalSpace X]

private theorem sierpinski {x y : X} (h : x ≠ y) (ht : ∀ z, z = x ∨ z = y)
    (hx : IsOpen ({x} : Set X)) (hy : ¬ IsOpen ({y} : Set X)) :
    Nonempty (X ≃ₜ Prop) := by
  classical
  let f : X → Prop := fun z ↦ z = x
  let g : Prop → X := fun p ↦ if p then x else y
  have hfg : Function.LeftInverse g f := by
    intro z
    rcases ht z with rfl | rfl <;> simp [f, g, h.symm]
  have hgf : Function.RightInverse g f := by
    intro p
    by_cases hp : p <;> simp [f, g, hp, h.symm]
  refine ⟨⟨⟨f, g, hfg, hgf⟩, continuous_Prop.mpr hx, ?_⟩⟩
  apply continuous_def.mpr
  intro U hu
  by_cases h1 : y ∈ U
  · have h2 : x ∈ U := by
      by_contra h2
      have he : U = {y} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, h]
      exact hy (he ▸ hu)
    have he : g ⁻¹' U = Set.univ := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_univ
  by_cases h2 : x ∈ U
  · have he : g ⁻¹' U = {True} := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_singleton_true
  · have he : g ⁻¹' U = ∅ := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_empty

/-- The two-point spaces are discrete, indiscrete or Sierpiński. -/
theorem classify_pair [Nontrivial X] (h : ¬ 3 ≤ #X) :
    Nonempty (X ≃ₜ Bool) ∨ Nonempty (X ≃ₜ SampleTrivialResolutions.TwoPointIndiscrete) ∨
      Nonempty (X ≃ₜ Prop) := by
  classical
  have he : #X = 2 := by
    refine le_antisymm (le_of_not_gt ?_)
      (two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance))
    intro hlt
    apply h
    rw [← Order.succ_le_iff, (by norm_cast : Order.succ (2 : Cardinal) = 3)] at hlt
    exact hlt
  obtain ⟨x, y, hxy, hu⟩ := mk_eq_two_iff.mp he
  have ht (z : X) : z = x ∨ z = y := by
    have : z ∈ ({x, y} : Set X) := hu.symm ▸ mem_univ z
    simpa using this
  let e : Bool ≃ X := Equiv.ofBijective (fun b ↦ if b then x else y) (by
    constructor
    · intro a b
      cases a <;> cases b <;> simp [hxy, hxy.symm]
    · intro z
      rcases ht z with rfl | rfl
      · exact ⟨true, rfl⟩
      · exact ⟨false, rfl⟩)
  by_cases hx : IsOpen ({x} : Set X)
  · by_cases hy : IsOpen ({y} : Set X)
    · have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun z ↦ by
        rcases ht z with rfl | rfl <;> assumption
      exact Or.inl ⟨⟨e.symm, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩
    · exact Or.inr (Or.inr (sierpinski hxy ht hx hy))
  by_cases hy : IsOpen ({y} : Set X)
  · exact Or.inr (Or.inr (sierpinski hxy.symm (fun z ↦ (ht z).symm) hy hx))
  let f := e.symm.trans (WithTopology.equiv Bool ⊤).symm
  refine Or.inr (Or.inl ⟨⟨f, continuous_of_indiscreteTopology, ?_⟩⟩)
  apply continuous_def.mpr
  intro U hu'
  have he' : U = ∅ ∨ U = Set.univ := by
    by_cases h1 : x ∈ U <;> by_cases h2 : y ∈ U
    · exact Or.inr (eq_univ_of_forall fun z ↦ (ht z).elim (fun h ↦ h.symm ▸ h1)
        (fun h ↦ h.symm ▸ h2))
    · have he : U = {x} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, hxy.symm]
      exact (hx (he ▸ hu')).elim
    · have he : U = {y} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, hxy]
      exact (hy (he ▸ hu')).elim
    · left
      ext z
      rcases ht z with rfl | rfl <;> simp [h1, h2]
  rcases he' with rfl | rfl <;> simp

end TopologyByExample.SmallCardinalities
