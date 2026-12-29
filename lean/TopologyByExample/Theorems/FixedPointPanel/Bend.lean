/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Cyclic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Bending the tails of a straight line

Two shears take the two tails of a coordinate axis into a pair
of bands of parallel lines, keeping a central box pointwise fixed.
The inverse has a global Lipschitz bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick

/-- The first coordinate axis. -/
def axis (s : ℝ) : E := ![s, 0, 0]

/-- A vector in the three-dimensional cube of radius `r`. -/
theorem norm_vec_le {x y z r : ℝ} (hx : |x| ≤ r) (hy : |y| ≤ r) (hz : |z| ≤ r) :
    ‖(![x, y, z] : E)‖ ≤ r := by
  rw [pi_norm_le_iff_of_nonneg ((abs_nonneg x).trans hx)]
  intro i
  fin_cases i
  · exact hx
  · exact hy
  · exact hz

@[simp] theorem norm_axis (s : ℝ) : ‖axis s‖ = |s| :=
  le_antisymm
    (norm_vec_le le_rfl (abs_zero.le.trans <| abs_nonneg _) (abs_zero.le.trans <| abs_nonneg _))
    (norm_le_pi_norm (axis s) 0)

@[simp] theorem smul_axis (t s : ℝ) : t • axis s = axis (t * s) := by
  apply ext3
  · rfl
  · exact mul_zero t
  · exact mul_zero t

theorem continuous_axis : Continuous axis :=
  TorusTrick.split.symm.continuous.comp
    (continuous_id.prodMk (continuous_const.prodMk continuous_const))

/-- Signed excess beyond the interval from `-a` to `a`. -/
def excess (a s : ℝ) : ℝ := s - max (-a) (min a s)

private theorem excess_zero {a s : ℝ} (hs : |s| ≤ a) : excess a s = 0 := by
  rw [excess, min_eq_right (abs_le.mp hs).2, max_eq_right (abs_le.mp hs).1, sub_self]

private theorem excess_dist (a s t : ℝ) :
    dist (excess a s) (excess a t) ≤ 2 * dist s t := by
  unfold excess
  rw [two_mul, sub_eq_add_neg, sub_eq_add_neg]
  refine (dist_add_add_le _ _ _ _).trans (add_le_add le_rfl ?_)
  rw [dist_neg_neg, Real.dist_eq, Real.dist_eq]
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le ?_ ?_)
  · simp
  exact (abs_min_sub_min_le_max _ _ _ _).trans (max_le (by simp) le_rfl)

/-- Bend both tails while preserving the lateral coordinate. -/
def bend (a b : ℝ) : E ≃ₜ E where
  toFun p := ![p 0 - excess b (p 1 + excess a (p 0)), p 1 + excess a (p 0), p 2]
  invFun q := ![q 0 + excess b (q 1), q 1 - excess a (q 0 + excess b (q 1)), q 2]
  left_inv p := by
    apply ext3
    · exact sub_add_cancel _ _
    · change p 1 + excess a (p 0) - excess a (p 0 - _ + excess b (p 1 + excess a (p 0))) = p 1
      rw [sub_add_cancel, add_sub_cancel_right]
    · rfl
  right_inv q := by
    apply ext3
    · change q 0 + excess b (q 1) - excess b (q 1 - _ + excess a (q 0 + excess b (q 1))) = q 0
      rw [sub_add_cancel, add_sub_cancel_right]
    · exact sub_add_cancel _ _
    · rfl
  continuous_toFun := by
    exact TorusTrick.split.symm.continuous.comp (f := fun p : E ↦
      (p 0 - excess b (p 1 + excess a (p 0)), p 1 + excess a (p 0), p 2))
      (by unfold excess; fun_prop)
  continuous_invFun := by
    exact TorusTrick.split.symm.continuous.comp (f := fun q : E ↦
      (q 0 + excess b (q 1), q 1 - excess a (q 0 + excess b (q 1)), q 2))
      (by unfold excess; fun_prop)

theorem bend_core {a b : ℝ} {p : E} (hx : |p 0| ≤ a) (hy : |p 1| ≤ b) :
    bend a b p = p := by
  apply ext3
  · change p 0 - excess b (p 1 + excess a (p 0)) = p 0
    rw [excess_zero hx, add_zero, excess_zero hy, sub_zero]
  · change p 1 + excess a (p 0) = p 1
    rw [excess_zero hx, add_zero]
  · rfl

private theorem tail_right {a b s : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a ≤ s) :
    a ≤ s - excess b (excess a s) ∧ s - excess b (excess a s) ≤ a + b := by
  unfold excess
  rw [min_eq_left hs, max_eq_right (neg_le_self ha),
    max_eq_right (le_min (neg_le_self hb) (by linarith))]
  constructor
  · linarith [le_min hb (sub_nonneg.mpr hs)]
  · linarith [min_le_left b (s - a)]

private theorem tail_left {a b s : ℝ} (hb : 0 ≤ b) (hs : s ≤ -a) :
    -(a + b) ≤ s - excess b (excess a s) ∧ s - excess b (excess a s) ≤ -a := by
  unfold excess
  rw [max_eq_left ((min_le_right _ _).trans hs),
    min_eq_right (by linarith : s - -a ≤ b)]
  constructor
  · linarith [le_max_left (-b) (s - -a)]
  · linarith [max_le (neg_nonpos.mpr hb) (sub_nonpos.mpr hs)]


theorem bend_tail {a b s : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a ≤ |s|) :
    a ≤ |bend a b (axis s) 0| ∧ |bend a b (axis s) 0| ≤ a + b := by
  change a ≤ |s - excess b (0 + excess a s)| ∧ |s - excess b (0 + excess a s)| ≤ _
  rw [zero_add]
  rcases le_abs.mp hs with h | h
  · have hh := tail_right ha hb h
    rw [abs_of_nonneg (ha.trans hh.1)]
    exact hh
  have hh := tail_left hb (by linarith : s ≤ -a)
  rw [abs_of_nonpos (hh.2.trans (neg_nonpos.mpr ha))]
  constructor <;> linarith

theorem bend_inv_dist (a b : ℝ) (p q : E) :
    dist ((bend a b).symm p) ((bend a b).symm q) ≤ 7 * dist p q := by
  have hd := dist_nonneg (x := p) (y := q)
  have hx := dist_le_pi_dist p q 0
  have hy := dist_le_pi_dist p q 1
  have hz := dist_le_pi_dist p q 2
  have hx' : dist (p 0 + excess b (p 1)) (q 0 + excess b (q 1)) ≤ 3 * dist p q := by
    refine (dist_add_add_le _ _ _ _).trans ?_
    linarith [excess_dist b (p 1) (q 1)]
  apply (dist_pi_le_iff (by positivity : 0 ≤ 7 * dist p q)).mpr
  intro i
  fin_cases i
  · exact hx'.trans (by linarith)
  · let x := p 0 + excess b (p 1)
    let y := q 0 + excess b (q 1)
    change dist (p 1 - excess a x) (q 1 - excess a y) ≤ _
    rw [sub_eq_add_neg, sub_eq_add_neg]
    refine (dist_add_add_le _ _ _ _).trans ?_
    rw [dist_neg_neg]
    linarith [excess_dist a x y, show dist x y ≤ 3 * dist p q from hx']
  · exact hz.trans (by linarith)

end TopologyByExample.FixedPointIndex.Panel
