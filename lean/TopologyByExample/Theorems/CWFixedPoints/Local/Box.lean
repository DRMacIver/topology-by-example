/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval
public import TopologyByExample.Theorems.FixedPointChart

/-!
# Local coordinates for a nonconstant path

Use a diagonal affine transformation to put the two endpoints on
opposite sides of the unit cube. Only one coordinate separates the
endpoints. All transverse coordinates of the path lie strictly inside
the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}

local notation "V" => Fin m → ℝ

private def diagonal (c d : V) (hd : ∀ i, d i ≠ 0) : V ≃ₜ V where
  toFun x i := c i + d i * x i
  invFun y i := (y i - c i) / d i
  left_inv x := by
    ext i
    dsimp
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ (hd i)]
  right_inv y := by
    ext i
    dsimp
    rw [mul_div_cancel₀ _ (hd i), add_sub_cancel]
  continuous_toFun := by fun_prop
  continuous_invFun := continuous_pi fun i ↦
    ((continuous_apply i).sub continuous_const).div_const _

theorem box_for_path {a : V} {r : ℝ} (hr : 0 < r)
    (b : C(I, V)) (hb : range b ⊆ ball a r) (he : b 0 ≠ b 1) :
    ∃ (j : Fin m) (u : V ≃ₜ V), u.symm (b 0) j = -2 ∧ u.symm (b 1) j = 2 ∧
      (∀ t i, i ≠ j → ‖u.symm (b t) i‖ < 1) ∧
      u '' closedBall 0 2 ⊆ ball a (4 * r) := by
  obtain ⟨j, hj⟩ : ∃ j, b 0 j ≠ b 1 j :=
    not_forall.mp (fun h ↦ he (funext h))
  have hb' (t : I) (i : Fin m) : |b t i - a i| < r := by
    have h := mem_ball.mp (hb (mem_range_self t))
    rw [dist_eq_norm] at h
    simpa using ((pi_norm_lt_iff hr).mp h i)
  let c : V := fun i ↦ if i = j then (b 0 j + b 1 j) / 2 else a i
  let d : V := fun i ↦ if i = j then (b 1 j - b 0 j) / 4 else r
  have hd (i : Fin m) : d i ≠ 0 := by
    by_cases h : i = j
    · simp only [d, ite_eq_left h]
      exact div_ne_zero (sub_ne_zero.mpr hj.symm) (by norm_num)
    simp only [d, ite_eq_right h]
    exact hr.ne'
  let u := diagonal c d hd
  refine ⟨j, u, ?_, ?_, ?_, ?_⟩
  · change (b 0 j - c j) / d j = _
    rw [div_eq_iff (hd j)]
    simp only [c, d, ite_true]
    ring
  · change (b 1 j - c j) / d j = _
    rw [div_eq_iff (hd j)]
    simp only [c, d, ite_true]
    ring
  · intro t i hi
    change ‖(b t i - c i) / d i‖ < _
    simp only [c, d, ite_eq_right hi, Real.norm_eq_abs, abs_div, abs_of_pos hr]
    exact (div_lt_one hr).mpr (hb' t i)
  rintro _ ⟨x, hx, rfl⟩
  rw [mem_ball, dist_eq_norm, pi_norm_lt_iff (by positivity : 0 < 4 * r)]
  intro i
  have hx' : |x i| ≤ 2 := by
    simpa using (norm_le_pi_norm x i).trans (mem_closedBall_zero_iff.mp hx)
  have hc : |c i - a i| < r := by
    by_cases h : i = j
    · subst i
      simp only [c, ite_true]
      rw [abs_lt]
      constructor <;> linarith [(abs_lt.mp (hb' 0 j)).1, (abs_lt.mp (hb' 0 j)).2,
        (abs_lt.mp (hb' 1 j)).1, (abs_lt.mp (hb' 1 j)).2]
    simpa only [c, ite_eq_right h, sub_self, abs_zero] using hr
  have hd' : |d i| ≤ r := by
    by_cases h : i = j
    · simp only [d, ite_eq_left h]
      rw [abs_le]
      constructor <;> linarith [(abs_lt.mp (hb' 0 j)).1, (abs_lt.mp (hb' 0 j)).2,
        (abs_lt.mp (hb' 1 j)).1, (abs_lt.mp (hb' 1 j)).2]
    simp only [d, ite_eq_right h, abs_of_pos hr, le_refl]
  change ‖c i + d i * x i - a i‖ < _
  rw [Real.norm_eq_abs, add_sub_right_comm]
  refine (abs_add_le _ _).trans_lt ?_
  rw [abs_mul]
  linarith [mul_le_mul hd' hx' (abs_nonneg _) hr.le]

end TopologyByExample.FixedPointIndex
