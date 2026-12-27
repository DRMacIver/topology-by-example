/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Basic

/-!
# Binary weight

Adding a power of two increases the binary weight by at most one.
Thus a sum of fewer than s powers of two cannot be the predecessor
of the s-th power of two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CellLike

/-- Number of ones in the binary representation. -/
def binaryWeight (n : ℕ) : ℕ :=
  if h : n = 0 then 0 else binaryWeight (n / 2) + n % 2
termination_by n
decreasing_by omega

theorem binaryWeight_zero : binaryWeight 0 = 0 := by rw [binaryWeight, dite_eq_left rfl]

theorem binaryWeight_split (n : ℕ) : binaryWeight n = binaryWeight (n / 2) + n % 2 := by
  by_cases hn : n = 0
  · subst n; rfl
  · rw [binaryWeight, dite_eq_right hn]

theorem binaryWeight_even (n : ℕ) : binaryWeight (n + n) = binaryWeight n := by
  rw [binaryWeight_split (n + n), show (n + n) / 2 = n by omega,
    show (n + n) % 2 = 0 by omega, Nat.add_zero]

theorem binaryWeight_odd (n : ℕ) : binaryWeight (n + n + 1) = binaryWeight n + 1 := by
  rw [binaryWeight_split (n + n + 1), show (n + n + 1) / 2 = n by omega,
    show (n + n + 1) % 2 = 1 by omega]

theorem binaryWeight_succ (n : ℕ) : binaryWeight (n + 1) ≤ binaryWeight n + 1 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases e : n = n / 2 + n / 2
    · rw [congrArg (fun k ↦ binaryWeight (k + 1)) e, binaryWeight_odd]
      have h := (binaryWeight_even _).symm.trans (congrArg binaryWeight e.symm)
      omega
    · have h := ih (n / 2) (by omega)
      rw [binaryWeight_split (n + 1), binaryWeight_split n,
        show (n + 1) / 2 = n / 2 + 1 by omega]
      omega

theorem binaryWeight_add_pow (n k : ℕ) :
    binaryWeight (n + 2 ^ k) ≤ binaryWeight n + 1 := by
  induction k generalizing n with
  | zero => rw [Nat.pow_zero]; exact binaryWeight_succ n
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (2 ^ k), binaryWeight_split (n + _),
      binaryWeight_split n,
      show (n + 2 * 2 ^ k) / 2 = n / 2 + 2 ^ k by omega,
      show (n + 2 * 2 ^ k) % 2 = n % 2 by omega]
    have := ih (n / 2)
    omega

theorem binaryWeight_predecessor (s : ℕ) : binaryWeight (2 ^ s - 1) = s := by
  induction s with
  | zero => exact binaryWeight_zero
  | succ s ih =>
    have h : 0 < 2 ^ s := Nat.two_pow_pos s
    rw [Nat.pow_succ, Nat.mul_comm (2 ^ s),
      show 2 * 2 ^ s - 1 = 2 ^ s - 1 + (2 ^ s - 1) + 1 by omega,
      binaryWeight_odd, ih]

end TopologyByExample.CellLike
