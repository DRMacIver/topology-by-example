/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Lorentz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The hyperboloid and its pairings

The positive unit sheet is cut out by a single height inequality.
A negative definite tangent plane gives the reverse Schwarz inequality
and its equality criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

/-- The coordinate vector at one wall. -/
@[expose] def axis (i : Fin 3) : Coord := fun j ↦ if j = i then 1 else 0

@[simp] theorem axis_self (i) : axis i i = 1 := ite_eq_left rfl

@[simp] theorem axis_next (i) : axis i (i + 1) = 0 :=
  ite_eq_right ((by decide : ∀ j : Fin 3, j + 1 ≠ j) i)

@[simp] theorem axis_last (i) : axis i (i + 2) = 0 :=
  ite_eq_right ((by decide : ∀ j : Fin 3, j + 2 ≠ j) i)

namespace Signature

variable (t : Signature)

@[simp] theorem form_axis (i) (x : Coord) : t.form (axis i) x = t.height i x := by
  rw [form_at t i]
  simp

@[simp] theorem height_axis (i) : t.height i (axis i) = t.weight i := by simp [height]

@[simp] theorem height_axis_next (i) : t.height (i + 1) (axis i) = t.mix (i + 2) := by
  simp [height, cyc₁₁, cyc₁₂]

@[simp] theorem height_axis_last (i) : t.height (i + 2) (axis i) = t.mix (i + 1) := by
  simp [height, cyc₂₁, cyc₂₂]

theorem axis_pos (i j) : 0 < t.height i (axis j) := by
  rcases cyc_cases j i with rfl | rfl | rfl
  · rw [height_axis]; exact t.weight_pos _
  · rw [height_axis_next]; exact t.mix_pos _
  · rw [height_axis_last]; exact t.mix_pos _

/-- Two positive vectors pointing towards the same side of a coordinate
hyperplane in the dual coordinates have positive pairing. -/
theorem form_pos (i) {x y : Coord} (hx : 0 < t.form x x) (hy : 0 < t.form y y)
    (h : 0 < t.height i x) (k : 0 < t.height i y) : 0 < t.form x y := by
  by_contra! hn
  let z := t.height i y • x - t.height i x • y
  have he : t.height i z = 0 := by simp [z, mul_comm]
  apply t.height_ne i (x := z) _ he
  simp only [z, form_sub, form_sub', form_smul, form_smul', form_symm t y x]
  nlinarith only [mul_pos (sq_pos_of_pos k) hx, mul_pos (sq_pos_of_pos h) hy,
    mul_nonpos_of_nonneg_of_nonpos (mul_pos h k).le hn]

theorem height_pos (i j) {x : Coord} (hx : 0 < t.form x x) (h : 0 < t.height j x) :
    0 < t.height i x := by
  rw [← form_axis]
  exact t.form_pos j (by simpa using t.weight_pos i) hx (t.axis_pos j i) h

/-- The upper sheet of the hyperboloid, our model of the plane. -/
@[expose] def sheet : Set Coord := {x | t.form x x = 1 ∧ 0 < t.height 0 x}

/-- The hyperbolic plane. -/
abbrev Plane := ↥t.sheet

variable {t} {x y : Coord}

theorem unit_of_mem (h : x ∈ t.sheet) : t.form x x = 1 := h.1

theorem pos_of_mem (h : x ∈ t.sheet) : 0 < t.form x x := by rw [h.1]; exact one_pos

theorem height_of_mem (h : x ∈ t.sheet) (i) : 0 < t.height i x :=
  t.height_pos i 0 (pos_of_mem h) h.2

theorem form_of_mem (h : x ∈ t.sheet) (k : y ∈ t.sheet) : 0 < t.form x y :=
  t.form_pos 0 (pos_of_mem h) (pos_of_mem k) h.2 k.2

private theorem eq_of_le (h : x ∈ t.sheet) (k : y ∈ t.sheet) (hle : t.form x y ≤ 1) :
    x = y := by
  have he : y - t.form x y • x = 0 := by
    apply t.tangent (pos_of_mem h)
    · simp [h.1]
    simp only [form_sub, form_sub', form_smul, form_smul', form_symm t y x, h.1, k.1]
    nlinarith [form_of_mem h k]
  have hy := sub_eq_zero.mp he
  have hs := k.1
  rw [hy, form_smul, form_smul', h.1, mul_one, mul_self_eq_one_iff] at hs
  have hxy : t.form x y = 1 := hs.resolve_right (by linarith [form_of_mem h k])
  rwa [hxy, one_smul, eq_comm] at hy

theorem one_le_form (h : x ∈ t.sheet) (k : y ∈ t.sheet) : 1 ≤ t.form x y := by
  by_contra! hn
  rw [eq_of_le h k hn.le, k.1] at hn
  exact lt_irrefl _ hn

theorem one_lt_form (h : x ∈ t.sheet) (k : y ∈ t.sheet) (hne : x ≠ y) : 1 < t.form x y :=
  lt_of_not_ge fun he ↦ hne (eq_of_le h k he)

theorem form_eq_one (h : x ∈ t.sheet) (k : y ∈ t.sheet) : t.form x y = 1 ↔ x = y :=
  ⟨fun he ↦ eq_of_le h k he.le, fun he ↦ by rw [he, k.1]⟩

end Signature

end TopologyByExample.TriangleGroups
