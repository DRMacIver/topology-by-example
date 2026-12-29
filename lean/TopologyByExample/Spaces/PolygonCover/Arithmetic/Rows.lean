/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Data.Fin.Basic
public import Mathlib.Data.List.Basic

/-!
# Relations on eight binary coordinates

The seventeen bilinear forms below arise by eliminating the differences
in the square relations. To fix a row and test every possible partner at
once, store the truth table of one bit of the second row in a natural
number. Boolean operations on these columns test the equations in parallel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Rows

/-- The truth table of bit i on the eight-bit words, in increasing order. -/
def stripe (i : ℕ) : ℕ := ((2 ^ 256 - 1) / (2 ^ (2 ^ i) + 1)) <<< (2 ^ i)

theorem stripe_read (i : Fin 8) (y : Fin 256) : (stripe i).testBit y = y.val.testBit i := by
  revert i y
  decide +kernel

/-- The term xᵢyⱼ on an entire column. -/
def term (x i j : ℕ) : ℕ := if x.testBit i then stripe j else 0

/-- Off the diagonal, use the symmetric bilinear form. -/
def pair (x i j : ℕ) : ℕ := term x i j ^^^ term x j i

/-- The union of all columns on which some constraint fails. -/
def failures (x : ℕ) : ℕ :=
  let p := pair x
  let q := fun i ↦ term x i i
  p 0 3 ||| (q 0 ^^^ p 0 5) ||| (p 0 4 ^^^ p 0 6) ||| (p 0 4 ^^^ p 0 7) |||
  (p 1 3 ^^^ q 3) ||| (q 1 ^^^ p 1 4 ^^^ p 3 4) |||
  (p 0 1 ^^^ p 0 4 ^^^ p 1 5 ^^^ q 5) |||
  (q 1 ^^^ p 1 6 ^^^ p 3 4 ^^^ p 4 5 ^^^ p 5 6) |||
  (q 1 ^^^ p 1 7) ||| p 2 3 ||| (p 2 4 ^^^ q 4) ||| (p 2 6 ^^^ q 6) |||
  (q 0 ^^^ p 0 4) ||| (p 0 1 ^^^ p 0 4 ^^^ q 1 ^^^ p 1 2) |||
  (q 2 ^^^ p 2 5 ^^^ p 3 4 ^^^ p 4 5) |||
  (p 2 7 ^^^ p 3 4 ^^^ p 4 5 ^^^ p 5 6 ^^^ q 6 ^^^ p 6 7) ||| (p 2 7 ^^^ q 7)

/-- The partners of x, represented by their indicator function. -/
def allowed (x : ℕ) : ℕ := (2 ^ 256 - 1) ^^^ failures x

/-- Compatibility of a pair of rows. -/
def good (x y : ℕ) : Bool := (allowed x).testBit y

/-- Enumerate the first 2ⁿ positions in a mask, skipping empty blocks. -/
def collect : ℕ → ℕ → List ℕ
  | 0, s => if s.testBit 0 then [0] else []
  | n + 1, s =>
    if s = 0 then [] else
      collect n (s % 2 ^ (2 ^ n)) ++ (collect n (s >>> (2 ^ n))).map (2 ^ n + ·)

theorem mem_collect {x n s : ℕ} (hx : x < 2 ^ n) (hs : s.testBit x = true) :
    x ∈ collect n s := by
  induction n generalizing x s with
  | zero =>
    have : x = 0 := by simpa using hx
    subst x
    simp [collect, hs]
  | succ n ih =>
    have hn : s ≠ 0 := by rintro rfl; simp at hs
    rw [collect, ite_eq_right hn, List.mem_append]
    by_cases h : x < 2 ^ n
    · exact Or.inl (ih h (by simp [h, hs]))
    right
    have he := Nat.add_sub_of_le (Nat.le_of_not_lt h)
    refine List.mem_map.mpr ⟨x - 2 ^ n, ih ?_ ?_, he⟩
    · rw [pow_succ] at hx
      omega
    rw [Nat.testBit_shiftRight, he, hs]

/-- The list of partners. -/
def partners (x : ℕ) : List ℕ := collect 8 (allowed x)

theorem mem_partners {x y : ℕ} (hy : y < 256) (h : good x y = true) :
    y ∈ partners x :=
  mem_collect hy h

end TopologyByExample.PolygonCover.Rows
