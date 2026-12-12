/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.Group.Int.Units
public import Mathlib.Data.ZMod.Basic

/-!
# Periodic operators on a finite cyclic group

The norm and the difference of the identity and rotation give the periodic resolution
for a finite cyclic group. Their right inverses on the previous kernel depend on a
marked coordinate and commute with rotation of the mark.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Finset

namespace TopologyByExample.AsphericalCW.Cyclic

/-- Integer-valued functions on the cyclic group. -/
abbrev V (p : ℕ) := ZMod p → ℤ

/-- Rotation of the cyclic coordinates by `k`. -/
@[expose] def rot {p : ℕ} (k : ZMod p) : V p →+ V p where
  toFun v i := v (i - k)
  map_zero' := rfl
  map_add' _ _ := rfl

variable {p : ℕ}

/-- The norm for `true` and the difference of the identity and unit rotation for `false`. -/
@[expose] def op (p : ℕ) [NeZero p] : Bool → V p →+ V p
  | true => {
      toFun v _ := ∑ i, v i
      map_zero' := by ext i; simp
      map_add' := by intro v w; ext i; exact sum_add_distrib }
  | false => AddMonoidHom.id _ - rot 1

private theorem rot_rot (k j : ZMod p) (v : V p) :
    rot k (rot j v) = rot (k + j) v := by
  funext i
  exact congrArg v (sub_sub i k j)

private def splitBase : Bool → V p →+ V p
  | true => {
      toFun v i := if i = 0 then v 0 else 0
      map_zero' := by ext i; simp
      map_add' := by intro v w; ext i; by_cases hi : i = 0 <;> simp [hi] }
  | false => {
      toFun v i := ∑ a ∈ range (i.val + 1), v (a : ZMod p)
      map_zero' := by ext i; simp
      map_add' := by intro v w; ext i; exact sum_add_distrib }

/-- A right inverse on the previous kernel, with the splitting based at coordinate `k`. -/
def split (b : Bool) (k : ZMod p) : V p →+ V p :=
  (rot k).comp ((splitBase b).comp (rot (-k)))

/-- Rotating the data and the mark rotates the chosen preimage. -/
theorem split_rot (b : Bool) (k j : ZMod p) (v : V p) :
    split b (k + j) (rot j v) = rot j (split b k v) := by
  have hneg : -(k + j) + j = -k := by
    rw [neg_add, add_assoc, neg_add_cancel, add_zero]
  simp only [split, AddMonoidHom.comp_apply, rot_rot, hneg, add_comm j k]

variable [NeZero p]

private theorem sum_rot (j : ZMod p) (v : V p) : ∑ i, rot j v i = ∑ i, v i := by
  let e : ZMod p ≃ ZMod p :=
    ⟨fun i ↦ i - j, fun i ↦ i + j, fun i ↦ sub_add_cancel i j, fun i ↦ add_sub_cancel_right i j⟩
  exact e.sum_comp v

/-- The periodic operators commute with rotation. -/
theorem op_rot (b : Bool) (j : ZMod p) (v : V p) :
    op p b (rot j v) = rot j (op p b v) := by
  funext i
  cases b
  · change v (i - j) - v (i - 1 - j) = v (i - j) - v (i - j - 1)
    rw [sub_right_comm i 1 j]
  · exact sum_rot j v

/-- Consecutive operators in the periodic resolution compose to zero. -/
theorem op_op (b : Bool) (v : V p) : op p (!b) (op p b v) = 0 := by
  funext i
  cases b
  · change (∑ j, (v j - rot 1 v j)) = 0
    rw [sum_sub_distrib, sum_rot, sub_self]
  · exact sub_self _

/-- The constant vector of ones belongs to the kernel of the difference operator. -/
theorem op_one : op p false (fun _ ↦ 1) = 0 := by
  funext i
  exact sub_self (1 : ℤ)

private theorem constant_of_rot_one (v : V p) (h : rot 1 v = v) (i : ZMod p) : v i = v 0 := by
  suffices hn : ∀ n : ℕ, v (n : ZMod p) = v 0 by
    simpa only [ZMod.natCast_zmod_val] using hn i.val
  intro n
  induction n with
  | zero => rw [Nat.cast_zero]
  | succ n ih =>
    have hn := congrFun h ((n : ZMod p) + 1)
    change v ((n : ZMod p) + 1 - 1) = v ((n : ZMod p) + 1) at hn
    rw [add_sub_cancel_right] at hn
    simpa only [Nat.cast_succ] using hn.symm.trans ih

private theorem sum_range_cast (v : V p) : ∑ a ∈ range p, v (a : ZMod p) = ∑ i, v i := by
  cases p with
  | zero => exact (NeZero.ne 0 rfl).elim
  | succ p =>
    rw [← Fin.sum_univ_eq_sum_range]
    apply sum_congr rfl
    intro i _
    exact congrArg v (Fin.cast_val_eq_self i)

private theorem val_sub_one_of_ne_zero (i : ZMod p) (hi : i ≠ 0) :
    (i - 1).val + 1 = i.val := by
  have hval : 0 < i.val := Nat.pos_of_ne_zero fun h ↦
    hi ((ZMod.val_injective p) (h.trans ZMod.val_zero.symm))
  have hp : p ≠ 1 := by
    have := i.val_lt
    omega
  rw [ZMod.val_sub (by rw [ZMod.val_one'' hp]; omega), ZMod.val_one'' hp]
  omega

private theorem op_splitBase (b : Bool) (v : V p) (h : op p (!b) v = 0) :
    op p b (splitBase b v) = v := by
  funext i
  cases b
  · have hsum : ∑ j, v j = 0 := congrFun h 0
    change (∑ a ∈ range (i.val + 1), v (a : ZMod p)) -
      (∑ a ∈ range ((i - 1).val + 1), v (a : ZMod p)) = v i
    by_cases hi : i = 0
    · subst i
      have hval : ((0 : ZMod p) - 1).val + 1 = p := by
        cases p with
        | zero => exact (NeZero.ne 0 rfl).elim
        | succ p => simp
      simp only [ZMod.val_zero, zero_add, sum_range_one, Nat.cast_zero, hval,
        sum_range_cast, hsum, sub_zero]
    · rw [val_sub_one_of_ne_zero i hi, sum_range_succ, add_sub_cancel_left,
        ZMod.natCast_zmod_val]
  · have hrot : rot 1 v = v := by
      funext j
      have hj : v j - rot 1 v j = 0 := congrFun h j
      exact (sub_eq_zero.mp hj).symm
    change (∑ j : ZMod p, if j = 0 then v 0 else 0) = v i
    rw [Finset.sum_ite_eq' _ _ _]
    simp [constant_of_rot_one v hrot i]

/-- The marked splitting is a right inverse of the operator on the previous kernel. -/
theorem op_split (b : Bool) (k : ZMod p) (v : V p) (h : op p (!b) v = 0) :
    op p b (split b k v) = v := by
  have hv : op p (!b) (rot (-k) v) = 0 := by rw [op_rot, h, map_zero]
  rw [split, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, op_rot,
    op_splitBase b _ hv, rot_rot, add_neg_cancel]
  funext i
  change v (i - 0) = v i
  rw [sub_zero]

/-- No unit-rotation invariant integer vector has norm equal to the constant one vector. -/
theorem norm_ne_one (hp : 1 < p) (v : V p) (h : rot 1 v = v) :
    op p true v ≠ (fun _ ↦ 1) := by
  intro hv
  have hsum : (∑ i, v i) = 1 := congrFun hv 0
  simp only [constant_of_rot_one v h, sum_const, card_univ, ZMod.card, nsmul_eq_mul] at hsum
  rcases Int.mul_eq_one_iff_eq_one_or_neg_one.mp hsum with ⟨hp', _⟩ | ⟨hp', _⟩ <;> omega

end TopologyByExample.AsphericalCW.Cyclic
