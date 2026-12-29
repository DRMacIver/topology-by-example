/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Vertices
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Displacement under a rotation

Polarizing the completed square reduces the pairing of a point and
its rotated image to the two-coordinate sine recurrence. This also
proves uniqueness of the centre of a nontrivial rotation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

private theorem polar (i) (x y : Coord) :
    t.height i x * t.height i y - t.weight i * t.form x y = t.gap *
      (y (i + 2) * x (i + 2) + y (i + 1) * x (i + 1) +
        t.co i * (y (i + 2) * x (i + 1) + y (i + 1) * x (i + 2))) := by
  have h := t.square i (x + y)
  have a := t.square i x
  have b := t.square i y
  simp only [transverse, height_add, form_add, form_add', form_symm t y x, Pi.add_apply]
    at h a b
  linear_combination (h - a - b) / 2

private theorem rotate_pair (i) (k : ℕ) (x : Coord) :
    t.weight i * (t.form x (t.act ((t.rot i).val ^ k) x) - t.form x x) =
      2 * sin (k * t.angle i) ^ 2 * (t.height i x ^ 2 - t.weight i * t.form x x) := by
  let y := t.act ((t.rot i).val ^ k) x
  obtain ⟨hy, hs⟩ := t.act_rot i x k
  have hp := hs.pairing (t.sin_angle_pos i)
  rw [Nat.cast_mul, Nat.cast_ofNat, mul_assoc, cos_two_mul_eq_one_sub] at hp
  have hp' : y (i + 2) * x (i + 2) + y (i + 1) * x (i + 1) +
      t.co i * (y (i + 2) * x (i + 1) + y (i + 1) * x (i + 2)) =
      (1 - 2 * sin (k * t.angle i) ^ 2) * t.transverse i x := by
    rw [transverse]
    exact hp.trans (by unfold co; ring)
  have he := t.polar i x y
  rw [hp', show t.height i y = _ from hy] at he
  change t.weight i * (t.form x y - t.form x x) = _
  linear_combination -he + (1 - 2 * sin (k * t.angle i) ^ 2) * t.square i x

theorem height_square (i) (x : Coord) :
    t.weight i * t.form (t.vertex i) x ^ 2 = t.height i x ^ 2 := by
  rw [vertex_form, ← sin_angle_sq, mul_pow, inv_pow, ← mul_assoc,
    mul_inv_cancel₀ (sq_pos_of_pos (t.sin_angle_pos _)).ne', one_mul]

theorem displacement (i) (k : ℕ) {x : Coord} (h : x ∈ t.sheet) :
    t.form x (t.act ((t.rot i).val ^ k) x) =
      1 + 2 * sin (k * t.angle i) ^ 2 * (t.form (t.vertex i) x ^ 2 - 1) := by
  apply mul_left_cancel₀ (t.weight_pos i).ne'
  have hp := t.rotate_pair i k x
  rw [h.1, ← height_square] at hp
  linear_combination hp

theorem sin_multiple {i} {k : ℕ} (hk : 0 < k) (hn : k < t.n i) : 0 < sin (k * t.angle i) := by
  apply sin_pos_of_pos_of_lt_pi (mul_pos (Nat.cast_pos.mpr hk) (t.angle_pos i))
  rw [← t.full_angle i]
  exact mul_lt_mul_of_pos_right (Nat.cast_lt.mpr hn) (t.angle_pos _)

theorem rot_unique {i k} (hk : 0 < k) (hn : k < t.n i)
    {x : Coord} (h : x ∈ t.sheet) (he : t.act ((t.rot i).val ^ k) x = x) :
    t.vertex i = x := by
  by_contra hx
  have hl := one_lt_form (t.vertex_mem i).1 h hx
  have hs := t.displacement i k h
  rw [he, h.1, eq_comm, add_eq_left] at hs
  exact (mul_pos (mul_pos two_pos (sq_pos_of_pos (t.sin_multiple hk hn)))
    (show 0 < t.form (t.vertex i) x ^ 2 - 1 by nlinarith)).ne' hs

end Signature

end TopologyByExample.TriangleGroups
