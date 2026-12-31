/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Flow
import Mathlib.Tactic.Abel

/-!
# From a circulation to an action on labelled sheets

An edge crossing adds its outgoing value, while a turn along a
row subtracts the value at the new sheet. The combination leaves
the additive coordinate unchanged, so all three triangle relations
hold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv

namespace TopologyByExample.TriangleGroups.Marked.Flow

open Signature

variable {A : Type*} [AddCommGroup A] (u : Flow A)

/-- Cross one matched edge. -/
def cross : Perm (Sheet × A) where
  toFun z := (left z.1, u.val z.1 + z.2)
  invFun z := (left z.1, u.val z.1 + z.2)
  left_inv z := Prod.ext (left_twice _) (by simp [u.anti])
  right_inv z := Prod.ext (left_twice _) (by simp [u.anti])

/-- Turn to the next column. -/
def along : Perm (Sheet × A) where
  toFun z := (right z.1, -u.val (right z.1) + z.2)
  invFun z := (right.symm z.1, u.val z.1 + z.2)
  left_inv z := Prod.ext (right.symm_apply_apply _) (by simp)
  right_inv z := Prod.ext (right.apply_symm_apply _) (by simp)

theorem cross_sq : u.cross ^ 2 = 1 := by
  rw [pow_two]
  exact Equiv.ext u.cross.left_inv

theorem along_pow (k : ℕ) (s : Sheet) (z : A) :
    (u.along ^ k) (s, z) =
      ((right ^ k) s, -(∑ j ∈ Finset.range k, u.val ((right ^ j) (right s))) + z) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Perm.mul_apply, ih, Finset.sum_range_succ]
    change (right ((right ^ k) s), -u.val (right ((right ^ k) s)) + _) = _
    rw [← Perm.mul_apply, ← pow_succ', pow_succ right, Perm.mul_apply]
    congr 1
    abel_nf

theorem along_order : u.along ^ 17 = 1 := by
  apply Equiv.ext
  rintro ⟨s, z⟩
  rw [along_pow, right_order, sum_row, u.balance, neg_zero, zero_add]
  rfl

theorem both_pow (k : ℕ) (s : Sheet) (z : A) :
    ((u.cross * u.along) ^ k) (s, z) = (((left * right) ^ k) s, z) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', pow_succ', Perm.mul_apply, ih, Perm.mul_apply]
    exact Prod.ext rfl (add_neg_cancel_left _ _)

theorem both_order : (u.cross * u.along) ^ 55 = 1 := by
  apply Equiv.ext
  rintro ⟨s, z⟩
  rw [both_pow, product_order]
  rfl

theorem lifted : ∃ f : first.D →* Perm (Sheet × A),
    f (first.rot 0) = u.cross ∧ f (first.rot 1) = u.along :=
  first.exists_hom _ _ u.cross_sq u.along_order u.both_order

end TopologyByExample.TriangleGroups.Marked.Flow
