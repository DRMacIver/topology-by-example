/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Rows

/-!
# The three circuit values

For a pair of rows these are the parities of the halved values on
three four-edge circuits. Only the sum 242 allows both the first
circuit and one of the other two to contribute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Rows

/-- Value on the pentagon circuit. -/
def first (x y : ℕ) : Bool := x.testBit 0 && y.testBit 0

/-- Value on the first heptagon circuit. -/
def second (x y : ℕ) : Bool :=
  (x.testBit 1 && y.testBit 3) ^^ (x.testBit 3 && y.testBit 1)

/-- Value on the second heptagon circuit. -/
def third (x y : ℕ) : Bool :=
  (x.testBit 1 && y.testBit 1) ^^ (x.testBit 1 && y.testBit 6) ^^
    (x.testBit 6 && y.testBit 1)

/-- Sum of the two diagonal minors. -/
def trace (h x y z : ℕ) : Bool :=
  (first x (x ^^^ h) && (second y (y ^^^ h) ^^ third z (z ^^^ h))) ^^
    (first y (y ^^^ h) && second x (x ^^^ h)) ^^
    (first z (z ^^^ h) && third x (x ^^^ h))

private theorem pentagon_test :
    (List.range 256).all (fun x ↦ (partners x).all fun y ↦
      !first x y || [240, 242, 246].contains (x ^^^ y)) = true := by
  decide +kernel

private theorem heptagon_test :
    (List.range 256).all (fun x ↦ (partners x).all fun y ↦
      ![240, 246].contains (x ^^^ y) || !(second x y || third x y)) = true := by
  decide +kernel

/-- A compatible pair with the first circuit odd has one of three sums. -/
theorem pentagon {x y : ℕ} (hx : x < 256) (hy : y < 256) (he : good x y = true)
    (hf : first x y = true) : x ^^^ y = 240 ∨ x ^^^ y = 242 ∨ x ^^^ y = 246 := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp pentagon_test x
    (List.mem_range.mpr hx)) y (mem_partners hy he)
  simpa [hf] using h

/-- Two of the three sums force both heptagon circuit values to vanish. -/
theorem heptagon {x y : ℕ} (hx : x < 256) (hy : y < 256) (he : good x y = true)
    (hf : x ^^^ y = 240 ∨ x ^^^ y = 246) :
    second x y = false ∧ third x y = false := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp heptagon_test x
    (List.mem_range.mpr hx)) y (mem_partners hy he)
  rcases hf with h' | h' <;> simpa [h'] using h

/-- The sixteen rows compatible with their complements relative to 242. -/
def special : List ℕ :=
  [0, 1, 24, 25, 64, 65, 88, 89, 170, 171, 178, 179, 234, 235, 242, 243]

theorem mem_special {x : ℕ} (hx : x < 256) (he : good x (x ^^^ 242) = true) :
    x ∈ special := by
  have key : ∀ x : Fin 256, good x (x.val ^^^ 242) = true → x.val ∈ special := by
    decide +kernel
  exact key ⟨x, hx⟩ he

end TopologyByExample.PolygonCover.Rows
