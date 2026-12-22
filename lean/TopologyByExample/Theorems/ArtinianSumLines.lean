/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupSums
import TopologyByExample.Theorems.ProjectionGroupSizes
import Mathlib.Tactic.TypeStar

/-!
# Distinguishing summands by actions along connected fibres

A connected vertical line cannot enter a summand with finite group if the
symmetries acting on it form an infinite group. Conjugating this action
back into the finite group would give an injection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups

variable {X S Y : Type*} [TopologicalSpace X] [TopologicalSpace S] [TopologicalSpace Y]

/-- In a sum with a finite-group summand, every connected vertical line of
the other summand stays there if the vertical factor has infinite group. -/
theorem sum_invariant_of_lines [FiniteHomeomorphismGroup X] [PreconnectedSpace Y]
    (hi : ¬FiniteHomeomorphismGroup Y) :
    ∀ f : X ⊕ (S × Y) ≃ₜ X ⊕ (S × Y), f '' range Sum.inl = range Sum.inl := by
  classical
  apply sum_preserves_inl_of_image_inr_subset
  intro f
  rintro _ ⟨_, ⟨⟨s, y⟩, rfl⟩, rfl⟩
  let U := range (Sum.inl : X → X ⊕ (S × Y))
  have line (t : S) (v w : Y) : f (.inr (t, v)) ∈ U ↔ f (.inr (t, w)) ∈ U := by
    let a : Y → X ⊕ (S × Y) := fun z ↦ f (.inr (t, z))
    have ha : Continuous a :=
      f.continuous.comp (continuous_inr.comp (continuous_const.prodMk continuous_id))
    have h : IsClopen (a ⁻¹' U) := isClopen_range_inl.preimage ha
    change v ∈ a ⁻¹' U ↔ w ∈ a ⁻¹' U
    rcases preconnectedSpace_iff_clopen.mp inferInstance _ h with he | he <;> simp [he]
  cases hy : f (.inr (s, y)) with
  | inr z => exact mem_range_self z
  | inl x =>
    exfalso
    have hline (z : Y) : f (.inr (s, z)) ∈ U := (line s z y).mpr ⟨x, hy.symm⟩
    let m (g : Y ≃ₜ Y) := (Homeomorph.refl X).sumCongr ((Homeomorph.refl S).prodCongr g)
    let k (g : Y ≃ₜ Y) := f.symm.trans ((m g).trans f)
    have h (g : Y ≃ₜ Y) (z : X ⊕ (S × Y)) : k g z ∈ U ↔ z ∈ U := by
      obtain ⟨z, rfl⟩ := f.surjective z
      change f (m g (f.symm (f z))) ∈ U ↔ _
      rw [f.symm_apply_apply]
      rcases z with z | ⟨t, w⟩
      · rfl
      exact line t (g w) w
    choose a b hab using fun g ↦ IndependentProjection.exists_sumCongr_of_preserves (k g) (h g)
    have := FiniteHomeomorphismGroup.out (X := X)
    apply hi
    refine ⟨Finite.of_injective a ?_⟩
    intro g d he
    refine Homeomorph.ext fun z ↦ ?_
    have eq : k g (f (.inr (s, z))) = k d (f (.inr (s, z))) := by
      obtain ⟨q, hq⟩ := hline z
      rw [← hq, hab, hab, he]
      rfl
    change f (m g (f.symm (f (.inr (s, z))))) = f (m d (f.symm (f (.inr (s, z))))) at eq
    rw [f.symm_apply_apply] at eq
    exact congrArg Prod.snd (Sum.inr.inj (f.injective eq))

end TopologyByExample.HomeoGroups
