/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Geometry
import Mathlib.Tactic.FinCases

/-!
# The binary code of sign changes

Four parity tests give the total colour. They determine the four pivot
entries from the other eight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The twelve sign bits. -/
abbrev Bits := V → F

/-- Total colour of a sign change. -/
def colour (v : Bits) : Corner :=
  ![v 0 + v 2 + v 3 + v 8 + v 9 + v 10 + v 11, v 1 + v 2 + v 4 + v 9,
    v 3 + v 5 + v 7 + v 9 + v 11, v 4 + v 6 + v 8 + v 10 + v 11]

theorem colour_zero : colour 0 = 0 := by
  ext i
  fin_cases i <;> rfl

theorem colour_add (u v : Bits) : colour (u + v) = colour u + colour v := by
  ext i
  fin_cases i <;> simp [colour] <;> grind

/-- The four pivot signs with prescribed total colour. -/
def piv (x : Corner) : Bits := ![x 0, x 1, 0, 0, 0, x 2, x 3, 0, 0, 0, 0, 0]

theorem piv_zero : piv 0 = 0 := by ext i; fin_cases i <;> rfl

theorem colour_piv (x : Corner) : colour (piv x) = x := by
  ext i
  fin_cases i <;> simp [colour, piv]

theorem piv_add (x y : Corner) : piv (x + y) = piv x + piv y := by
  ext i
  fin_cases i <;> rfl

/-- The flip of a single coordinate. -/
def bit (i : V) : Bits := fun j ↦ if i = j then 1 else 0

theorem colour_bit (i : V) : colour (bit i) = label i := by
  revert i
  decide +kernel

theorem piv_bit : ∀ i ∈ pivots, piv (label i) = bit i := by decide +kernel

/-- Sign change between an edge endpoint and its pivot representative. -/
def word (i : V) : Bits := bit i + piv (label i)

theorem colour_word (i : V) : colour (word i) = 0 := by
  rw [word, colour_add, colour_piv, colour_bit, pair_same]

theorem pivot_off : ∀ i ∉ pivots, ∀ x : Corner, piv x i = 0 := by
  intro i hi
  fin_cases i <;> first | exact (hi (by decide)).elim | intro x; rfl

/-- Common character of the two polygon parts. -/
def common (r : Bits) : F := r 0 + r 2

theorem colour_solve {r : Bits} (he : colour r = 0) :
    r 2 = r 0 + common r ∧ r 8 = common r + r 5 + r 10 + r 7 ∧
    r 11 = r 3 + r 5 + r 7 + r 9 ∧ r 1 = r 9 + r 2 + r 4 ∧ r 6 = r 4 + r 8 + r 10 + r 11 := by
  have h₀ : r 0 + r 2 + r 3 + r 8 + r 9 + r 10 + r 11 = 0 := congrFun he 0
  have h₁ : r 1 + r 2 + r 4 + r 9 = 0 := congrFun he 1
  have h₂ : r 3 + r 5 + r 7 + r 9 + r 11 = 0 := congrFun he 2
  have h₃ : r 4 + r 6 + r 8 + r 10 + r 11 = 0 := congrFun he 3
  unfold common
  grind

end TopologyByExample.PolygonCover
