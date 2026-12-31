/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Incidence
public import TopologyByExample.Theorems.TriangleGroups.Dual.Potential
import Mathlib.Tactic.Abel

/-!
# Orienting the dual graph by chamber parity

Negating the weights on odd chambers converts the incidence sum
around a vertex into the dihedral cycle relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Finset Equiv

variable {t : Signature} {A : Type*} [AddCommGroup A]

/-- Chamber parity as an integer scalar. -/
def sign (w : t.W) : ℤ := t.parity w

@[simp] theorem sign_even (d : t.D) : sign d.val = 1 := by
  rw [sign, parity_even]; rfl

@[simp] theorem sign_step (w : t.W) (i : Fin 3) : sign (w * t.s i) = -sign w := by
  simp [sign]

@[simp] theorem sign_translate (d : t.D) (w : t.W) : sign (d.val * w) = sign w := by
  simp [sign, parity_even]

theorem sign_square (w : t.W) : sign w * sign w = 1 := by
  rcases Int.units_eq_one_or (t.parity w) with h | h <;> simp [sign, h]

/-- The oriented dual weight of a function on edges. -/
def signed (F : Edge t → A) : Weight t A where
  val w i := sign w • F (edge w i)
  rev w i := by rw [edge_step, sign_step, neg_smul]

private theorem signed_turn (F : Edge t → A) (i : Fin 3) (d : t.D) (a : A) :
    (signed F).turn i (d.val, a) = ((d * t.rot i).val,
      a - F (edge d.val (i + 1)) + F (edge (d * t.rot i).val (i + 2))) := by
  have edge' : edge (d * t.rot i).val (i + 2) = edge (d.val * t.s (i + 1)) (i + 2) := by
    rw [Subgroup.coe_mul]
    change edge (d.val * (t.s (i + 1) * t.s (i + 2))) _ = _
    rw [← mul_assoc, edge_step]
  rw [Weight.turn_apply, edge', Subgroup.coe_mul]
  simp only [signed, sign_even, one_smul, sign_step, neg_smul, sub_neg_eq_add]

theorem signed_closed (F : Edge t → A)
    (h : ∀ (d : t.D) (i : Fin 3), ∑ k ∈ range (t.n i),
      (F (edge (around d i k).val (i + 1)) - F (edge (around d i k).val (i + 2))) = 0) :
    (signed F).Closed := by
  intro i d a
  let b (m : ℕ) := F (edge (around d i m).val (i + 2))
  let c (m : ℕ) := F (edge (around d i m).val (i + 1))
  have step (m : ℕ) : around d i (m + 1) = around d i m * t.rot i := by
    rw [around, around, pow_succ, mul_assoc]
  have pow (m : ℕ) : ((signed F).turn i ^ m) (d.val, a) =
      ((around d i m).val, a - (∑ k ∈ range m, (c k - b k)) + b m - b 0) := by
    induction m with
    | zero => simp [around]
    | succ m ih =>
      rw [pow_succ', Perm.mul_apply, ih, signed_turn, ← step, sum_range_succ]
      change (_, _ - c m + b (m + 1)) = _
      congr 1
      abel
  have close : around d i (t.n i) = d := by rw [around, t.rot_pow, mul_one]
  have h₀ : around d i 0 = d := by simp [around]
  have e : (∑ k ∈ range (t.n i), (c k - b k)) = 0 := h d i
  rw [pow, e, close, sub_zero]
  simp only [b, h₀, close, add_sub_cancel_right]

end TopologyByExample.TriangleGroups.Dual
