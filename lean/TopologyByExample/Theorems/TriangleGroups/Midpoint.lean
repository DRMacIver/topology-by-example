/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.HalfAngles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Angle bounds from midpoints of rotated pairs

Two points of a rotation orbit equidistant from a second centre give
a common perpendicular bisector. Project their sum onto the tangent
plane at the rotation centre and apply Schwarz there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

/-- Schwarz on the negative definite tangent plane. -/
theorem schwarz {p : Coord} (hp : p ∈ t.sheet) {u v : Coord}
    (hu : t.form p u = 0) (hv : t.form p v = 0) (hs : t.form u u < 0) :
    t.form u v ^ 2 ≤ t.form u u * t.form v v := by
  let z := t.form u u • v - t.form u v • u
  have hz : t.form p z = 0 := by simp [z, hu, hv]
  have he : t.form z z ≤ 0 := by
    by_contra! hn
    exact hn.ne (by rw [t.tangent (pos_of_mem hp) hz hn.le, form_zero])
  simp only [z, form_sub, form_smul, form_sub', form_smul', form_symm t v u] at he
  apply le_of_mul_le_mul_left _ (neg_pos.mpr hs)
  linarith

theorem midpoint_bound {p q r s : Coord} (hp : p ∈ t.sheet) (hq : q ∈ t.sheet)
    (hr : r ∈ t.sheet) (hs : s ∈ t.sheet) (hne : p ≠ q)
    (he : t.form p s = t.form p r) (hf : t.form q s = t.form q r) {θ : ℝ}
    (hg : t.form r s = 1 + 2 * sin θ ^ 2 * (t.form p r ^ 2 - 1)) :
    (t.form p q * t.form p r - t.form q r) ^ 2 ≤
      cos θ ^ 2 * (t.form p q ^ 2 - 1) * (t.form p r ^ 2 - 1) := by
  let u := q - t.form p q • p
  let v := r + s - (2 * t.form p r) • p
  have hu : t.form p u = 0 := by simp [u, hp.1]
  have hv : t.form p v = 0 := by simp [v, he, hp.1, two_mul]
  have huu : t.form u u = 1 - t.form p q ^ 2 := by
    simp only [u, form_sub, form_sub', form_smul, form_smul', form_symm t q p, hp.1, hq.1]
    ring
  have hvv : t.form v v = -4 * cos θ ^ 2 * (t.form p r ^ 2 - 1) := by
    simp only [v, form_sub, form_sub', form_smul, form_smul', form_add, form_add',
      form_symm t r p, form_symm t s p, form_symm t s r, hp.1, hr.1, hs.1, he, hg, sin_sq]
    ring
  have huv : t.form u v = -2 * (t.form p q * t.form p r - t.form q r) := by
    unfold u
    rw [form_sub, form_smul, hv, mul_zero, sub_zero]
    simp only [v, form_sub', form_add', form_smul', hf, form_symm t q p]
    ring
  have h := t.schwarz hp hu hv (by rw [huu]; nlinarith [one_lt_form hp hq hne])
  rw [huu, hvv, huv] at h
  linarith

end Signature

end TopologyByExample.TriangleGroups
