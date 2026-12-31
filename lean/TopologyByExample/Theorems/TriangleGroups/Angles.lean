/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Signature
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The angle parameters of a hyperbolic triangle

Two angles are strictly below a right angle divided by two. The
negative of the Gram determinant is therefore strictly positive.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- Interior angle of the chamber at the indicated vertex. -/
@[expose] def angle (i : Fin 3) := π / t.n i

/-- Cosine of the interior angle. -/
@[expose] def co (i : Fin 3) := cos (t.angle i)

/-- Diagonal coefficient of the adjugate. -/
@[expose] def weight (i : Fin 3) := 1 - t.co i ^ 2

/-- Off-diagonal coefficient between the two other vertices. -/
@[expose] def mix (i : Fin 3) := t.co i + t.co (i + 1) * t.co (i + 2)

/-- Opposite of the determinant of the Gram matrix of wall normals. -/
@[expose] def gap :=
  t.co 0 ^ 2 + t.co 1 ^ 2 + t.co 2 ^ 2 + 2 * t.co 0 * t.co 1 * t.co 2 - 1

theorem npos (i) : 0 < t.n i := lt_of_lt_of_le (by decide) (t.two i)

theorem angle_pos (i) : 0 < t.angle i :=
  div_pos pi_pos (Nat.cast_pos.mpr (t.npos _))

theorem angle_max (i) : t.angle i ≤ π / 2 :=
  div_le_div_of_nonneg_left pi_pos.le (by norm_num) (by exact_mod_cast t.two i)

@[simp] theorem full_angle (i) : t.n i * t.angle i = π :=
  mul_div_cancel₀ π (Nat.cast_ne_zero.mpr (t.npos i).ne')

theorem co_nonneg (i) : 0 ≤ t.co i :=
  cos_nonneg_of_mem_Icc ⟨(neg_nonpos.mpr pi_div_two_pos.le).trans (t.angle_pos i).le,
    t.angle_max i⟩

theorem co_lt (i) : t.co i < 1 := by
  rw [co, ← cos_zero]
  exact cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl (t.angle_max i) (t.angle_pos i)

theorem sin_angle_pos (i) : 0 < sin (t.angle i) :=
  sin_pos_of_pos_of_lt_pi (t.angle_pos i) ((t.angle_max i).trans_lt (half_lt_self pi_pos))

theorem sin_angle_sq (i) : sin (t.angle i) ^ 2 = t.weight i := sin_sq _

theorem weight_pos (i) : 0 < t.weight i :=
  t.sin_angle_sq i ▸ sq_pos_of_pos (t.sin_angle_pos i)

theorem mix_nonneg (i) : 0 ≤ t.mix i :=
  add_nonneg (t.co_nonneg _) (mul_nonneg (t.co_nonneg _) (t.co_nonneg _))

private theorem large (i) (h : i ≠ 0) : 1 / 2 < t.co i ^ 2 := by
  have he : t.angle i < π / 4 :=
    div_lt_div_of_pos_left pi_pos (by norm_num) (by
      exact_mod_cast lt_of_lt_of_le (show 4 < 7 from by decide) (t.seven i h))
  have h₁ : cos (π / 4) < t.co i :=
    cos_lt_cos_of_nonneg_of_le_pi (t.angle_pos i).le (by linarith [pi_pos]) he
  have h₂ : cos (π / 4) ^ 2 = 1 / 2 := by
    rw [cos_pi_div_four, div_pow, sq_sqrt (by norm_num)]
    norm_num
  rw [← h₂]
  exact pow_lt_pow_left₀ h₁ (by rw [cos_pi_div_four]; positivity) (by decide)

theorem gap_pos : 0 < t.gap := by
  have h := mul_nonneg (mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2)
    (t.co_nonneg 0)) (t.co_nonneg 1)) (t.co_nonneg 2)
  unfold gap
  linarith [t.large 1 (by decide), t.large 2 (by decide), sq_nonneg (t.co 0)]

theorem gap_at (i : Fin 3) : t.gap = t.co i ^ 2 + t.co (i + 1) ^ 2 +
    t.co (i + 2) ^ 2 + 2 * t.co i * t.co (i + 1) * t.co (i + 2) - 1 := by
  have he : ∀ i : Fin 3, (i = 0 ∧ i + 1 = 1 ∧ i + 2 = 2) ∨
      (i = 1 ∧ i + 1 = 2 ∧ i + 2 = 0) ∨ (i = 2 ∧ i + 1 = 0 ∧ i + 2 = 1) := by decide
  rcases he i with ⟨h, k, l⟩ | ⟨h, k, l⟩ | ⟨h, k, l⟩ <;> rw [gap, k, l, h] <;> ring

theorem mix_sq (i) : t.mix i ^ 2 = t.gap + t.weight (i + 1) * t.weight (i + 2) := by
  rw [mix, gap_at t i, weight, weight]
  ring

theorem mix_pos (i) : 0 < t.mix i := by
  have h : 0 < t.mix i ^ 2 := by
    rw [mix_sq]
    exact add_pos t.gap_pos (mul_pos (t.weight_pos _) (t.weight_pos _))
  exact (t.mix_nonneg i).lt_of_ne (fun he ↦ by simp [← he] at h)

end Signature

end TopologyByExample.TriangleGroups
