/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Relations

/-!
# Eliminating the sixteen binary differences

The first two bits of a corner control edges of the first polygon,
and the last two control edges of the second polygon. Each edge thus
gives two coefficients l and r. The diagonal equations come from
reversals and the off-diagonal equations from squares.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The sixteen coefficients subject to reversal and square relations. -/
def LinearDifferences (x y l r : Row) : Prop :=
  let p := cross x y
  let q := square x y
  r 0 = 0 ∧ l 2 = 0 ∧ r 3 = 0 ∧ l 7 = 0 ∧
  q 0 = l 0 + r 0 ∧ q 1 = l 1 ∧ q 2 = r 2 ∧
  q 3 = l 3 ∧ q 4 = r 4 ∧ q 5 = l 5 ∧ q 6 = r 6 ∧ q 7 = l 7 + r 7 ∧
  p 0 1 = l 0 + (l 1 + r 1) ∧ p 1 2 = r 1 + l 2 ∧
  p 3 4 = r 3 + l 4 ∧ p 4 5 = l 4 + r 5 ∧ p 5 6 = r 5 + l 6 ∧ p 6 7 = (l 6 + r 6) + r 7 ∧
  p 0 3 = 0 ∧ p 0 4 = l 0 ∧ p 0 5 = l 0 + r 0 ∧ p 0 6 = l 0 ∧ p 0 7 = l 0 ∧
  p 1 3 = l 3 ∧ p 1 4 = l 1 + l 4 ∧ p 1 5 = (l 1 + r 1) + l 5 ∧
  p 1 6 = l 1 + l 6 ∧ p 1 7 = l 1 + l 7 ∧
  p 2 3 = r 3 ∧ p 2 4 = l 2 + r 4 ∧ p 2 5 = (l 2 + r 2) + r 5 ∧
  p 2 6 = l 2 + r 6 ∧ p 2 7 = l 2 + r 7

/-- The three distinguished differences can be read directly on the rows. -/
theorem LinearDifferences.eliminate {x y l r : Row} (e : LinearDifferences x y l r) :
    Relations x y ∧ square x y 0 = l 0 ∧ cross x y 1 3 = l 3 ∧
      square x y 1 + cross x y 1 6 = l 6 := by
  obtain ⟨a, b, c, d, q₀, q₁, q₂, q₃, q₄, q₅, q₆, q₇, e₁, e₂, e₃, e₄, e₅, e₆,
    p₃, p₄, p₅, p₆, p₇, h₃, h₄, h₅, h₆, h₇, k₃, k₄, k₅, k₆, k₇⟩ := e
  simp only [Relations, a, b, c, d, q₀, q₁, q₂, q₃, q₄, q₅, q₆, q₇, e₁, e₂, e₃, e₄, e₅, e₆,
    p₃, p₄, p₅, p₆, p₇, h₃, h₄, h₅, h₆, h₇, k₃, k₄, k₅, k₆, k₇,
    zero_add, add_zero, add_same, and_true, true_and]
  grind

end TopologyByExample.PolygonCover
