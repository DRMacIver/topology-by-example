/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Representation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The oriented volume of the reflection representation

The even subgroup preserves the scalar triple product. Contraction in the
first variable identifies a vector by its alternating form. For a nonzero
vector the kernel of that form is the line it spans.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Real Set

namespace TopologyByExample.TriangleGroups

/-- The scalar triple product in chamber coordinates. -/
@[expose] def volume (v x y : Coord) : ℝ :=
  v 0 * (x 1 * y 2 - x 2 * y 1) + v 1 * (x 2 * y 0 - x 0 * y 2) +
    v 2 * (x 0 * y 1 - x 1 * y 0)

theorem volume_flip (v x y) : volume v y x = -volume v x y := by unfold volume; ring

theorem volume_eq (v x : Coord) : volume v x x = 0 := by unfold volume; ring

theorem volume_same (v x : Coord) : volume v v x = 0 := by unfold volume; ring

theorem volume_components (v : Coord) (i : Fin 3) :
    volume v (axis (i + 1)) (axis (i + 2)) = v i := by
  fin_cases i <;> norm_num [volume, axis, Fin.reduceFinMk]

theorem volume_separates {v w : Coord} (h : ∀ x y, volume v x y = volume w x y) : v = w := by
  funext i
  rw [← volume_components v i, h, volume_components]

theorem volume_minor (v x : Coord) (i : Fin 3) :
    volume v x (axis i) = v (i + 1) * x (i + 2) - v (i + 2) * x (i + 1) := by
  fin_cases i <;> norm_num [volume, axis, Fin.reduceFinMk] <;> ring

theorem volume_radical {v x : Coord} (hv : v ≠ 0) (h : ∀ y, volume v x y = 0) :
    ∃ c : ℝ, x = c • v := by
  obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := not_forall.mp (fun he ↦ hv (funext he))
  have ha := h (axis (i + 2))
  have hb := h (axis (i + 1))
  rw [volume_minor, cyc₂₁, cyc₂₂, sub_eq_zero] at ha
  rw [volume_minor, cyc₁₁, cyc₁₂, sub_eq_zero] at hb
  refine ⟨x i / v i, ?_⟩
  ext j
  rw [Pi.smul_apply, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff hi]
  rcases cyc_cases i j with rfl | rfl | rfl
  · rfl
  · rw [mul_comm, ha, mul_comm]
  · rw [mul_comm, ← hb, mul_comm]

namespace Signature

variable (t : Signature)

theorem volume_ref (i) (v x y) : volume (t.ref i v) (t.ref i x) (t.ref i y) =
    -volume v x y := by
  have he (z : Coord) (i) (j) : t.ref i z j = z j - 2 * z i * t.normal i j := by
    rw [ref_eq]; rfl
  rcases (show ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 by decide) i with rfl | rfl | rfl <;>
    simp only [volume, he, normal_self] <;> ring

theorem volume_word (w : t.W) (v x y) :
    volume (t.act w v) (t.act w x) (t.act w y) = (t.parity w : ℤ) * volume v x y := by
  induction w using t.matrix.toCoxeterSystem.simple_induction_left with
  | one => simp
  | mul_simple_left w i ih =>
    change volume (t.act (t.s i * w) v) (t.act (t.s i * w) x) (t.act (t.s i * w) y) =
      (t.parity (t.s i * w) : ℤ) * volume v x y
    rw [act_mul, act_mul, act_mul, act_s, volume_ref, ih, map_mul, parity_s]
    simp

theorem volume_even (w : t.D) (v x y) :
    volume (t.act w.val v) (t.act w.val x) (t.act w.val y) = volume v x y := by
  simp [volume_word, MonoidHom.mem_ker.mp w.property]

end Signature

end TopologyByExample.TriangleGroups
