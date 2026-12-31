/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Displacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Half-angles of powers of a rotation

The sine of the half-angle is least for a generator or its inverse.
This distinguishes the two primitive geometric rotations even for
a vertex of composite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

private theorem rising {i} {k : ℕ} (h : 0 < k) (hu : k * t.angle i ≤ π / 2) :
    sin (t.angle i) ≤ sin (k * t.angle i) ∧
      (sin (t.angle i) = sin (k * t.angle i) → k = 1) := by
  have hl : -(π / 2) ≤ t.angle i :=
    (neg_nonpos.mpr pi_div_two_pos.le).trans (t.angle_pos _).le
  have h₁ : 1 ≤ (k : ℝ) := by exact_mod_cast h
  have he := le_mul_of_one_le_left (t.angle_pos i).le h₁
  refine ⟨sin_le_sin_of_le_of_le_pi_div_two hl hu he, fun hs ↦ ?_⟩
  have hm : (k : ℝ) ≤ 1 := le_of_not_gt (fun hn ↦
    (sin_lt_sin_of_lt_of_le_pi_div_two hl hu
      (lt_mul_of_one_lt_left (t.angle_pos i) hn)).ne hs)
  exact_mod_cast le_antisymm hm h₁

theorem least_sine {i} {k : ℕ} (hk : 0 < k) (hn : k < t.n i) :
    sin (t.angle i) ≤ sin (k * t.angle i) ∧
      (sin (t.angle i) = sin (k * t.angle i) → k = 1 ∨ k + 1 = t.n i) := by
  rcases le_or_gt (k * t.angle i) (π / 2) with hu | hu
  · exact (t.rising hk hu).imp_right fun he hs ↦ .inl (he hs)
  have he : ((t.n i - k : ℕ) : ℝ) * t.angle i = π - k * t.angle i := by
    rw [Nat.cast_sub hn.le, sub_mul, full_angle]
  have hm := t.rising (Nat.sub_pos_of_lt hn)
    (show ((t.n i - k : ℕ) : ℝ) * t.angle i ≤ π / 2 by rw [he]; linarith)
  rw [he, sin_pi_sub] at hm
  exact hm.imp_right fun h hs ↦ Or.inr (by have := h hs; omega)

theorem cos_multiple {i} {k : ℕ} (hk : 0 < k) (hn : k < t.n i) :
    cos (k * t.angle i) ^ 2 ≤ t.co i ^ 2 := by
  have he := pow_le_pow_left₀ (t.sin_angle_pos i).le (t.least_sine hk hn).1 2
  rw [sin_angle_sq, weight, sin_sq] at he
  linarith

theorem fundamental_rotation {i} {k : ℕ} (hk : 0 < k) (hn : k < t.n i)
    (he : sin (t.angle i) = sin (k * t.angle i)) :
    t.rot i ^ k = t.rot i ∨ t.rot i ^ k = (t.rot i)⁻¹ := by
  rcases (t.least_sine hk hn).2 he with rfl | h
  · exact .inl (pow_one _)
  · exact .inr (eq_inv_of_mul_eq_one_left (by rw [← pow_succ, h, rot_pow]))

end Signature

end TopologyByExample.TriangleGroups
