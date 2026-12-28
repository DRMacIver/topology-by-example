/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Odd interval maps with an approximate factorization

For positive integral frequency `N`, the map `x ↦ x cos(2π N x)` fixes the
endpoints and the midpoint of the symmetric interval. Shifting its negative
half through half a period gives a uniform approximation through a map that
places the midpoint at the left end.

This gives the symmetric building block used below to construct the
two-endpoint example of Lewis cited in Example 1 of J. Krzempek, *An exactly
two-to-one map from an indecomposable chainable continuum*, Bull. Polish
Acad. Sci. Math. 52 (2004), 335–339.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open Real unitInterval

/-- The symmetric closed interval. -/
abbrev J := ↥(Icc (-1 : ℝ) 1)

/-- The central point. -/
def centre : J := ⟨0, by norm_num⟩

/-- The right endpoint. -/
def high : J := ⟨1, by norm_num⟩

/-- Reflection through the centre. -/
def flip (x : J) : J := ⟨-x.val, by constructor <;> linarith [x.property.1, x.property.2]⟩

@[simp] theorem flip_flip (x : J) : flip (flip x) = x := Subtype.ext (neg_neg _)

theorem flip_fixed {x : J} : flip x = x ↔ x = centre := by
  constructor
  · intro he
    have h : -x.val = x.val := congrArg Subtype.val he
    exact Subtype.ext (show x.val = 0 by linarith)
  · rintro rfl
    exact Subtype.ext neg_zero

/-- The odd bonding map of frequency `N`. -/
def wave (N : ℕ) : C(J, J) where
  toFun x := ⟨x.val * cos (x.val * (N * (2 * π))), by
    rw [mem_Icc, ← abs_le, abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)).trans
      (abs_le.mpr x.property)⟩
  continuous_toFun := by fun_prop

@[simp] theorem wave_centre (N : ℕ) : wave N centre = centre := by
  apply Subtype.ext
  simp [wave, centre]

@[simp] theorem wave_high (N : ℕ) : wave N high = high := by
  apply Subtype.ext
  simp [wave, high, cos_nat_mul_two_pi]

theorem wave_flip (N : ℕ) (x : J) : wave N (flip x) = flip (wave N x) := by
  apply Subtype.ext
  simp [wave, flip, neg_mul]

/-- Half the period of the wave. -/
def gap (N : ℕ) : ℝ := 1 / (2 * N)

theorem gap_nonneg (N : ℕ) : 0 ≤ gap N := by unfold gap; positivity

/-- The shifted fold of the symmetric interval onto the unit interval. -/
def chart (N : ℕ) : C(J, I) where
  toFun x := ⟨max 0 (max x.val (-x.val - gap N)), by
    exact ⟨le_max_left _ _, max_le zero_le_one
      (max_le x.property.2 (by linarith [x.property.1, gap_nonneg N]))⟩⟩
  continuous_toFun := by fun_prop

@[simp] theorem chart_centre (N : ℕ) : chart N centre = 0 := by
  apply Subtype.ext
  change max (0 : ℝ) (max 0 (-0 - gap N)) = 0
  rw [max_eq_left (show -0 - gap N ≤ 0 by linarith [gap_nonneg N]), max_self]

@[simp] theorem chart_high (N : ℕ) : chart N high = 1 := by
  apply Subtype.ext
  change max (0 : ℝ) (max 1 (-1 - gap N)) = 1
  rw [max_eq_left (show -1 - gap N ≤ 1 by linarith [gap_nonneg N]), max_eq_right zero_le_one]

private def positive (x : I) : J := ⟨x.val, ⟨by linarith [x.property.1], x.property.2⟩⟩

private theorem approximate {N : ℕ} (h : 0 < N) (x : J) :
    dist (wave N x) (wave N (positive (chart N x))) ≤ gap N := by
  have hg := gap_nonneg N
  let p := (N : ℝ) * (2 * π)
  let y := max 0 (max x.val (-x.val - gap N))
  change dist (x.val * cos (x.val * p)) (y * cos (y * p)) ≤ _
  rw [Real.dist_eq]
  by_cases hx : 0 ≤ x.val
  · have hy : y = x.val := by
      unfold y
      rw [max_eq_left (show -x.val - gap N ≤ x.val by linarith), max_eq_right hx]
    rwa [hy, sub_self, abs_zero]
  by_cases hy : -x.val ≤ gap N
  · have hz : y = 0 := max_eq_left (max_le (by linarith) (by linarith))
    rw [hz, zero_mul, sub_zero, abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)).trans
      (by rwa [abs_of_neg (not_le.mp hx)])
  have hz : y = -x.val - gap N := by
    unfold y
    rw [max_eq_right (show x.val ≤ -x.val - gap N by linarith), max_eq_right (by linarith)]
  have hp : gap N * p = π := by
    unfold gap p
    field_simp
  have hcos : cos (y * p) = -cos (x.val * p) := by
    rw [hz, sub_mul, neg_mul, hp, cos_sub_pi, cos_neg]
  rw [hcos, hz, show x.val * cos (x.val * p) - (-x.val - gap N) * -cos (x.val * p) =
    -gap N * cos (x.val * p) by ring, abs_mul, abs_neg, abs_of_nonneg hg]
  exact mul_le_of_le_one_right hg (abs_cos_le_one _)

/-- Equal chart values imply close images in the preceding interval. -/
theorem wave_close {N : ℕ} (h : 0 < N) {x y : J} (he : chart N x = chart N y) :
    dist (wave N x) (wave N y) ≤ 1 / (N : ℝ) := by
  have hx := approximate h x
  rw [he] at hx
  refine (dist_triangle_right _ _ _).trans ((add_le_add hx (approximate h y)).trans ?_)
  unfold gap
  field_simp
  norm_num

end TopologyByExample.Krzempek
