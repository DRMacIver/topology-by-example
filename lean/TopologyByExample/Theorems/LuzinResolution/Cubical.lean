/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.SlabCube
public import TopologyByExample.Theorems.LuzinResolution.Motion

/-!
# Approximating by retractions onto cubes

Products of resolved prisms admit arbitrarily close retractions
whose images are cubes, with three coordinates per factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

/-- Each factor needs three interval coordinates. -/
abbrev Cube (ι : Type*) := ι × Fin 3 → I

/-- A product of resolved prisms admits arbitrarily close retractions
onto copies of the product of three-cubes. -/
theorem cubical {R : Set (Family E × Family E)} (hr : IsOpen R) (hd : ∀ p, (p, p) ∈ R) :
    ∃ (f : C(Family E, Cube ι)) (g : C(Cube ι, Family E)),
      LeftInverse f g ∧ ∀ p, (p, g (f p)) ∈ R := by
  obtain ⟨r, k, hr', hk, hfix, hclose⟩ := approximate hr hd
  let e (i) := Classical.choice (slab_cube (E i) hr')
  let F (p : Family E) (a : ι × Fin 3) :=
    (e a.1).symm (⟨k p a.1, hk p a.1⟩ : slab (E a.1) r) a.2
  let G (x : Cube ι) (i : ι) := (e i fun n ↦ x (i, n)).val
  have hF : Continuous F := continuous_pi fun a ↦
    (continuous_apply a.2).comp ((e a.1).symm.continuous.comp
      (((continuous_apply a.1).comp k.continuous).subtype_mk _))
  have hG : Continuous G := continuous_pi fun i ↦
    continuous_subtypeVal.comp ((e i).continuous.comp
      (continuous_pi fun n ↦ continuous_apply (i, n)))
  refine ⟨⟨F, hF⟩, ⟨G, hG⟩, fun x ↦ ?_, fun p ↦ ?_⟩
  · have he : k (G x) = G x := hfix _ fun i ↦ (e i _).property
    funext a
    change (e a.1).symm ⟨k (G x) a.1, hk _ _⟩ a.2 = x a
    have h : (⟨k (G x) a.1, hk _ _⟩ : slab (E a.1) r) =
        e a.1 (fun n ↦ x (a.1, n)) := Subtype.ext (congrFun he a.1)
    rw [h, Homeomorph.symm_apply_apply]
  have he : G (F p) = k p := funext fun i ↦
    congrArg Subtype.val ((e i).apply_symm_apply (⟨k p i, hk p i⟩ : slab (E i) r))
  change (p, G (F p)) ∈ R
  exact he.symm ▸ hclose p

/-- The single factor is homeomorphic to the corresponding product. -/
noncomputable def singleton (E : Set ℝ) :
    Space E ≃ₜ Family (fun _ : Unit ↦ E) where
  toFun p _ := p
  invFun p := p ()
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun _ ↦ continuous_id
  continuous_invFun := continuous_apply ()

end Products

end TopologyByExample.LuzinResolution
