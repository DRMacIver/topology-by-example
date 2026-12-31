/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Turn
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Ring
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Turning a cube with support in a slightly larger cube

Let the size of the shear depend on the norm before normalizing.
The norm is preserved, so the inverse uses the very same parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

open Cancellation

variable {m : ℕ}

private def shear (a : ℝ) : E m ≃ₜ E m where
  toFun x := (x.1, x.2 - a * ‖x.1‖)
  invFun x := (x.1, x.2 + a * ‖x.1‖)
  left_inv _ := Prod.ext rfl (sub_add_cancel _ _)
  right_inv _ := Prod.ext rfl (add_sub_cancel_right _ _)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem shear_zero (a : ℝ) : shear (m := m) a 0 = 0 :=
  Prod.ext rfl (by change (0 : ℝ) - a * ‖(0 : V m)‖ = 0; simp)

private theorem shear_smul (a t : ℝ) (ht : 0 < t) (x : E m) :
    shear a (t • x) = t • shear a x := by
  refine Prod.ext rfl ?_
  change t * x.2 - a * ‖t • x.1‖ = t * (x.2 - a * ‖x.1‖)
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos ht]
  ring

private def swing (a : ℝ) : E m ≃ₜ E m :=
  normalizeHomeomorph (shear a) (shear_zero a) (shear_smul a)

private theorem swing_norm (a : ℝ) (x : E m) : ‖swing a x‖ = ‖x‖ :=
  normalizeRay_norm (shear_zero a) x

private theorem swing_cont {u : ℝ → ℝ} (hu : Continuous u) :
    Continuous fun x : E m ↦ swing (u ‖x‖) x := by
  let g (x : E m) := shear (u ‖x‖) x
  have hg : Continuous g :=
    continuous_fst.prodMk (continuous_snd.sub ((hu.comp continuous_norm).mul continuous_fst.norm))
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : x = 0
  · subst x
    have hz : swing (u ‖(0 : E m)‖) (0 : E m) = 0 :=
      norm_eq_zero.mp (by rw [swing_norm, norm_zero])
    rw [ContinuousAt, hz, tendsto_zero_iff_norm_tendsto_zero]
    simp only [swing_norm]
    simpa using continuous_norm.tendsto (0 : E m)
  have hn : ‖g x‖ ≠ 0 := norm_ne_zero_iff.mpr fun h ↦ hx
    ((shear _).injective (h.trans (shear_zero _).symm))
  exact (continuous_norm.continuousAt.div hg.norm.continuousAt hn).smul hg.continuousAt

private theorem swing_inv (a : ℝ) (x : E m) : swing (-a) x = (swing a).symm x := by
  have he : shear (-a) x = (shear a).symm x :=
    Prod.ext rfl (by change x.2 - -a * ‖x.1‖ = x.2 + a * ‖x.1‖; ring)
  change (‖x‖ / ‖shear (-a) x‖) • shear (-a) x =
    (‖x‖ / ‖(shear a).symm x‖) • (shear a).symm x
  rw [he]

private def variableSwing (u : ℝ → ℝ) (hu : Continuous u) : E m ≃ₜ E m where
  toFun x := swing (u ‖x‖) x
  invFun x := swing (-u ‖x‖) x
  left_inv x := by dsimp only; rw [swing_norm, swing_inv, Homeomorph.symm_apply_apply]
  right_inv x := by dsimp only; rw [swing_norm, swing_inv, Homeomorph.apply_symm_apply]
  continuous_toFun := swing_cont hu
  continuous_invFun := swing_cont (m := m) (u := fun t ↦ -u t) hu.neg

theorem turn_inside (m : ℕ) {R : ℝ} (hR : 1 < R) :
    ∃ W : E m ≃ₜ E m, (∀ x, R ≤ ‖x‖ → W x = x) ∧
      (∀ x, ‖W x‖ = ‖x‖) ∧ ∀ x, ‖x‖ ≤ 1 → W x = turn m x := by
  obtain ⟨f, h₁, h₂, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_Ici (a := R)) (isClosed_Iic (a := (1 : ℝ)))
    (disjoint_left.mpr fun _ hr ht ↦ hR.not_ge (le_trans hr ht))
  let u (t : ℝ) := 300 * f t
  let W := variableSwing (m := m) u (by unfold u; fun_prop)
  refine ⟨W, fun x hx ↦ ?_, fun x ↦ swing_norm (u ‖x‖) x, fun x hx ↦ ?_⟩
  · change swing (300 * f ‖x‖) x = x
    rw [show f ‖x‖ = 0 from h₁ hx, mul_zero]
    have he : shear 0 x = x := Prod.ext rfl
      (by change x.2 - 0 * ‖x.1‖ = x.2; simp)
    change (‖x‖ / ‖shear 0 x‖) • shear 0 x = _
    rw [he]
    by_cases hx' : x = 0
    · simp [hx']
    rw [div_self (norm_ne_zero_iff.mpr hx'), one_smul]
  · change swing (300 * f ‖x‖) x = _
    rw [show f ‖x‖ = 1 from h₂ hx, mul_one]
    rfl

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
