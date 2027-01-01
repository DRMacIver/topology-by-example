/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
import Mathlib.Tactic.Positivity

/-!
# Arithmetic on finite lists of intervals

An atom `(k,j)` names an interval of length `1/(k+1)`. Charging for each
occurrence gives a bound on the measure of a union that is easy to test
arithmetically, even with different denominators in a single list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals.Events

open Filter Forcing.PartitionTight

/-- A finite list of interval indices. -/
abbrev Code := List (ℕ × ℕ)

/-- The total length of the intervals, including repetitions. -/
noncomputable def cost (e : Code) : ℝ := (e.map fun p ↦ (p.1 + 1 : ℝ)⁻¹).sum

/-- Test a cost against a reciprocal bound by clearing the denominator. -/
def Cheap (q : ℕ) (e : Code) : Prop := cost e * q ≤ 1

/-- The graph relation, with the two arguments paired. -/
def Graph {α : Type} (f : ℕ → α) (p : ℕ × α) : Prop := f p.1 = p.2

/-- A sequence of events coded in the family, of cost tending to zero. -/
structure Shrinking (D : Set (Set ℕ)) (u : ℕ → Code) : Prop where
  /-- The old code for the sequence. -/
  old : Ar D (Graph u)
  /-- Every reciprocal bound holds on a tail. -/
  small : ∀ q, ∀ᶠ n in atTop, Cheap q (u n)

/-- Costs are nonnegative. -/
theorem cost_nonneg (e : Code) : 0 ≤ cost e := by
  induction e with
  | nil => exact le_refl 0
  | cons x e ih => exact add_nonneg (by positivity : 0 ≤ (x.1 + 1 : ℝ)⁻¹) ih

/-- Decreasing the multiplier weakens the test. -/
theorem Cheap.mono {p q : ℕ} {e : Code} (h : Cheap q e) (hp : p ≤ q) : Cheap p e :=
  (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hp) (cost_nonneg e)).trans h

/-- The empty list costs nothing. -/
theorem cheap_nil (q : ℕ) : Cheap q [] := by
  rw [Cheap, show cost [] = 0 from rfl, zero_mul]
  exact zero_le_one

/-- Store the cost as an unreduced fraction. -/
private def fraction (e : Code) : ℕ × ℕ :=
  e.foldr (fun x a ↦ (a.2 + (x.1 + 1) * a.1, (x.1 + 1) * a.2)) (0, 1)

private theorem primrec_fraction : Primrec fraction := by
  refine Primrec.list_foldr (h := fun (_ : Code) (p : (ℕ × ℕ) × ℕ × ℕ) ↦
    (p.2.2 + (p.1.1 + 1) * p.2.1, (p.1.1 + 1) * p.2.2)) .id (.const (0, 1)) ?_
  unfold Primrec₂
  have a := Primrec.fst.comp (Primrec.fst.comp
    (Primrec.snd (α := Code) (β := (ℕ × ℕ) × ℕ × ℕ)))
  have b := Primrec.snd.comp (Primrec.snd (α := Code) (β := (ℕ × ℕ) × ℕ × ℕ))
  exact (Primrec.nat_add.comp (Primrec.snd.comp b)
    (Primrec.nat_mul.comp (Primrec.succ.comp a) (Primrec.fst.comp b))).pair
      (Primrec.nat_mul.comp (Primrec.succ.comp a) (Primrec.snd.comp b))

private theorem fraction_spec (e : Code) :
    0 < (fraction e).2 ∧ cost e * (fraction e).2 = (fraction e).1 := by
  induction e with
  | nil =>
    change 0 < 1 ∧ (0 : ℝ) * ↑(1 : ℕ) = ↑(0 : ℕ)
    rw [zero_mul, Nat.cast_zero]
    exact ⟨Nat.zero_lt_one, rfl⟩
  | cons x e ih =>
    refine ⟨Nat.mul_pos (Nat.succ_pos _) ih.1, ?_⟩
    change ((x.1 + 1 : ℝ)⁻¹ + cost e) * ↑((x.1 + 1) * (fraction e).2) =
      ↑((fraction e).2 + (x.1 + 1) * (fraction e).1)
    rw [Nat.cast_mul, Nat.cast_succ, Nat.cast_add, Nat.cast_mul, Nat.cast_succ, ← ih.2,
      add_mul, ← mul_assoc, inv_mul_cancel₀ (by positivity), one_mul, mul_left_comm]

/-- Cheapness of a code is an arithmetic relation on the bound and the code. -/
theorem ar_cheap {D : Set (Set ℕ)} (h : ArithClosed D) :
    Ar D fun p : ℕ × Code ↦ Cheap p.1 p.2 := by
  have ha : Ar D fun p : ℕ × Code ↦ (fraction p.2).1 * p.1 ≤ (fraction p.2).2 := by
    arith h [primrec_fraction, Primrec.nat_mul]
  refine ha.of_iff fun ⟨q, e⟩ ↦ ?_
  have hp : (0 : ℝ) < (fraction e).2 := Nat.cast_pos.mpr (fraction_spec e).1
  change (fraction e).1 * q ≤ (fraction e).2 ↔ cost e * q ≤ 1
  rw [← mul_le_mul_iff_left₀ hp, one_mul, mul_right_comm, (fraction_spec e).2]
  exact_mod_cast Iff.rfl

private theorem exists_merge (S : Finset ℕ) (f : ℕ → Code) (q : ℕ) :
    ∃ e : Code, cost e * q ≤ S.card ∧ ∀ r ∈ S, Cheap q (f r) → f r ⊆ e := by
  induction S using Finset.induction_on with
  | empty =>
    refine ⟨[], ?_, fun r hr ↦ (Finset.notMem_empty r hr).elim⟩
    rw [show cost [] = 0 from rfl, zero_mul, Finset.card_empty, Nat.cast_zero]
  | @insert r S hr ih =>
    obtain ⟨e, hcost, he⟩ := ih
    rw [Finset.card_insert_of_notMem hr, Nat.cast_succ]
    by_cases h : Cheap q (f r)
    · refine ⟨e ++ f r, ?_, fun i hi hi' x hx ↦ ?_⟩
      · rw [cost, List.map_append, List.sum_append, add_mul]
        exact add_le_add hcost h
      · rcases Finset.mem_insert.mp hi with rfl | hm
        · exact List.mem_append_right _ hx
        · exact List.mem_append_left _ (he i hm hi' hx)
    · refine ⟨e, hcost.trans (le_add_of_nonneg_right zero_le_one), fun i hi hi' ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hm
      · exact (h hi').elim
      · exact he i hm hi'

/-- Among at most `q` candidates, keep all those cheap at `q²`.
Their concatenation is cheap at `q`. -/
theorem merge {q : ℕ} (hq : 0 < q) {S : Finset ℕ} (hS : S.card ≤ q) (f : ℕ → Code) :
    ∃ e : Code, Cheap q e ∧ ∀ r ∈ S, Cheap (q * q) (f r) → f r ⊆ e := by
  obtain ⟨e, hc, he⟩ := exists_merge S f (q * q)
  refine ⟨e, ?_, he⟩
  rw [Cheap, ← mul_le_mul_iff_left₀ (Nat.cast_pos (α := ℝ) |>.mpr hq), one_mul, mul_assoc,
    ← Nat.cast_mul]
  exact hc.trans (Nat.cast_le.mpr hS)

end TopologyByExample.Alpha.Transversal.DirectedIdeals.Events
