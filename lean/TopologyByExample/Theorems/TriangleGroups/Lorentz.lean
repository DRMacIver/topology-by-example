/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Coordinates
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Signature and definiteness of the triangle form

Completing a square identifies a positive direction with negative
definite orthogonal complement. The same property then holds at every
positive vector.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- Positive definite form in the coordinates transverse to a vertex. -/
@[expose] def transverse (i : Fin 3) (x : Coord) :=
  x (i + 1) ^ 2 + 2 * t.co i * x (i + 1) * x (i + 2) + x (i + 2) ^ 2

theorem transverse_eq (i) (x : Coord) : t.transverse i x =
    (x (i + 1) + t.co i * x (i + 2)) ^ 2 + t.weight i * x (i + 2) ^ 2 := by
  rw [transverse, weight]
  ring

theorem transverse_nonneg (i) (x : Coord) : 0 ≤ t.transverse i x := by
  rw [transverse_eq]
  exact add_nonneg (sq_nonneg _) (mul_nonneg (t.weight_pos _).le (sq_nonneg _))

theorem transverse_zero (i) (x : Coord) (h : t.transverse i x = 0) :
    x (i + 1) = 0 ∧ x (i + 2) = 0 := by
  rw [transverse_eq] at h
  have he := (add_eq_zero_iff_of_nonneg (sq_nonneg _)
    (mul_nonneg (t.weight_pos i).le (sq_nonneg _))).mp h
  have hk := sq_eq_zero_iff.mp ((mul_eq_zero.mp he.2).resolve_left (t.weight_pos _).ne')
  exact ⟨by simpa [hk] using sq_eq_zero_iff.mp he.1, hk⟩

@[fun_prop] theorem continuous_transverse (i) : Continuous (t.transverse i) := by
  unfold transverse
  fun_prop

theorem mix_pair (i) : t.mix (i + 1) * t.mix (i + 2) =
    t.gap * t.co i + t.weight i * t.mix i := by
  rw [gap_at t i, weight]
  simp only [mix, cyc₁₁, cyc₁₂, cyc₂₁, cyc₂₂]
  ring

theorem square (i) (x : Coord) : t.height i x ^ 2 - t.weight i * t.form x x =
    t.gap * t.transverse i x := by
  rw [form_at t i, transverse]
  have p := t.mix_sq (i + 1)
  have q := t.mix_sq (i + 2)
  simp only [height, cyc₁₁, cyc₁₂, cyc₂₁, cyc₂₂] at p q ⊢
  linear_combination x (i + 2) ^ 2 * p + x (i + 1) ^ 2 * q +
    (2 * x (i + 1) * x (i + 2)) * t.mix_pair i

theorem height_sq_bound (i) (x : Coord) :
    t.weight i * t.form x x ≤ t.height i x ^ 2 :=
  sub_nonneg.mp (by rw [square]; exact mul_nonneg t.gap_pos.le (t.transverse_nonneg _ _))

theorem height_ne (i) {x : Coord} (h : 0 < t.form x x) : t.height i x ≠ 0 :=
  fun he ↦ by
    have := (mul_pos (t.weight_pos i) h).trans_le (t.height_sq_bound i x)
    simp [he] at this

theorem tangent_base (i) {x : Coord} (h : t.height i x = 0) (hx : 0 ≤ t.form x x) :
    x = 0 := by
  have he : t.transverse i x = 0 := by
    apply le_antisymm _ (t.transverse_nonneg _ _)
    apply nonpos_of_mul_nonpos_right _ t.gap_pos
    rw [← square, h, zero_pow (by decide : 2 ≠ 0), zero_sub]
    exact neg_nonpos.mpr (mul_nonneg (t.weight_pos _).le hx)
  obtain ⟨p, q⟩ := t.transverse_zero i x he
  simp only [height, p, q, mul_zero, add_zero] at h
  exact coord_ext i ((mul_eq_zero.mp h).resolve_left (t.weight_pos _).ne') p q

/-- The restriction to the orthogonal complement of a positive vector
is negative definite. -/
theorem tangent {x y : Coord} (hx : 0 < t.form x x) (h : t.form x y = 0)
    (hy : 0 ≤ t.form y y) : y = 0 := by
  have hz : t.height 0 y • x - t.height 0 x • y = 0 := by
    apply t.tangent_base 0
    · rw [height_sub, height_smul, height_smul, mul_comm, sub_self]
    simp only [form_sub, form_sub', form_smul, form_smul', form_symm t y x, h]
    nlinarith only [mul_nonneg (sq_nonneg (t.height 0 y)) hx.le,
      mul_nonneg (sq_nonneg (t.height 0 x)) hy]
  have he := congrArg (t.form x) hz
  simp only [form_sub', form_smul', h, mul_zero, sub_zero, form_zero'] at he
  have hk := (mul_eq_zero.mp he).resolve_right hx.ne'
  exact t.tangent_base 0 hk hy

/-- The ambient form is nondegenerate. -/
theorem form_separates {x : Coord} (h : ∀ y, t.form x y = 0) : x = 0 := by
  apply t.tangent_base 0 _ (h x).ge
  have he := h ![1, 0, 0]
  rw [form_symm, form] at he
  change 1 * t.height 0 x + 0 * t.height 1 x + 0 * t.height 2 x = 0 at he
  simpa using he

end Signature

end TopologyByExample.TriangleGroups
