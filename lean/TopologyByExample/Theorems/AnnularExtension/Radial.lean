/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BrownMonotoneEngulfing
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Two radial contractions for an annular extension

One change of radius equals multiplication by two thirds on a thick shell and is
supported in the surrounding annulus. A second change of radius contracts a
central ball, fixing the exterior of a slightly larger ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex.CollarFill

open BrownMonotone

private theorem onto {f : ℝ → ℝ} (hc : Continuous f)
    (hl : ∀ x, x ≤ 0 → f x = x) (hu : ∀ x, 10 ≤ x → f x = x) :
    Function.Surjective f := by
  intro y
  have h : min y 0 ≤ max y 10 := (min_le_left _ _).trans (le_max_left _ _)
  have hm : y ∈ Icc (f (min y 0)) (f (max y 10)) := by
    rw [hl _ (min_le_right _ _), hu _ (le_max_right _ _)]
    exact ⟨min_le_left _ _, le_max_left _ _⟩
  obtain ⟨x, _, he⟩ := intermediate_value_Icc h hc.continuousOn hm
  exact ⟨x, he⟩

private def shellFn (t : ℝ) : ℝ :=
  min t (max (t / 2 + 1) (max (2 / 3 * t) (8 * t - 68)))

private theorem shellFn_low {t : ℝ} (ht : t ≤ 2) : shellFn t = t :=
  min_eq_left (le_max_of_le_left (by linarith))

private theorem shellFn_high {t : ℝ} (ht : 49 / 5 ≤ t) : shellFn t = t :=
  min_eq_left (le_max_of_le_right (le_max_of_le_right (by linarith)))

private def shellIso : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective shellFn
    (fun _ _ h ↦ min_lt_min h (max_lt_max (by linarith) (max_lt_max (by linarith) (by linarith))))
    (onto (by unfold shellFn; fun_prop) (fun _ ht ↦ shellFn_low (by linarith))
      (fun _ ht ↦ shellFn_high (by linarith)))

private theorem shellIso_zero : shellIso 0 = 0 := shellFn_low (by norm_num)

private def coreFn (t : ℝ) : ℝ := min t (max (t / 10) (10 * t - 45))

private theorem coreFn_high {t : ℝ} (ht : 5 ≤ t) : coreFn t = t :=
  min_eq_left (le_max_of_le_right (by linarith))

private def coreIso : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective coreFn
    (fun _ _ h ↦ min_lt_min h (max_lt_max (by linarith) (by linarith)))
    (onto (by unfold coreFn; fun_prop)
      (fun _ ht ↦ min_eq_left (le_max_of_le_left (by linarith)))
      (fun _ ht ↦ coreFn_high (by linarith)))

private theorem coreIso_zero : coreIso 0 = 0 := by
  change coreFn 0 = 0
  norm_num [coreFn]

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {x : E}

/-- Radial contraction supported in the shell of radii 2 to 9.8. -/
def shell : E ≃ₜ E := radialHomeomorph shellIso shellIso_zero

theorem shell_fixed (hx : ‖x‖ ≤ 2 ∨ 49 / 5 ≤ ‖x‖) : shell x = x :=
  radialHomeomorph_eq_self shellIso shellIso_zero
    (hx.elim (fun h ↦ shellFn_low h) (fun h ↦ shellFn_high h))

theorem shell_le (x : E) : ‖shell x‖ ≤ ‖x‖ :=
  (norm_radialMap shellIso shellIso_zero x).le.trans (min_le_left _ _)

theorem shell_gt (hx : 1 < ‖x‖) : 1 < ‖shell x‖ := by
  have h₁ : shellIso 1 = 1 := shellFn_low (by norm_num)
  exact h₁ ▸ (shellIso.strictMono hx).trans_le (norm_radialMap shellIso shellIso_zero x).ge

theorem shell_sub (hx : 22 / 5 ≤ ‖x‖) (hx' : ‖x‖ ≤ 46 / 5) :
    ‖shell x‖ ≤ ‖x‖ - 6 / 5 := by
  apply (norm_radialMap shellIso shellIso_zero x).le.trans
  change shellFn ‖x‖ ≤ _
  exact min_le_of_right_le (max_le (by linarith) (max_le (by linarith) (by linarith)))

theorem shell_smul (hx : 6 ≤ ‖x‖) (hx' : ‖x‖ ≤ 46 / 5) :
    shell x = (2 / 3 : ℝ) • x := by
  change (shellFn ‖x‖ / ‖x‖) • x = _
  rw [shellFn, max_eq_left (show 8 * ‖x‖ - 68 ≤ 2 / 3 * ‖x‖ by linarith),
    max_eq_right (by linarith), min_eq_right (by linarith), mul_div_cancel_right₀ _ (by linarith)]

/-- Radial contraction supported in the ball of radius 5. -/
def core : E ≃ₜ E := radialHomeomorph coreIso coreIso_zero

theorem core_fixed (hx : 5 ≤ ‖x‖) : core x = x :=
  radialHomeomorph_eq_self coreIso coreIso_zero (coreFn_high hx)

theorem core_le (x : E) : ‖core x‖ ≤ ‖x‖ :=
  (norm_radialMap coreIso coreIso_zero x).le.trans (min_le_left _ _)

theorem core_norm (hx : ‖x‖ ≤ 9 / 2) : ‖core x‖ = ‖x‖ / 10 := by
  apply (norm_radialMap coreIso coreIso_zero x).trans
  change coreFn ‖x‖ = _
  rw [coreFn, max_eq_left (by linarith), min_eq_right (by linarith [norm_nonneg x])]

end TopologyByExample.FixedPointIndex.CollarFill
