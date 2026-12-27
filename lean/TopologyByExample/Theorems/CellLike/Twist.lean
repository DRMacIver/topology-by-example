/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Four
import Mathlib.Algebra.BigOperators.Fin

/-!
# The tensor diagonal

In the term with a j-th higher diagonal in the first column, interchange
the arguments in the second column j times. The resulting mixed terms
cancel in neighboring summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

namespace Cartan

variable {X : SSet.{0}}

/-- The operation in the second column with the required parity twist. -/
def twist : ℕ → ℕ → Binary
  | 0, k => aw.diagonal k
  | j + 1, k => (twist j k).swap

theorem ev_twist_succ (j k : ℕ) (b e : Co X) :
    (twist (j + 1) k).ev b e = (twist j k).ev e b := rfl

theorem ev_twist_self (j k : ℕ) (b : Co X) : (twist j k).ev b b = cupI k b b := by
  induction j with
  | zero => rfl
  | succ j ih => rw [ev_twist_succ, ih]

theorem boundary_twist_swap (j k : ℕ) (b e : Co X) :
    (twist (j + 1) k).boundary.ev b e = (twist j k).boundary.ev e b :=
  (twist j k).bin_swap_boundary e b

theorem boundary_start (a c : Co X) : (aw.diagonal 0).boundary.ev a c = 0 :=
  (Op.closed_iff _).mp closed_aw a c

theorem boundary_step (j : ℕ) (a c : Co X) :
    (aw.diagonal (j + 1)).boundary.ev a c = cupI j a c + cupI j c a :=
  (aw.diagonal_coherent closed_aw).step j a c

theorem boundary_twist_zero (j : ℕ) (b e : Co X) : (twist j 0).boundary.ev b e = 0 := by
  induction j generalizing b e with
  | zero => exact boundary_start _ _
  | succ j ih => rw [boundary_twist_swap, ih]

theorem boundary_twist_succ (j k : ℕ) (b e : Co X) :
    (twist j (k + 1)).boundary.ev b e = (twist j k).ev b e + (twist j k).ev e b := by
  induction j generalizing b e with
  | zero => exact boundary_step _ _ _
  | succ j ih => rw [boundary_twist_swap, ih, ev_twist_succ, ev_twist_succ]

/-- One term of the tensor diagonal. -/
def term (j k : ℕ) : Op quad := (aw.diagonal j).after (twist j k)

/-- First contribution to the boundary. -/
def left (j k : ℕ) (a b c e : Co X) := cup ((aw.diagonal j).boundary.ev a c) ((twist j k).ev b e)

/-- Second contribution to the boundary. -/
def right (j k : ℕ) (a b c e : Co X) := cup (cupI j a c) ((twist j k).boundary.ev b e)

theorem term_four (j k : ℕ) (a b c e : Co X) :
    (term j k).four a b c e = cup (cupI j a c) ((twist j k).ev b e) := rfl

theorem term_boundary (j k : ℕ) (a b c e : Co X) :
    (term j k).boundary.four a b c e = left j k a b c e + right j k a b c e :=
  Op.four_after_boundary _ _ _ _ _ _

theorem left_zero (k : ℕ) (a b c e : Co X) : left 0 k a b c e = 0 := by
  rw [left, boundary_start, map_zero, LinearMap.zero_apply]

theorem right_zero (j : ℕ) (a b c e : Co X) : right j 0 a b c e = 0 := by
  rw [right, boundary_twist_zero, map_zero]

theorem adjacent (j k : ℕ) (a b c e : Co X) :
    left (j + 1) k a b c e + right j (k + 1) a b c e =
      (term j k).four a b c e + (term j k).four c e a b := by
  rw [left, right, boundary_step, boundary_twist_succ, ev_twist_succ, term_four, term_four,
    map_add, LinearMap.add_apply, map_add, add_comm (cup (cupI j a c) ((twist j k).ev e b)),
    add_assoc, add_comm _ (cup (cupI j a c) ((twist j k).ev e b)), cancel_left, add_comm]

/-- Sum of all terms of the tensor diagonal. -/
def tensor (n : ℕ) : Op quad := Op.sum fun j : Fin (n + 1) ↦ term j.val (n - j.val)

theorem tensor_start (a b c e : Co X) : (tensor 0).boundary.four a b c e = 0 := by
  rw [tensor, Op.sum_boundary_four]
  simp [term_boundary, left_zero, right_zero]

theorem tensor_step (n : ℕ) (a b c e : Co X) :
    (tensor (n + 1)).boundary.four a b c e = (tensor n).four a b c e + (tensor n).four c e a b := by
  simp only [tensor, Op.sum_boundary_four, term_boundary, Op.sum_four, Finset.sum_add_distrib]
  rw [Fin.sum_univ_succ, Fin.sum_univ_castSucc (fun j : Fin (n + 2) ↦
    right j.val (n + 1 - j.val) a b c e), Fin.val_zero, left_zero, zero_add, Fin.val_last,
    Nat.sub_self, right_zero, add_zero, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [Fin.val_succ, Fin.val_castSucc, Nat.succ_sub_succ_eq_sub,
    show n + 1 - j.val = n - j.val + 1 by omega, adjacent]

end Cartan

end TopologyByExample.CellLike
