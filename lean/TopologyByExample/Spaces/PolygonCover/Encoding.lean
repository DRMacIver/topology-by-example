/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Data.Nat.BinaryRec

/-!
# Binary row encoding

The eight nonpivot signs give eight independent binary coordinates.
Passing to natural numbers preserves addition as exclusive or.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The coefficient field for deck characters. -/
abbrev F := ZMod 2

/-- A row of eight bits. -/
abbrev Row := Fin 8 → F

/-- The Boolean representation of a sign bit. -/
def flag (a : F) : Bool := decide (a = 1)

theorem flag_add (a b : F) : flag (a + b) = (flag a ^^ flag b) := by
  revert a b
  decide +kernel

theorem flag_mul (a b : F) : flag (a * b) = (flag a && flag b) := by
  revert a b
  decide +kernel

theorem flag_zero : flag 0 = false := by decide

theorem flag_false (a : F) : flag a = false ↔ a = 0 := by
  revert a
  decide +kernel

theorem add_same (a : F) : a + a = 0 := by
  revert a
  decide +kernel

theorem packed (n : ℕ) (x : Fin n → F) :
    ∃ p : ℕ, p < 2 ^ n ∧ ∀ i : Fin n, p.testBit i = flag (x i) := by
  induction n with
  | zero => exact ⟨0, by decide, fun i ↦ Fin.elim0 i⟩
  | succ n ih =>
    obtain ⟨p, hp, he⟩ := ih (fun i ↦ x i.succ)
    refine ⟨Nat.bit (flag (x 0)) p, Nat.bit_lt_two_pow_succ_iff.mpr hp, ?_⟩
    intro i
    cases i using Fin.cases with
    | zero => exact Nat.testBit_bit_zero _ _
    | succ i => exact (Nat.testBit_bit_succ _ _ _).trans (he i)

/-- The natural number representing a binary row. -/
def pack (x : Row) : ℕ := (packed 8 x).choose

theorem pack_lt (x : Row) : pack x < 256 := (packed 8 x).choose_spec.1

theorem pack_bit (x : Row) (i : Fin 8) :
    (pack x).testBit i = flag (x i) := (packed 8 x).choose_spec.2 i

theorem pack_add (x y : Row) : pack (x + y) = pack x ^^^ pack y := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 8
  · rw [Nat.testBit_xor, pack_bit _ ⟨i, hi⟩, pack_bit x ⟨i, hi⟩, pack_bit y ⟨i, hi⟩,
      Pi.add_apply, flag_add]
  have hz (z : Row) : (pack z).testBit i = false :=
    Nat.testBit_lt_two_pow ((show pack z < 2 ^ 8 from pack_lt z).trans_le
      (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_lt hi)))
  rw [Nat.testBit_xor, hz, hz, hz]
  rfl

end TopologyByExample.PolygonCover
