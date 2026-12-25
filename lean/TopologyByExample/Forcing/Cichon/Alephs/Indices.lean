/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Index

/-!
# Finite aleph indices in Cichoń’s diagram

Label each of the ten positions by a positive integer n to request
the value ℵₙ. The first label must be 1. Given just a pattern, use
one successor for each strict gap. Other spacings are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Thinning

/-- A prescribed sequence of finite aleph indices, starting at 1. -/
structure Indices where
  /-- ℵ₁, eight free characteristics, and the continuum in increasing order. -/
  label : Fin 10 → ℕ
  /-- Position zero is reserved for ℵ₁. -/
  first : label 0 = 1
  /-- Each requested comparison is a tie or an increase. -/
  mono : Monotone label

namespace Indices

variable (r : Indices)

/-- The index of the continuum controls the possible inclusions. -/
def last : ℕ := r.label 9

theorem positive (i : Fin 10) : 1 ≤ r.label i :=
  r.first ▸ r.mono (show 0 ≤ i from Fin.zero_le _)

theorem le_last (i : Fin 10) : r.label i ≤ r.last :=
  r.mono (show i ≤ 9 by omega)

theorem all_one (h : r.last = 1) (i : Fin 10) : r.label i = 1 :=
  le_antisymm ((r.le_last i).trans h.le) (r.positive i)

/-- The strictness pattern of a sequence of aleph indices. -/
def pattern : Pattern 4 := fun i => decide (r.label i.castSucc < r.label i.succ)

theorem pattern_iff (i : Fin 9) :
    r.pattern i = true ↔ r.label i.castSucc < r.label i.succ := decide_eq_true_iff

theorem last_eq_one_iff : r.last = 1 ↔ r.pattern = ⊥ := by
  constructor
  · intro h
    funext i
    exact Bool.eq_false_iff.mpr fun he =>
      (r.pattern_iff i).mp he |>.ne ((r.all_one h _).trans (r.all_one h _).symm)
  intro h
  have he (i : Fin 10) : r.label i = 1 := by
    induction i using Fin.induction with
    | zero => exact r.first
    | succ i ih =>
      have hl : ¬ r.label i.castSucc < r.label i.succ := by
        rw [← r.pattern_iff, h]
        exact Bool.false_ne_true
      exact (le_antisymm (not_lt.mp hl) (r.mono Fin.castSucc_lt_succ.le)).trans ih
  exact he 9

variable (e : Pattern 4)

theorem index_mono : Monotone (Pattern.index e) := by
  apply monotone_nat_of_le_succ
  intro k
  rw [Pattern.index]
  split
  · split <;> omega
  · exact le_rfl

/-- The least indices giving the required pattern. -/
def consecutive : Indices where
  label i := Pattern.index e i.val
  first := rfl
  mono _ _ h := index_mono e h

theorem pattern_consecutive : (consecutive e).pattern = e := by
  funext i
  change decide (Pattern.index e i.val < Pattern.index e (i.val + 1)) = e i
  rw [Pattern.index, dite_eq_left i.isLt]
  cases e i <;> simp

theorem consecutive_le {e : Pattern 4} (h : r.pattern = e) (i : Fin 10) :
    (consecutive e).label i ≤ r.label i := by
  induction i using Fin.induction with
  | zero => rw [first, first]
  | succ i ih =>
    change Pattern.index e (i.val + 1) ≤ _
    rw [Pattern.index, dite_eq_left i.isLt]
    by_cases hi : e i = true
    · rw [ite_eq_left hi]
      exact ih.trans_lt ((r.pattern_iff i).mp (h.symm ▸ hi))
    rw [ite_eq_right hi]
    exact ih.trans (r.mono Fin.castSucc_lt_succ.le)

theorem consecutive_mono {e f : Pattern 4} (h : e ≤ f) (i : ℕ) :
    Pattern.index e i ≤ Pattern.index f i := by
  induction i with
  | zero => exact le_rfl
  | succ k ih =>
    rw [Pattern.index, Pattern.index]
    split
    · rename_i hk
      split
      next he =>
        have hf : f ⟨k, hk⟩ = true := top_unique (he.ge.trans (h _))
        rw [ite_eq_left hf]
        exact Nat.succ_le_succ ih
      split
      · exact ih.trans (Nat.le_succ _)
      · exact ih
    · exact ih

end Indices

end TopologyByExample.Forcing.Cichon
