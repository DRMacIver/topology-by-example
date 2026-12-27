/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.MaxNorm

/-!
# Coordinate transpositions with a displacement bound

For spaces with separating coordinates and unit vectors, swapping
coordinates is a rank-one perturbation of the identity. It is always
a linear isometry if the coordinates detect the closed unit ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.Axes

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (A : Axes E ι)

/-- Transpose two coordinates without affecting the others. -/
def transpose (i j : ι) : E →ₗ[ℝ] E :=
  LinearMap.id + (A.coord j - A.coord i).smulRight (A.unit i - A.unit j)

theorem transpose_apply (i j : ι) (x : E) :
    A.transpose i j x = x + (A.coord j x - A.coord i x) • (A.unit i - A.unit j) := rfl

theorem coord_transpose [DecidableEq ι] (i j k : ι) (x : E) :
    A.coord k (A.transpose i j x) = A.coord (Equiv.swap i j k) x := by
  rw [transpose_apply, map_add, map_smul, map_sub, smul_eq_mul]
  rcases eq_or_ne i j with rfl | hij
  · simp
  rcases eq_or_ne k i with rfl | hki
  · rw [Equiv.swap_apply_left, A.self, A.other hij]
    ring
  rcases eq_or_ne k j with rfl | hkj
  · rw [Equiv.swap_apply_right, A.self, A.other hij.symm]
    ring
  rw [Equiv.swap_apply_of_ne_of_ne hki hkj, A.other hki, A.other hkj]
  ring

theorem transpose_involutive (i j : ι) : Function.Involutive (A.transpose i j) := by
  classical
  intro x
  exact A.separates fun k ↦ by rw [A.coord_transpose, A.coord_transpose, Equiv.swap_apply_self]

theorem transpose_unit (i j : ι) : A.transpose i j (A.unit j) = A.unit i := by
  rcases eq_or_ne i j with rfl | hij
  · simp [transpose_apply]
  rw [transpose_apply, A.self, A.other hij, sub_zero, one_smul, add_sub_cancel]

theorem dist_transpose_le (i j : ι) (x : E) :
    dist (A.transpose i j x) x ≤ dist (A.coord j x) (A.coord i x) * 2 := by
  rw [dist_eq_norm, transpose_apply, add_sub_cancel_left, norm_smul, dist_eq_norm]
  exact mul_le_mul_of_nonneg_left ((norm_sub_le _ _).trans (by
    rw [A.norm_unit, A.norm_unit]; norm_num)) (norm_nonneg _)

/-- Every coordinate transposition preserves the norm. -/
def IsSwapInvariant : Prop :=
  ∀ (i j : ι) (x : E), ‖A.transpose i j x‖ = ‖x‖

variable {A}

/-- Realize a coordinate transposition in the full linear isometry group. -/
def IsSwapInvariant.swap (h : A.IsSwapInvariant) (i j : ι) : E ≃ₗᵢ[ℝ] E where
  toFun := A.transpose i j
  invFun := A.transpose i j
  left_inv := A.transpose_involutive i j
  right_inv := A.transpose_involutive i j
  map_add' := map_add _
  map_smul' := map_smul _
  norm_map' := h i j

@[simp]
theorem IsSwapInvariant.swap_unit (h : A.IsSwapInvariant) (i j : ι) :
    h.swap i j (A.unit j) = A.unit i :=
  A.transpose_unit _ _

/-- In the supremum norm the transposition condition is automatic. -/
theorem MaxNorm.isSwapInvariant (h : A.MaxNorm) : A.IsSwapInvariant := by
  classical
  intro i j
  have aux (x : E) : ‖A.transpose i j x‖ ≤ ‖x‖ := by
    by_cases hx : x = 0
    · simp [hx]
    have hp := norm_pos_iff.mpr hx
    have hb : ‖A.transpose i j (‖x‖⁻¹ • x)‖ ≤ 1 := by
      apply h
      intro k
      rw [A.coord_transpose]
      exact (A.bound _ _).trans (by
        rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp), inv_mul_cancel₀ hp.ne'])
    rw [map_smul, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp),
      inv_mul_le_iff₀ hp, mul_one] at hb
    exact hb
  intro x
  refine le_antisymm (aux x) ?_
  simpa only [A.transpose_involutive i j x] using aux (A.transpose i j x)

end TopologyByExample.Banach.Axes
