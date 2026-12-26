/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Coordinate changes fixing the endpoints of the unit interval

For a parameter between zero and one half, move zero to the parameter,
fix both endpoints of the interval from minus one to one, and interpolate
affinely on the two intervening half-lines. The bounds hold uniformly
over the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.Puncture

/-- The coordinate change sending zero to the parameter and fixing ±1. -/
def shift (a t : ℝ) : ℝ := t + a * (1 - |t|)

/-- The two affine pieces of the inverse meet at the parameter. -/
def unshift (a s : ℝ) : ℝ := if a ≤ s then (s - a) / (1 - a) else (s - a) / (1 + a)

/-- The zero parameter acts trivially. -/
@[simp] theorem shift_zero (t : ℝ) : shift 0 t = t := by simp [shift]

/-- The inverse with zero parameter acts trivially. -/
@[simp] theorem unshift_zero (s : ℝ) : unshift 0 s = s := by simp [unshift]

variable {a : ℝ} (ha : a ∈ Icc (0 : ℝ) (1 / 2))

include ha

/-- Recover the original input after shifting. -/
@[simp] theorem unshift_shift (t : ℝ) : unshift a (shift a t) = t := by
  have hn : 0 < 1 - a := by linarith [ha.2]
  have hp : 0 < 1 + a := by linarith [ha.1]
  rw [unshift]
  rcases le_or_gt 0 t with ht | ht
  · have h : shift a t = a + t * (1 - a) := by rw [shift, abs_of_nonneg ht]; ring
    rw [h, ite_eq_left (le_add_of_nonneg_right (mul_nonneg ht hn.le)), add_sub_cancel_left,
      mul_div_cancel_right₀ _ hn.ne']
  have h : shift a t = a + t * (1 + a) := by rw [shift, abs_of_neg ht]; ring
  rw [h, ite_eq_right (not_le.mpr (add_lt_of_neg_right _ (mul_neg_of_neg_of_pos ht hp))),
    add_sub_cancel_left, mul_div_cancel_right₀ _ hp.ne']

/-- Shifting after applying the inverse restores the input. -/
@[simp] theorem shift_unshift (s : ℝ) : shift a (unshift a s) = s := by
  have hn : 0 < 1 - a := by linarith [ha.2]
  have hp : 0 < 1 + a := by linarith [ha.1]
  rw [shift, unshift]
  split
  · rename_i h
    rw [abs_of_nonneg (div_nonneg (sub_nonneg.mpr h) hn.le)]
    field_simp
    ring
  rename_i h
  rw [abs_of_neg (div_neg_of_neg_of_pos (sub_neg.mpr (not_le.mp h)) hp)]
  field_simp
  ring

/-- A bound that keeps inputs uniformly away from the endpoints after shifting. -/
theorem abs_shift_le {t : ℝ} (ht : |t| ≤ 1) : |shift a t| ≤ (1 + |t|) / 2 := by
  refine (abs_add_le _ _).trans ?_
  rw [abs_of_nonneg (mul_nonneg ha.1 (sub_nonneg.mpr ht))]
  linarith [mul_le_mul_of_nonneg_right ha.2 (sub_nonneg.mpr ht)]

/-- Membership of the closed interval is preserved in both directions. -/
theorem abs_shift_le_one_iff (t : ℝ) : |shift a t| ≤ 1 ↔ |t| ≤ 1 := by
  refine ⟨fun hs ↦ ?_, fun ht ↦ (abs_shift_le ha ht).trans (by linarith)⟩
  by_contra! ht
  have h := abs_sub_le (shift a t) 0 (a * (1 - |t|))
  rw [sub_zero, zero_sub, abs_neg, show shift a t - a * (1 - |t|) = t from add_sub_cancel_right _ _,
    abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos ha.1 (sub_nonpos.mpr ht.le))] at h
  linarith [mul_le_mul_of_nonpos_right ha.2 (sub_nonpos.mpr ht.le)]

/-- The inverse also keeps inputs uniformly away from the endpoints. -/
theorem le_abs_shift {t : ℝ} (ht : |t| ≤ 1) : (3 * |t| - 1) / 2 ≤ |shift a t| := by
  have h := abs_sub_le (shift a t) 0 (a * (1 - |t|))
  rw [sub_zero, zero_sub, abs_neg, show shift a t - a * (1 - |t|) = t from add_sub_cancel_right _ _,
    abs_of_nonneg (mul_nonneg ha.1 (sub_nonneg.mpr ht))] at h
  linarith [mul_le_mul_of_nonneg_right ha.2 (sub_nonneg.mpr ht)]

omit ha

variable {X : Type*} [TopologicalSpace X] {f g : X → ℝ}

/-- Joint continuity of the change of coordinate. -/
theorem continuous_shift (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x ↦ shift (f x) (g x)) :=
  hg.add (hf.mul (continuous_const.sub hg.abs))

/-- Joint continuity of the inverse with parameter in the given range. -/
theorem continuous_unshift (hf : Continuous f) (hg : Continuous g)
    (hb : ∀ x, f x ∈ Icc (0 : ℝ) (1 / 2)) :
    Continuous (fun x ↦ unshift (f x) (g x)) := by
  have hn (x : X) : 1 - f x ≠ 0 := by linarith [(hb x).2]
  have hp (x : X) : 1 + f x ≠ 0 := by linarith [(hb x).1]
  exact ((hg.sub hf).div (continuous_const.sub hf) hn).if_le
    ((hg.sub hf).div (continuous_const.add hf) hp) hf hg (by intro x h; simp [h])

end TopologyByExample.Banach.Puncture
