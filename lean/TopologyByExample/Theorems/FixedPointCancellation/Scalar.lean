/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Peel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The three regular intervals in dimension one

Normalize a scalar to a representative of its component of the real
line minus zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.FixedPointIndex.Cancellation

private theorem weighted_ne {s t a b : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : s + t = 1) (ha : 0 < a * b) : s * a + t * b ≠ 0 := by
  rcases hs.eq_or_lt with rfl | hs
  · rw [zero_add] at h
    rw [h, zero_mul, zero_add, one_mul]
    exact right_ne_zero_of_mul ha.ne'
  have hp : 0 < s * a ^ 2 + t * (a * b) :=
    add_pos_of_pos_of_nonneg (mul_pos hs (sq_pos_of_ne_zero (left_ne_zero_of_mul ha.ne')))
      (mul_nonneg ht ha.le)
  intro hz
  rw [show s * a ^ 2 + t * (a * b) = a * (s * a + t * b) by ring, hz,
    mul_zero] at hp
  exact hp.false

/-- Checking signs at zero and one suffices in dimension one. -/
theorem scalar_leg {a b : ℝ} (h₀ : 0 < a * b) (h₁ : 0 < (a - 1) * (b - 1)) :
    Leg (scalar a) (scalar b) := by
  rintro t ⟨ht, ht'⟩
  have hs := sub_nonneg.mpr ht'
  have he : blend (scalar a) (scalar b) t = scalar ((1 - t) * a + t * b) := by
    apply LinearMap.ext
    intro x
    rw [blend_apply, scalar_apply, scalar_apply, scalar_apply, smul_eq_mul, smul_eq_mul]
    ring
  rw [he]
  refine scalar_regular (weighted_ne hs ht (sub_add_cancel _ _) h₀) ?_
  intro hz
  exact weighted_ne hs ht (sub_add_cancel _ _) h₁ (by linarith)

theorem scalar_formula (A : ℝ →ₗ[ℝ] ℝ) : A = scalar (A 1) := by
  apply LinearMap.ext
  intro x
  calc
    A x = A (x • (1 : ℝ)) := by rw [smul_eq_mul, mul_one]
    _ = scalar (A 1) x := by rw [map_smul, smul_eq_mul, scalar_apply, mul_comm]

/-- Three possible scalar representatives. -/
theorem Regular.scalar_leg {A : ℝ →ₗ[ℝ] ℝ} (h : Regular A) :
    ∃ r : ℝ, (r = -(1 / 2) ∨ r = 1 / 2 ∨ r = 2) ∧ Leg A (scalar r) := by
  have h₀ : A 1 ≠ 0 := fun h' ↦ one_ne_zero (h.ker 1 h')
  have h₁ : A 1 ≠ 1 := fun h' ↦ one_ne_zero (h.fixed 1 h')
  rcases h₀.lt_or_gt with h₀ | h₀
  · refine ⟨_, Or.inl rfl, ?_⟩
    rw [scalar_formula A]
    exact Cancellation.scalar_leg (by linarith) (by linarith)
  rcases h₁.lt_or_gt with h₁ | h₁
  · refine ⟨_, Or.inr (Or.inl rfl), ?_⟩
    rw [scalar_formula A]
    exact Cancellation.scalar_leg (by linarith) (by linarith)
  refine ⟨_, Or.inr (Or.inr rfl), ?_⟩
  rw [scalar_formula A]
  exact Cancellation.scalar_leg (by linarith) (by linarith)

end TopologyByExample.FixedPointIndex.Cancellation
