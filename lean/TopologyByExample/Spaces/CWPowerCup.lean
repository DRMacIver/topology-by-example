/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerCupOne

/-!
# The square from degree three to degree five

The cup-one square of a cocycle is a cocycle. For a coboundary it comes
with a natural primitive. If two inputs to the primitive have the same
coboundary, the sum of their primitives differs from the ordinary cup
square of their sum by a coboundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower

open Cup

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- The cup-one square, representing the second Steenrod square in degree three. -/
def sq (a : Co X 3) : Co X 5 := one33 a a

/-- A cochain whose coboundary is the cup-one square of the coboundary. -/
def primitive (b : Co X 2) : Co X 4 := one23 b (δ b) + cup22 b b

/-- Pullback commutes with cup-one squares. -/
@[simp] theorem pull_sq (f : C(X, Y)) (a : Co Y 3) : pull f (sq a) = sq (pull f a) := by
  apply co_ext
  intro s
  simp only [sq, one33, atSimplex_pull, atSimplex_ofFn, sub, ContinuousMap.comp_assoc]

/-- Pullback commutes with the chosen primitive. -/
@[simp] theorem pull_primitive (f : C(X, Y)) (b : Co Y 2) :
    pull f (primitive b) = primitive (pull f b) := by
  apply co_ext
  intro s
  simp only [primitive, δ_pull, one23, cup22, atSimplex_pull, eval_add, atSimplex_ofFn, sub,
    ContinuousMap.comp_assoc]

/-- The cup-one square of zero vanishes. -/
@[simp] theorem sq_zero : sq (0 : Co X 3) = 0 := by
  apply co_ext
  intro s
  simp only [sq, one33, atSimplex_ofFn, eval_zero, zero_mul, add_zero]

private theorem twice (a : Co X n) : a + a = 0 := by
  apply co_ext
  intro s
  simp only [eval_add, eval_zero]
  grind only

/-- On a cocycle the two ordinary cup products cancel. -/
theorem sq_closed (a : Co X 3) (ha : δ a = 0) : δ (sq a) = 0 := by
  rw [sq, δ_one33, ha]
  apply co_ext
  intro s
  simp only [eval_add, one43, one34, atSimplex_ofFn, eval_zero]
  grind only

/-- The ordinary square cancels the two mixed products. -/
theorem δ_primitive (b : Co X 2) : δ (primitive b) = sq (δ b) := by
  rw [primitive, δ_add, δ_one23, δ_δ, δ_cup22, sq]
  apply co_ext
  intro s
  simp only [eval_add, one24, atSimplex_ofFn, eval_zero]
  grind only

/-- The ordinary square of the difference measures the change of primitive
when the coboundaries coincide. -/
theorem primitive_diff (b c : Co X 2) (h : δ b = δ c) :
    Exact (primitive b + primitive c + square (b + c)) := by
  refine ⟨one22 (b + c) c, ?_⟩
  rw [δ_one22, δ_add, h, twice]
  have hs : square (b + c) = cup22 (b + c) (b + c) := rfl
  rw [hs, primitive, primitive, h]
  apply co_ext
  intro s
  simp only [eval_add, one32, one23, cup22, atSimplex_ofFn, eval_zero]
  grind only

/-- Cohomologous three-cocycles have cohomologous squares. -/
theorem sq_congr (a b : Co X 3) (h : δ a = 0) (e : Exact (a + b)) :
    Exact (sq a + sq b) := by
  obtain ⟨t, ht⟩ := e
  have hb : b = a + δ t := by rw [ht, ← add_assoc, twice, zero_add]
  refine ⟨primitive t + one32 a t + one23 t a, ?_⟩
  rw [δ_add, δ_add, δ_primitive, δ_one32, δ_one23, h, hb]
  apply co_ext
  intro s
  simp only [sq, eval_add, one33, one24, one42, atSimplex_ofFn, eval_zero]
  grind only

end TopologyByExample.CWPower
