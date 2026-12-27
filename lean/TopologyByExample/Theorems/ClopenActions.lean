/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Extending actions by the identity off a clopen part

A homeomorphism from a space onto a clopen subspace induces an
injective homomorphism of homeomorphism groups. All elements in
its image fix the complement pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {U : Set X}

/-- Extend every homeomorphism of a clopen copy of a space at once,
preserving the group operation and the action on the copy. -/
theorem exists_injective_clopen_homeomorphism_action (hu : IsClopen U) (e : Y ≃ₜ U) :
    ∃ F : (Y ≃ₜ Y) →* (X ≃ₜ X), Injective F ∧
      (∀ g y, F g (e y).val = (e (g y)).val) ∧ ∀ g x, x ∉ U → F g x = x := by
  classical
  let s : U ⊕ ↥(Uᶜ) ≃ₜ X := (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hu.isOpen.isOpenMap_subtypeVal.sumElim hu.compl.isOpen.isOpenMap_subtypeVal)
  let t : Y ⊕ ↥(Uᶜ) ≃ₜ X := (e.sumCongr (Homeomorph.refl _)).trans s
  let A (g : Y ≃ₜ Y) := g.sumCongr (Homeomorph.refl ↥(Uᶜ))
  let F : (Y ≃ₜ Y) →* (X ≃ₜ X) :=
    { toFun := fun g ↦ Homeomorph.conjEquiv t (A g)
      map_one' := by
        ext x
        obtain ⟨y, rfl⟩ := t.surjective x
        change t (A 1 (t.symm (t y))) = t y
        rw [t.symm_apply_apply]
        cases y <;> rfl
      map_mul' := by
        intro g h
        have he : A (g * h) = (A h).trans (A g) := by
          ext x
          cases x <;> rfl
        rw [he, Homeomorph.conjEquiv_trans]
        rfl }
  have hl (g : Y ≃ₜ Y) (a : Y ⊕ ↥(Uᶜ)) : F g (t a) = t (A g a) := by
    change t (A g (t.symm (t a))) = _
    rw [t.symm_apply_apply]
  refine ⟨F, ?_, fun g y ↦ hl g (Sum.inl y), fun g x hx ↦ hl g (Sum.inr ⟨x, hx⟩)⟩
  intro g h hh
  ext y
  have he := hl g (Sum.inl y)
  rw [hh, hl] at he
  exact (Sum.inl.inj (t.injective he)).symm

end TopologyByExample
