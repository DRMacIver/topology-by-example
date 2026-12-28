/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Tagged
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

/-!
# Room for finitely many independent digits

At place `q` reserve `q+2` digits of the same base. One records an initial segment of a
real. The other `q+1` let us satisfy the obligations of several earlier stages at once.
Their product leaves enough choices to avoid the first `q+1` small slaloms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open CreatureQSet MeasuredQSet PartitionTight Filter

/-- The base for the digits at this place. -/
def radix (q : ℕ) : ℕ := 2 ^ (Num.k q / 4 / (q + 2))

/-- A set this small misses at least one digit, even after projecting to every slot. -/
def capacity (q : ℕ) : ℕ := (radix q - 1) / (q + 1)

theorem primrec_radix : Primrec radix :=
  Num.primrec_two_pow (Primrec.nat_div.comp (Primrec.nat_div.comp Num.primrec_k' (.const 4))
    (Primrec.succ.comp .succ))

theorem primrec_capacity : Primrec capacity :=
  Primrec.nat_div.comp (Primrec.nat_sub.comp primrec_radix (.const 1)) .succ

theorem radix_pos (q : ℕ) : 0 < radix q := Nat.two_pow_pos _

theorem capacity_lt (q : ℕ) : (q + 1) * capacity q < radix q := by
  rw [mul_comm]
  exact (Nat.div_mul_le_self _ _).trans_lt (Nat.sub_lt (radix_pos q) one_pos)

theorem narrow_succ : Narrow fun q ↦ q + 1 :=
  (narrow_two_pow 1).mono (.of_forall fun q ↦ by
    rw [pow_one]
    exact le_trans (by omega : q + 1 ≤ q + 2) Nat.lt_two_pow_self.le)

/-- The digit alphabet grows faster than every narrow bound. -/
theorem eventually_le_radix {f : ℕ → ℕ} (hf : Narrow f) :
    ∀ᶠ q in atTop, f q ≤ radix q := by
  filter_upwards [((narrow_two_pow 0).mul hf).eventually_pow_le 1] with q hq
  rw [pow_zero, pow_one, pow_one] at hq
  by_contra! h
  have h1 : 2 ^ (Num.k q / 4 / (q + 2) + 1) < 2 * f q := by
    rw [pow_succ']
    exact Nat.mul_lt_mul_of_pos_left h two_pos
  have h2 := (Nat.pow_lt_pow_left h1 (by omega : q + 2 ≠ 0)).trans_le hq
  rw [← pow_mul] at h2
  have h3 : Num.k q / 4 < (Num.k q / 4 / (q + 2) + 1) * (q + 2) :=
    (Nat.div_lt_iff_lt_mul (show 0 < q + 2 by omega)).mp (Nat.lt_succ_self _)
  exact not_lt.mpr (Nat.pow_le_pow_right two_pos h3.le) h2

/-- The capacity eventually dominates every narrow width. -/
theorem eventually_le_capacity {f : ℕ → ℕ} (hf : Narrow f) :
    ∀ᶠ q in atTop, f q ≤ capacity q := by
  filter_upwards [eventually_le_radix ((hf.mul narrow_succ).add (narrow_two_pow 0))] with q hq
  rw [capacity, Nat.le_div_iff_mul_le (by omega)]
  rw [pow_zero, pow_one] at hq
  omega

theorem volume_le (q : ℕ) : radix q ^ (q + 2) ≤ Num.s' q := by
  rw [radix, ← pow_mul]
  exact Nat.pow_le_pow_right two_pos (Nat.div_mul_le_self _ _)

private theorem succ_lt (q : ℕ) : q + 1 < Num.s' q := by
  have hw : 2 ≤ Num.W q := by
    have hp : 0 < ∏ i ∈ Finset.range (q + 1), Num.N i :=
      Finset.prod_pos fun i _ ↦ Num.N_pos i
    exact ((Nat.le_mul_of_pos_right _ (Num.one_le_m q)).trans
      (Nat.le_mul_of_pos_left _ hp)).trans (Nat.le_mul_of_pos_right _ (Nat.succ_pos q))
  exact lt_of_lt_of_le (by
    simpa using Nat.mul_lt_mul_of_pos_left (by omega : 1 < Num.W q) (Nat.succ_pos q))
    (Num.mul_W_le q)

/-- All tags fit in the original alphabet. -/
theorem tag_bound (q : ℕ) : (q + 1) * radix q ≤ Num.P q := by
  have h : radix q ≤ Num.s' q := (Nat.le_self_pow (by omega) _).trans (volume_le q)
  rw [← Num.s'_pow]
  exact (Nat.mul_le_mul (Num.lt_s' q) h).trans (by
    rw [← sq]
    exact Nat.pow_le_pow_right (by have := succ_lt q; omega) (by decide))

/-- After fixing all the digits there are still more than `(q+1) * s(q)` choices. -/
theorem room (q : ℕ) :
    ((q + 1) * Num.s q + 1) * radix q ^ (q + 2) ≤ Num.P q := by
  have h : (q + 1) * Num.s q + 1 ≤ Num.s' q * Num.s q :=
    Nat.mul_lt_mul_of_pos_right (succ_lt q) (Nat.two_pow_pos _)
  refine (Nat.mul_le_mul h (volume_le q)).trans_eq ?_
  rw [← Num.s'_mul, ← Num.s'_pow]
  simp [pow_succ, mul_assoc]

end TopologyByExample.Forcing.MeasuredModel.Slots
