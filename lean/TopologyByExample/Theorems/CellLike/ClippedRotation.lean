/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.HalfInterval
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Rotating the boundary of a square

Interpolate linearly from the identity to an inverse quarter-turn.
Its determinant stays positive and it sends the open square into
itself. The inverse map followed by coordinatewise clipping
therefore preserves the boundary for the entire homotopy.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace ClippedRotation

open HalfInterval

/-- Determinant of the interpolation matrix. -/
def det (r : ℝ) := (1 - r) ^ 2 + r ^ 2

theorem pos (r : ℝ) : 0 < det r := by
  unfold det
  nlinarith [sq_nonneg (2 * r - 1)]

/-- First coordinate before clipping. -/
def x (r s t : ℝ) := ((1 - r) * (s - r) + r * t) / det r

/-- Second coordinate before clipping. -/
def y (r s t : ℝ) := ((1 - r) * t - r * (s - r)) / det r

theorem recover_first (r s t : ℝ) :
    (1 - r) * x r s t + r * (1 - y r s t) = s := by
  unfold x y
  have hd := (pos r).ne'
  field_simp
  unfold det
  ring

theorem recover_second (r s t : ℝ) :
    r * x r s t + (1 - r) * y r s t = t := by
  unfold x y
  have hd := (pos r).ne'
  field_simp
  unfold det
  ring

theorem interior {a b : ℝ} (r : I) (ha : 0 < a ∧ a < 1) (hb : 0 < b ∧ b < 1) :
    0 < r * a + (1 - r : ℝ) * b ∧ r * a + (1 - r : ℝ) * b < 1 := by
  rcases eq_or_lt_of_le r.property.1 with hr | hr
  · simpa [← hr] using hb
  · have h := sub_nonneg.mpr r.property.2
    exact ⟨add_pos_of_pos_of_nonneg (mul_pos hr ha.1) (mul_nonneg h hb.1.le),
      by nlinarith [mul_pos hr (sub_pos.mpr ha.2), mul_nonneg h (sub_nonneg.mpr hb.2.le)]⟩

theorem between {x : ℝ} (h : clip x ≠ 0) (k : clip x ≠ 1) : 0 < x ∧ x < 1 :=
  ⟨lt_of_not_ge (mt clip_zero h), lt_of_not_ge (mt clip_one k)⟩

theorem boundary (r s t : I) (he : s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1) :
    clip (x r s t) = 0 ∨ clip (x r s t) = 1 ∨ clip (y r s t) = 0 ∨ clip (y r s t) = 1 := by
  by_contra! h
  have a := between h.1 h.2.1
  have b := between h.2.2.1 h.2.2.2
  have hs := interior r (a := 1 - y r s t) ⟨by linarith, by linarith⟩ a
  have ht := interior r a b
  rw [recover_second] at ht
  rw [add_comm, recover_first] at hs
  rcases he with rfl | rfl | rfl | rfl
  · exact (lt_irrefl _ hs.1)
  · exact (lt_irrefl _ hs.2)
  · exact (lt_irrefl _ ht.1)
  · exact (lt_irrefl _ ht.2)

theorem start (s t : I) : clip (x 0 s t) = s ∧ clip (y 0 s t) = t := by
  simp [x, y, det, clip_val]

theorem finish (s t : I) : clip (x 1 s t) = t ∧ clip (y 1 s t) = σ s := by
  rw [show x 1 s t = t by simp [x, det], show y 1 s t = (σ s : ℝ) by
    rw [unitInterval.coe_symm_eq]
    simp [y, det]]
  exact ⟨clip_val _, clip_val _⟩

@[fun_prop]
theorem continuous_det : Continuous det := by unfold det; fun_prop

@[fun_prop]
theorem continuous_x : Continuous (fun z : ℝ × ℝ × ℝ ↦ x z.1 z.2.1 z.2.2) := by
  unfold x
  exact Continuous.div (by fun_prop) (by fun_prop) (fun _ ↦ (pos _).ne')

@[fun_prop]
theorem continuous_y : Continuous (fun z : ℝ × ℝ × ℝ ↦ y z.1 z.2.1 z.2.2) := by
  unfold y
  exact Continuous.div (by fun_prop) (by fun_prop) (fun _ ↦ (pos _).ne')

end ClippedRotation

end TopologyByExample.CellLike
