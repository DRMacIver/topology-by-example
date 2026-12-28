/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoSimplex
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Retracting a tetrahedron onto a cone

Subtract the least non-apex weight from all three non-apex
coordinates and transfer the mass to the apex. This fixes
the faces through the apex, and takes the opposite face to
their union relative to its edges.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

/-- The least weight off vertex zero. -/
def depth (x : Geo 4) := min (x.weight 1) (min (x.weight 2) (x.weight 3))

@[fun_prop]
theorem continuous_depth : Continuous depth := by
  unfold depth
  fun_prop

theorem depth_nonneg (x : Geo 4) : 0 ≤ depth x :=
  le_min (x.weight_nonneg _) (le_min (x.weight_nonneg _) (x.weight_nonneg _))

theorem depth_le (x : Geo 4) {i : Fin 4} (hi : i ≠ 0) : depth x ≤ x.weight i := by
  fin_cases i
  · exact False.elim (hi rfl)
  · exact min_le_left _ _
  · exact (min_le_right _ _).trans (min_le_left _ _)
  · exact (min_le_right _ _).trans (min_le_right _ _)

/-- Retraction onto the three faces through vertex zero. -/
def retract (x : Geo 4) : Geo 4 :=
  ofArray ![x.weight 0 + 3 * depth x, x.weight 1 - depth x, x.weight 2 - depth x,
    x.weight 3 - depth x] (by
      intro i
      fin_cases i
      · exact add_nonneg (x.weight_nonneg _) (mul_nonneg (by norm_num) (depth_nonneg _))
      · exact sub_nonneg.mpr (depth_le _ (by decide))
      · exact sub_nonneg.mpr (depth_le _ (by decide))
      · exact sub_nonneg.mpr (depth_le _ (by decide))) (by
      have h := x.sum_weight
      rw [Fin.sum_univ_four] at h
      simp [Fin.sum_univ_four]
      linarith)

theorem retract_weight (x : Geo 4) : (retract x).weight =
    ![x.weight 0 + 3 * depth x, x.weight 1 - depth x, x.weight 2 - depth x,
      x.weight 3 - depth x] := rfl

@[fun_prop]
theorem continuous_retract : Continuous retract := by
  apply Geo.continuous
  intro i
  simp only [retract_weight]
  fin_cases i
  · exact (continuous_weight 0).add (continuous_const.mul continuous_depth)
  · exact (continuous_weight 1).sub continuous_depth
  · exact (continuous_weight 2).sub continuous_depth
  · exact (continuous_weight 3).sub continuous_depth

theorem retract_boundary (x : Geo 4) : Boundary (retract x) := by
  have h : depth x = x.weight 1 ∨ depth x = x.weight 2 ∨ depth x = x.weight 3 := by
    unfold depth
    simp only [min_def]
    split_ifs <;> tauto
  rcases h with h | h | h
  · exact ⟨1, sub_eq_zero.mpr h.symm⟩
  · exact ⟨2, sub_eq_zero.mpr h.symm⟩
  · exact ⟨3, sub_eq_zero.mpr h.symm⟩

theorem retract_fixed {x : Geo 4} {i : Fin 4} (hi : i ≠ 0) (h : x.weight i = 0) :
    retract x = x := by
  have e : depth x = 0 := le_antisymm ((depth_le x hi).trans_eq h) (depth_nonneg x)
  apply ext
  intro j
  rw [retract_weight, e]
  fin_cases j <;> simp

theorem retract_face {i : Fin 4} (hi : i ≠ 0) (x : Geo 3) :
    retract (face i x) = face i x :=
  retract_fixed hi (face_zero _ _)

theorem retract_rim {x : Geo 3} (h : Boundary x) :
    retract (face 0 x) = face 0 x := by
  obtain ⟨i, hi⟩ := h
  exact retract_fixed (Fin.succAbove_ne _ i) ((face_old _ _ i).trans hi)

end Geo

end TopologyByExample.CellLike
