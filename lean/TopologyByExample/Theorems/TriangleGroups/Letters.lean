/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Alternating
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# Two generating pairs in degree seventeen

We number letters from zero. Each pair gives a consecutive three-cycle and
the successor. Their respective orders will label the two triangle groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Equiv.Perm Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

/-- The common permutation group. -/
abbrev G := alternatingGroup (Fin 17)

/-- The successor, with wrap-around. -/
@[expose] def next : Perm (Fin 17) where
  toFun i := i + 1
  invFun i := i - 1
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- A subgroup containing the successor and the first consecutive
three-cycle contains the whole alternating group. -/
theorem generates {H : Subgroup (Perm (Fin 17))} (hn : next ∈ H)
    (ht : turn (0 : Fin 17) 1 2 ∈ H) : G ≤ H := by
  apply alternating_of_consecutive (n := 16) (by decide)
  intro i j e
  have h : (next ^ i.val) 0 = i.castSucc ∧
      (next ^ i.val) 1 = i.succ ∧ (next ^ i.val) 2 = j.succ := by
    revert e
    revert i j
    decide +kernel
  have hw := H.mul_mem (H.mul_mem (H.pow_mem hn i.val) ht) (H.inv_mem (H.pow_mem hn i.val))
  rw [turn, ← conj_mul] at hw
  simpa only [mul_swap_eq_swap_mul (next ^ i.val), mul_inv_cancel_right,
    h.1, h.2.2, h.2.1, e] using hw

/-- A double transposition. -/
@[expose] def a : Perm (Fin 17) := swap 0 3 * swap 7 11

/-- A seventeen-cycle. -/
@[expose] def b : Perm (Fin 17) where
  toFun i := i + 13
  invFun i := i - 13
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- A product of five disjoint three-cycles. -/
@[expose] def c : Perm (Fin 17) where
  toFun := ![1, 12, 2, 7, 13, 9, 6, 10, 15, 16, 3, 4, 0, 11, 8, 14, 5]
  invFun := ![12, 0, 2, 10, 11, 16, 6, 3, 14, 5, 7, 13, 1, 4, 15, 8, 9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- A product of two disjoint seven-cycles. -/
@[expose] def d : Perm (Fin 17) where
  toFun := ![13, 6, 16, 3, 10, 0, 15, 12, 8, 5, 7, 2, 1, 11, 14, 4, 9]
  invFun := ![5, 12, 11, 3, 15, 9, 1, 10, 8, 16, 4, 13, 7, 0, 14, 6, 2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

end Letters

end TopologyByExample.TriangleGroups
