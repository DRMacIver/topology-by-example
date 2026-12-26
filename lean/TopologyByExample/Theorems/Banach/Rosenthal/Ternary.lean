/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases

/-!
# Encoding binary choices by translated ternary ranges

Given independent bits, choose a common summand so that subtracting
each bit yields the whole of either {0, 1, 2} or {1, 2, 3}, according
to its prescribed label. The extra ternary digit permits all values
in each prescribed range to be attained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Banach.CantorColour

variable {m : ℕ}

/-- Interpret a ternary digit as a bit. -/
def bit (a : Fin 3) : ℕ := if a = 0 then 0 else 1

/-- The left endpoint of the ternary range associated to a binary label. -/
def offset (t : Bool) : ℕ := if t then 1 else 0

/-- Choose 2 freely, 1 if all bits labelled true are zero, and 3 if
all bits labelled false are one. -/
def control (t : Fin m → Bool) (x : Fin (m + 1) → Fin 3) : ℕ :=
  if x 0 = 0 ∧ ∀ j, t j = true → bit (x j.succ) = 0 then 1
  else if x 0 = 2 ∧ ∀ j, t j = false → bit (x j.succ) = 1 then 3 else 2

/-- Every difference lies in the requested range. -/
theorem control_bounds (t : Fin m → Bool) (x : Fin (m + 1) → Fin 3) (i : Fin m) :
    bit (x i.succ) + offset (t i) ≤ control t x ∧
      control t x < bit (x i.succ) + offset (t i) + 3 := by
  have hb : bit (x i.succ) ≤ 1 := by unfold bit; split <;> omega
  unfold control offset
  split_ifs with h₁ h₂ h₃ h₄ h₅
  · have := h₂.2 i h₁
    omega
  · omega
  · omega
  · omega
  · have := h₅.2 i (Bool.eq_false_iff.mpr h₁)
    omega
  · omega

/-- The position in the prescribed three-point range. -/
def digit (t : Fin m → Bool) (x : Fin (m + 1) → Fin 3) (i : Fin m) : Fin 3 :=
  ⟨control t x - (bit (x i.succ) + offset (t i)), by
    have := control_bounds t x i
    omega⟩

/-- The summand is the sum of the bit and its encoded output. -/
theorem control_eq (t : Fin m → Bool) (x : Fin (m + 1) → Fin 3) (i : Fin m) :
    control t x = bit (x i.succ) + offset (t i) + (digit t x i).val :=
  (Nat.add_sub_of_le (control_bounds t x i).1).symm

/-- Each requested value of a difference can actually be attained. -/
theorem surjective_digit (t : Fin m → Bool) (i : Fin m) :
    Function.Surjective (fun x ↦ digit t x i) := by
  let f (j : Fin m) : Fin 3 := if t j then 0 else 1
  let a : Fin (m + 1) → Fin 3 := Fin.cons 0 f
  let b : Fin (m + 1) → Fin 3 := Fin.cons 2 f
  have ha : control t a = 1 := by
    refine ite_eq_left ⟨rfl, fun j hj ↦ ?_⟩
    simp [a, f, hj, bit]
  have hb : control t b = 3 := by
    unfold control
    rw [ite_eq_right (by simp [b])]
    refine ite_eq_left ⟨rfl, fun j hj ↦ ?_⟩
    simp [b, f, hj, bit]
  let c : Fin (m + 1) → Fin 3 := fun _ ↦ 1
  let d : Fin (m + 1) → Fin 3 := Fin.cons 1 (fun _ ↦ 0)
  have hc : control t c = 2 := by simp [control, c]
  have hd : control t d = 2 := by simp [control, d]
  intro k
  cases hi : t i
  · fin_cases k
    · exact ⟨a, Fin.ext (by simp [digit, ha, a, bit, offset, f, hi])⟩
    · exact ⟨c, Fin.ext (by simp [digit, hc, c, bit, offset, hi])⟩
    · exact ⟨d, Fin.ext (by simp [digit, hd, d, bit, offset, hi])⟩
  · fin_cases k
    · exact ⟨c, Fin.ext (by simp [digit, hc, c, bit, offset, hi])⟩
    · exact ⟨d, Fin.ext (by simp [digit, hd, d, bit, offset, hi])⟩
    · exact ⟨b, Fin.ext (by simp [digit, hb, b, bit, offset, f, hi])⟩

end TopologyByExample.Banach.CantorColour
