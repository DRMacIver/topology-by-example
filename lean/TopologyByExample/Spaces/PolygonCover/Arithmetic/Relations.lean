/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Encoding
public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Rows

/-!
# The bilinear conditions on pairs of rows

The coordinate equations are written over the field with two elements.
Their Boolean form is used to test candidate rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- Off-diagonal coefficient in the product of two linear forms. -/
def cross (x y : Row) (i j : Fin 8) : F := x i * y j + x j * y i

/-- Diagonal coefficient in the product of two linear forms. -/
def square (x y : Row) (i : Fin 8) : F := x i * y i

/-- Conditions on the product of two rows after elimination. -/
def Relations (x y : Row) : Prop :=
  let p := cross x y
  let q := square x y
  p 0 3 = 0 ∧ q 0 + p 0 5 = 0 ∧ p 0 4 + p 0 6 = 0 ∧ p 0 4 + p 0 7 = 0 ∧
  p 1 3 + q 3 = 0 ∧ q 1 + p 1 4 + p 3 4 = 0 ∧ p 0 1 + p 0 4 + p 1 5 + q 5 = 0 ∧
  q 1 + p 1 6 + p 3 4 + p 4 5 + p 5 6 = 0 ∧
  q 1 + p 1 7 = 0 ∧ p 2 3 = 0 ∧ p 2 4 + q 4 = 0 ∧ p 2 6 + q 6 = 0 ∧
  q 0 + p 0 4 = 0 ∧ p 0 1 + p 0 4 + q 1 + p 1 2 = 0 ∧
  q 2 + p 2 5 + p 3 4 + p 4 5 = 0 ∧
  p 2 7 + p 3 4 + p 4 5 + p 5 6 + q 6 + p 6 7 = 0 ∧ p 2 7 + q 7 = 0

theorem bit_pack (x : Row) {i : ℕ} (hi : i < 8) :
    (pack x).testBit i = flag (x ⟨i, hi⟩) := pack_bit x ⟨i, hi⟩

private theorem term_read (x y : Row) {i j : ℕ} (hi : i < 8) (hj : j < 8) :
    (Rows.term (pack x) i j).testBit (pack y) = flag (x ⟨i, hi⟩ * y ⟨j, hj⟩) := by
  rw [Rows.term, bit_pack x hi, flag_mul]
  have h : (Rows.stripe j).testBit (pack y) = flag (y ⟨j, hj⟩) :=
    (Rows.stripe_read ⟨j, hj⟩ ⟨pack y, pack_lt y⟩).trans (bit_pack y hj)
  cases flag (x ⟨i, hi⟩) <;> simp only [Bool.false_eq_true, ite_false, ite_true,
    Nat.zero_testBit, h, Bool.false_and, Bool.true_and]

theorem Relations.good {x y : Row} (h : Relations x y) : Rows.good (pack x) (pack y) = true := by
  have h' : ((Rows.failures (pack x)).testBit (pack y)) = false := by
    simp (disch := decide) only [Rows.failures, Rows.pair, Nat.testBit_or,
      Nat.testBit_xor, term_read, ← flag_add, Bool.or_eq_false_iff, flag_false, and_assoc]
    exact h
  rw [Rows.good, Rows.allowed, Nat.testBit_xor, h', Nat.testBit_two_pow_sub_one,
    decide_eq_true (pack_lt y)]
  rfl

end TopologyByExample.PolygonCover
