/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Plane
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Rotating a pair of contracting axes

A half turn, broken into two chords through the quarter turn, flips
both signs without passing through a singular map or a fixed direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

private theorem rotated_regular {a p q : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2))
    (hp : p ^ 2 ≤ 1) (hq : q ^ 2 ≤ 1) (hne : 0 < p ^ 2 + q ^ 2) :
    Regular (block2 (p * -(1 / 2)) (q * -a) (q * -(1 / 2)) (p * a)) := by
  apply regular_block2
  · rcases ha with rfl | rfl <;> intro h <;> linarith only [h, hne]
  rcases ha with rfl | rfl
  · intro h
    linarith only [h, hp, hq]
  have hp' : -1 ≤ p := by nlinarith only [hp, sq_nonneg (p + 1)]
  intro h
  nlinarith only [h, hp', sq_nonneg (p + 1), sq_nonneg q]

/-- Make a negative contracting first entry positive, transferring its
sign to the second entry. -/
theorem turn_negative {a : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2)) :
    Connects ((scalar (-(1 / 2))).prodMap (scalar a))
      ((scalar (1 / 2)).prodMap (scalar (-a))) := by
  rw [← block2_diag, ← block2_diag]
  let B := block2 0 (-a) (-(1 / 2)) 0
  have h₁ : Leg (block2 (-(1 / 2)) 0 0 a) B := by
    rintro t ⟨ht, ht'⟩
    unfold B
    simp only [blend_block2, mul_zero, add_zero, zero_add]
    apply rotated_regular ha
    · nlinarith
    · nlinarith
    · nlinarith [sq_nonneg (2 * t - 1)]
  have h₂ : Leg B (block2 (1 / 2) 0 0 (-a)) := by
    rintro t ⟨ht, ht'⟩
    unfold B
    simp only [blend_block2, mul_zero, add_zero, zero_add]
    rw [show t * (1 / 2) = -t * -(1 / 2) by ring,
      show t * -a = -t * a by ring]
    apply rotated_regular ha
    · nlinarith
    · nlinarith
    · nlinarith [sq_nonneg (2 * t - 1)]
  exact h₁.connects.trans h₂.connects

end TopologyByExample.FixedPointIndex.Cancellation
