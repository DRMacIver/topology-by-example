/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Schreier
public import Mathlib.Algebra.BigOperators.Fin

/-!
# Circulations on the graph of rows

Each matched pair of sheets forms an edge between two rows.
The first rotation assigns opposite values to its two directions.
The third rotation has zero label, so the sum of outgoing values
in every row is zero by the order of the second rotation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function Fin.CommRing

namespace TopologyByExample.TriangleGroups.Marked

open Signature

variable {A : Type*} [AddCommGroup A]

theorem sum_anti (u : Sheet → A) (h : ∀ s, u (left s) = -u s) :
    ∑ s, u s = u 0 := by
  let v (s : Sheet) := if s < left s then u s else 0
  have he (s : Sheet) : u s = v s - v (left s) + if s = 0 then u 0 else 0 := by
    by_cases hs : s = 0
    · subst s
      rw [(left_fixed 0).mpr rfl]
      simp
    have hn : left s ≠ s := mt (left_fixed _).mp hs
    rcases lt_or_gt_of_ne hn with hl | hl
    · simp [v, left_twice, hl, not_lt_of_ge hl.le, hs, h]
    simp [v, left_twice, hl, not_lt_of_ge hl.le, hs]
  calc
    _ = ∑ s, (v s - v (left s) + if s = 0 then u 0 else 0) := Finset.sum_congr rfl fun s _ ↦ he s
    _ = _ := by rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Equiv.sum_comp]; simp

theorem sum_row (u : Sheet → A) (s : Sheet) :
    ∑ k ∈ Finset.range 17, u ((right ^ k) s) = ∑ j, u (entry (row s) j) := by
  rw [← Fin.sum_univ_eq_sum_range]
  have he (j : Fin 17) : (j.val : Fin 17) = j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  simp only [right_pow, he]
  exact Equiv.sum_comp (Equiv.addLeft (col s)) (fun i ↦ u (entry (row s) i))

/-- A circulation with coefficients in an abelian group. -/
structure Flow (A : Type*) [AddCommGroup A] where
  /-- Outgoing label at one sheet. -/
  val : Sheet → A
  /-- The unmatched sheet carries no flow. -/
  zero : val 0 = 0
  /-- Matched ends carry opposite values. -/
  anti : ∀ s, val (left s) = -val s
  /-- The row sums vanish. -/
  balance : ∀ i, ∑ j, val (entry i j) = 0

namespace Labels

theorem right_power (l : Labels A) (k : ℕ) (s : Sheet) :
    l.val (first.rot 1 ^ k) s =
      ∑ j ∈ Finset.range k, l.val (first.rot 1) ((right ^ j) s) := by
  induction k with
  | zero => simp [l.one]
  | succ k ih =>
    rw [pow_succ', l.mul, map_pow, sheets_right, ih, Finset.sum_range_succ, add_comm]

theorem row_zero (l : Labels A) (i : Fin 13) : ∑ j, l.val (first.rot 1) (entry i j) = 0 := by
  have h := l.right_power 17 (entry i 0)
  rw [show first.rot 1 ^ 17 = 1 from first.rot_pow 1, l.one, sum_row, row_entry] at h
  exact h.symm

theorem left_opposite (l : Labels A) (s : Sheet) :
    l.val (first.rot 0) (left s) = -l.val (first.rot 0) s := by
  have h := l.mul (first.rot 0) (first.rot 0) s
  rw [← pow_two, show first.rot 0 ^ 2 = 1 from first.rot_pow 0, l.one, sheets_left] at h
  exact eq_neg_of_add_eq_zero_left h.symm

theorem left_zero (l : Labels A) : l.val (first.rot 0) 0 = 0 :=
  (sum_anti _ l.left_opposite).symm.trans (l.sum_zero _)

variable (f : H →* Multiplicative A)

theorem firstTurn_zero : f firstTurn = 1 := by
  apply Multiplicative.toAdd.injective
  rw [← close_first]
  exact (extend f).left_zero

/-- The circulation obtained from a character. -/
def flow : Flow A where
  val := (extend f).val (first.rot 0)
  zero := (extend f).left_zero
  anti := (extend f).left_opposite
  balance i := by
    have h := (extend f).row_zero i
    simp only [extend_right, right_apply, row_entry, col_entry, Finset.sum_neg_distrib, neg_eq_zero]
      at h
    exact (Equiv.sum_comp (Equiv.addRight (1 : Fin 17))
      (fun j ↦ (extend f).val (first.rot 0) (entry i j))).symm.trans h

end Labels

end TopologyByExample.TriangleGroups.Marked
