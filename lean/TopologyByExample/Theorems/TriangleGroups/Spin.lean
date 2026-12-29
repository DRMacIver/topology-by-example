/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Angles
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Alternating reflections in two coordinates

Recording the next coordinate to fire first gives the sine recurrence.
Its sign before the first half-turn proves that all the reflections
in a braid from a negative pair are legal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

/-- The coordinates p,q after turning the initial pair u,v through θ,
in axes making the angle α. -/
@[expose] def Spin (α θ u v p q : ℝ) : Prop :=
  sin α * p = sin (θ + α) * u + sin θ * v ∧
  sin α * q = sin (α - θ) * v - sin θ * u

namespace Spin

variable {α θ u v p q : ℝ}

theorem start (α u v) : Spin α 0 u v u v := by simp [Spin]

theorem step (h : Spin α θ u v p q) :
    Spin α (θ + α) u v (q + 2 * p * cos α) (-p) := by
  obtain ⟨h, k⟩ := h
  constructor
  · simp only [sin_add, cos_add, sin_sub] at h k ⊢
    linear_combination 2 * cos α * h + k + (sin θ * u) * sin_sq_add_cos_sq α
  · rw [show α - (θ + α) = -θ by ring, sin_neg]
    linear_combination -h

theorem step_nat {k : ℕ} (h : Spin α (k * α) u v p q) :
    Spin α ((k + 1 : ℕ) * α) u v (q + 2 * p * cos α) (-p) := by
  rw [Nat.cast_succ, add_mul, one_mul]
  exact h.step

theorem full (hα : 0 < sin α) (h : Spin α (2 * π) u v p q) : p = u ∧ q = v := by
  simp only [Spin, sin_add, sin_sub, sin_two_pi, cos_two_pi, zero_mul, one_mul, mul_one,
    mul_zero, zero_add, add_zero, sub_zero] at h
  exact ⟨mul_left_cancel₀ hα.ne' h.1, mul_left_cancel₀ hα.ne' h.2⟩

theorem pairing (hα : 0 < sin α) (h : Spin α θ u v p q) :
    p * u + q * v + cos α * (p * v + q * u) =
      cos θ * (u ^ 2 + 2 * cos α * u * v + v ^ 2) := by
  apply mul_left_cancel₀ hα.ne'
  obtain ⟨hp, hq⟩ := h
  rw [sin_add] at hp
  rw [sin_sub] at hq
  linear_combination (u + cos α * v) * hp + (v + cos α * u) * hq

theorem negative {t : Signature} {i} {k : ℕ} (hk : k < t.n i) (hu : u < 0) (hv : v < 0)
    (h : Spin (t.angle i) (k * t.angle i) u v p q) : p < 0 := by
  have hp := t.angle_pos i
  have h₀ : 0 < k * t.angle i + t.angle i := add_pos_of_nonneg_of_pos
    (mul_nonneg (Nat.cast_nonneg _) hp.le) hp
  have h₁ : k * t.angle i + t.angle i ≤ π := by
    rw [← t.full_angle i]
    simpa only [Nat.cast_succ, add_mul, one_mul] using
      mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.succ_le_of_lt hk) :
        ((k + 1 : ℕ) : ℝ) ≤ t.n i) hp.le
  apply neg_of_mul_neg_right _ (t.sin_angle_pos i).le
  rw [h.1]
  by_cases he : k = 0
  · simpa [he] using mul_neg_of_pos_of_neg (t.sin_angle_pos i) hu
  have h₂ := sin_pos_of_pos_of_lt_pi (mul_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero he)) hp)
    (show k * t.angle i < π by linarith)
  exact add_neg_of_nonpos_of_neg
    (mul_nonpos_of_nonneg_of_nonpos (sin_nonneg_of_nonneg_of_le_pi h₀.le h₁) hu.le)
    (mul_neg_of_pos_of_neg h₂ hv)

end Spin

end TopologyByExample.TriangleGroups
