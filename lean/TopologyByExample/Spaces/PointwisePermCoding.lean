/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermRigid
public import Mathlib.Data.Int.Init

/-!
# Coding a real on an integer orbit

Two permutations encode a set of natural numbers in every
integer block. The unique position where they agree within a block
labels its origin.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Coding

open Classical in
/-- Swap the origin with 1 and record a bit at each pair ±(n+2). -/
def mark (A : Set ℕ) (z : ℤ) : ℤ :=
  if z = 0 then 1 else if z = 1 then 0 else
    if 2 ≤ z.natAbs ∧ z.natAbs - 2 ∈ A then -z else z

theorem mark_involutive (A : Set ℕ) : Function.Involutive (mark A) := by
  intro z
  by_cases hz : z = 0
  · simp [mark, hz]
  by_cases ho : z = 1
  · simp [mark, ho]
  by_cases hp : 2 ≤ z.natAbs ∧ z.natAbs - 2 ∈ A
  · have hn : -z ≠ 1 := by omega
    simp [mark, hz, ho, hp, hn]
  simp [mark, hz, ho, hp]

theorem mark_succ (A : Set ℕ) (z : ℤ) : mark A z = z + 1 ↔ z = 0 := by
  unfold mark
  split_ifs <;> omega

theorem mark_injective : Function.Injective mark := by
  intro A B he
  have h (S : Set ℕ) (n : ℕ) : n ∈ S ↔ mark S (↑n + 2) ≠ ↑n + 2 := by
    have h0 : (n : ℤ) + 2 ≠ 0 := by omega
    have h1 : (n : ℤ) + 2 ≠ 1 := by omega
    have h2 : ((n : ℤ) + 2).natAbs = n + 2 := by omega
    simp only [mark, ite_eq_right h0, ite_eq_right h1, h2, Nat.add_sub_cancel]
    split_ifs with h
    · exact iff_of_true h.2 (by omega)
    simp only [ne_eq, not_true_eq_false, iff_false]
    exact fun hn ↦ h ⟨by omega, hn⟩
  ext n
  rw [h A, he, h B]

variable {I : Type}

/-- Shift within all integer blocks. -/
def shift (I : Type) : Perm (I × ℤ) where
  toFun p := (p.1, p.2 + 1)
  invFun p := (p.1, p.2 - 1)
  left_inv p := by simp
  right_inv p := by simp

/-- Mark within each block by its own code. -/
def marker (c : I → Set ℕ) : Perm (I × ℤ) where
  toFun p := (p.1, mark (c p.1) p.2)
  invFun p := (p.1, mark (c p.1) p.2)
  left_inv p := congrArg (Prod.mk p.1) (mark_involutive _ p.2)
  right_inv p := congrArg (Prod.mk p.1) (mark_involutive _ p.2)

end Coding

end TopologyByExample.PointwisePerm
