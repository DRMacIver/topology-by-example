/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Skew
import Mathlib.Tactic.Group

/-!
# The pole and the centralizer

Conjugation carries the pole by the linear action. Fixing the pole
of a word is equivalent to centralizing its skew part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature}

theorem conjugate_pole (u w : t.D) :
    pole (u * w * u⁻¹) = t.act u.val (pole w) := by
  apply volume_separates
  intro x y
  obtain ⟨x, rfl⟩ := (t.act u.val).surjective x
  obtain ⟨y, rfl⟩ := (t.act u.val).surjective y
  rw [volume_even, ← skew_pole, ← skew_pole, skew_form, skew_form]
  simp only [Subgroup.coe_mul, Subgroup.coe_inv, act_mul, act_cancel', invariant]

theorem fix_pole {u w : t.D} (h : Commute u w) : t.act u.val (pole w) = pole w := by
  rw [← conjugate_pole, h.eq, mul_inv_cancel_right]

theorem commute_skew {u w : t.D} (h : t.act u.val (pole w) = pole w) (x) :
    t.act u.val (skew w x) = skew w (t.act u.val x) := by
  apply sub_eq_zero.mp
  apply t.form_separates
  intro y
  obtain ⟨y, rfl⟩ := (t.act u.val).surjective y
  rw [form_sub, invariant, skew_pole, skew_pole, ← t.volume_even u (pole w) x y, h, sub_self]

theorem nonzero_height {v : Coord} (hv : v ≠ 0) : ∃ i, t.height i v ≠ 0 := by
  by_contra! he
  apply hv
  apply t.form_separates
  intro y
  rw [form_symm]
  simp [form, he]

theorem skew_kernel {w : t.D} (hw : w ^ 2 ≠ 1) {x} (hx : skew w x = 0) :
    ∃ c : ℝ, x = c • pole w := by
  apply volume_radical (pole_ne w hw)
  intro y
  rw [← skew_pole, hx, form_zero]

theorem axis_transverse {w : t.D} (hw : w ^ 2 ≠ 1) :
    ∃ z, 0 < t.form z z ∧ t.form z (pole w) ≠ 0 ∧ skew w z ≠ 0 := by
  obtain ⟨i, hi⟩ := nonzero_height (t := t) (pole_ne w hw)
  have hp (j) : 0 < t.form (axis j) (axis j) := by
    rw [form_axis, height_axis]; exact t.weight_pos _
  by_cases h : skew w (axis i) = 0
  · obtain ⟨c, hc⟩ := skew_kernel hw h
    have hy := congrFun hc i
    rw [axis_self, Pi.smul_apply, smul_eq_mul] at hy
    have hz : pole w i ≠ 0 := right_ne_zero_of_mul_eq_one hy.symm
    refine ⟨axis (i + 1), hp _, ?_, ?_⟩
    · intro hn
      have he := t.axis_pos (i + 1) i
      rw [form_axis] at hn
      rw [hc, height_smul, hn, mul_zero] at he
      exact lt_irrefl _ he
    · intro he
      obtain ⟨b, hb⟩ := skew_kernel hw he
      have hk := congrFun hb i
      rw [show axis (i + 1) i = 0 by simpa only [cyc₁₂] using axis_last (i + 1), Pi.smul_apply,
        smul_eq_mul] at hk
      have := (mul_eq_zero.mp hk.symm).resolve_right hz
      have hi' := hp (i + 1)
      rw [hb, this, zero_smul, form_zero] at hi'
      exact lt_irrefl _ hi'
  · exact ⟨axis i, hp i, by rwa [form_axis], h⟩

end Signature

end TopologyByExample.TriangleGroups
