/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinScale

/-!
# An initial match off the hyperplane

Scale the first coordinate and translate the last two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- An affine motion sending one fibre to another. -/
noncomputable def affine (c : ℂˣ) (v : Tail) : Motion where
  homeo :=
    { toFun := fun x ↦ (c.val * x.1, x.2 + v)
      invFun := fun x ↦ ((c⁻¹).val * x.1, x.2 - v)
      left_inv := by
        intro x
        simp
      right_inv := by
        intro x
        simp
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  direct := by
    intro γ hγ
    change Differentiable ℂ (fun z ↦ (c.val * (γ z).1, (γ z).2 + v))
    fun_prop
  backward := by
    intro γ hγ
    change Differentiable ℂ (fun z ↦ ((c⁻¹).val * (γ z).1, (γ z).2 - v))
    fun_prop

theorem initial {x y : V} (hx : x ∈ H) (hy : y ∈ H) :
    ∃ (c : ℂˣ) (f : Motion), Scales c f ∧ f x = y := by
  let c := Units.mk0 (y.1 / x.1) (div_ne_zero hy hx)
  exact ⟨c, affine c (y.2 - x.2), fun _ ↦ rfl,
    Prod.ext (div_mul_cancel₀ y.1 hx) (by
      change x.2 + (y.2 - x.2) = y.2
      abel)⟩

end TopologyByExample.VerticalBernstein
