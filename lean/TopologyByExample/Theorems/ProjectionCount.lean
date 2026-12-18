/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Positivity

/-!
# Counting truth tables by residue classes

Pack a Boolean predicate on naturals into one natural number. Group the set bits by their
positions modulo 32. Reduction modulo $2^{32}-1$ then counts all bits in a group at once.
This lets the kernel check a table with millions of rows by arithmetic on 32 integers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Finset

namespace TopologyByExample.IndependentProjection.Table

/-- Repeat a block of width $s$ a total of $2^k$ times. -/
def tile (s x : ℕ) : ℕ → ℕ
  | 0 => x
  | k + 1 =>
    let y := tile s x k
    y ||| (y <<< (s * 2 ^ k))

/-- The bits in a tiled block repeat periodically up to its total width. -/
theorem bit_tile {s x : ℕ} (hx : ∀ j ≥ s, x.testBit j = false) (k j : ℕ) :
    (tile s x k).testBit j = true ↔ j < s * 2 ^ k ∧ x.testBit (j % s) = true := by
  induction k generalizing j with
  | zero =>
    by_cases h : j < s
    · simp [tile, h, Nat.mod_eq_of_lt h]
    · simp [tile, h, hx j (by omega)]
  | succ k ih =>
    simp only [tile, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true,
      decide_eq_true_eq, ih]
    rw [pow_succ, ← mul_assoc]
    by_cases h : j < s * 2 ^ k
    · simp [h, show ¬j ≥ s * 2 ^ k by omega, show j < s * 2 ^ k * 2 by omega]
    · have he : (j - s * 2 ^ k) % s = j % s := by
        have a := Nat.add_mul_mod_self_left (j - s * 2 ^ k) s (2 ^ k)
        rw [Nat.sub_add_cancel (by omega)] at a
        exact a.symm
      rw [he]
      simp [h, show j ≥ s * 2 ^ k by omega,
        show j - s * 2 ^ k < s * 2 ^ k ↔ j < s * 2 ^ k * 2 by omega]

/-- A truth table with all $2^n$ entries set. -/
def full (n : ℕ) : ℕ := (1 <<< (2 ^ n)) - 1

/-- The truth table of bit $i$ on the first $2^n$ inputs, for $i<n$. -/
def column (n i : ℕ) : ℕ :=
  tile (2 ^ (i + 1)) (full i <<< (2 ^ i)) (n - (i + 1))

/-- Decoding the constant true table. -/
theorem bit_full (n j : ℕ) : (full n).testBit j = decide (j < 2 ^ n) := by
  simp [full, Nat.shiftLeft_eq]

/-- Decoding a column gives the corresponding input bit. -/
theorem bit_column {n i : ℕ} (hi : i < n) (j : ℕ) :
    (column n i).testBit j = true ↔ j < 2 ^ n ∧ j.testBit i = true := by
  have hb : ∀ l ≥ 2 ^ (i + 1), (full i <<< (2 ^ i)).testBit l = false := by
    intro l hl
    rw [pow_succ] at hl
    simp [Nat.testBit_shiftLeft, bit_full, show ¬ l - 2 ^ i < 2 ^ i by omega]
  rw [column, bit_tile hb, ← pow_add, Nat.add_sub_of_le hi, Nat.testBit_shiftLeft, bit_full,
    Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq]
  have h := Nat.mod_lt j (show 0 < 2 ^ (i + 1) by positivity)
  have hbit : (j % 2 ^ (i + 1)).testBit i = j.testBit i := by
    simp [Nat.testBit_mod_two_pow]
  rw [← hbit]
  by_cases a : j % 2 ^ (i + 1) ≥ 2 ^ i
  · have b := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt a h
    rw [pow_succ] at *
    simp [a, b, show j % (2 ^ i * 2) - 2 ^ i < 2 ^ i by omega]
  · simp [a, Nat.testBit_lt_two_pow (show j % 2 ^ (i + 1) < 2 ^ i by omega)]

/-- A mask selecting the positions congruent to a given residue modulo 32. -/
def stripe (k r : ℕ) : ℕ := tile 32 (2 ^ r) k

private theorem bit_stripe {r : ℕ} (hr : r < 32) (k j : ℕ) :
    (stripe k r).testBit j = true ↔ j < 32 * 2 ^ k ∧ j % 32 = r := by
  have hb : ∀ l ≥ 32, (2 ^ r : ℕ).testBit l = false := by
    intro l hl
    simp [show r ≠ l by omega]
  rw [stripe, bit_tile hb]
  simp [Nat.testBit_two_pow, eq_comm]

private theorem twoPow_mod {j r : ℕ} (h : j % 32 = r) :
    2 ^ j * 2 ^ (32 - r) ≡ 1 [MOD 2 ^ 32 - 1] := by
  have he : j + (32 - r) = 32 * (j / 32 + 1) := by omega
  have base : 2 ^ 32 ≡ 1 [MOD 2 ^ 32 - 1] := by decide
  rw [← pow_add, he, pow_mul]
  simpa using base.pow (j / 32 + 1)

private theorem residue_count (x r : ℕ) (h : ∀ j, x.testBit j = true → j % 32 = r) (L : ℕ) :
    x % 2 ^ L * 2 ^ (32 - r) ≡ #{j ∈ range L | x.testBit j} [MOD 2 ^ 32 - 1] := by
  induction L with
  | zero => simp [Nat.mod_one, Nat.ModEq]
  | succ l ih =>
    rw [pow_succ 2 l, Nat.mod_mul, range_add_one, filter_insert]
    by_cases hbit : x.testBit l = true
    · rw [ite_eq_left hbit, card_insert_of_notMem (by simp)]
      have hl := h l hbit
      rw [Nat.testBit_eq_decide_div_mod_eq, decide_eq_true_eq] at hbit
      rw [hbit, mul_one, add_mul]
      exact ih.add (twoPow_mod hl)
    · rw [ite_eq_right hbit]
      rw [Nat.testBit_eq_decide_div_mod_eq, decide_eq_true_eq] at hbit
      rw [show x / 2 ^ l % 2 = 0 by omega, mul_zero, add_zero]
      exact ih

/-- The number of set bits in a single stripe, computed by one modular reduction. -/
def subtotal (k x r : ℕ) : ℕ :=
  ((x &&& stripe k r) * 2 ^ (32 - r)) % (2 ^ 32 - 1)

private theorem subtotal_eq {k r : ℕ} (hk : 32 * 2 ^ k < 2 ^ 32 - 1) (hr : r < 32) (x : ℕ) :
    subtotal k x r = #{j ∈ range (32 * 2 ^ k) | x.testBit j ∧ j % 32 = r} := by
  let y := x &&& stripe k r
  have bits (j : ℕ) : y.testBit j = true ↔ x.testBit j ∧ j < 32 * 2 ^ k ∧ j % 32 = r := by
    simp [y, bit_stripe hr]
  have hy : y < 2 ^ (32 * 2 ^ k) := by
    by_contra! h
    obtain ⟨j, h₁, h₂⟩ := Nat.exists_ge_and_testBit_of_ge_two_pow h
    exact (not_lt_of_ge h₁) ((bits j).mp h₂).2.1
  have cnt := residue_count y r (fun j hj ↦ ((bits j).mp hj).2.2) (32 * 2 ^ k)
  unfold Nat.ModEq at cnt
  rw [Nat.mod_eq_of_lt hy, Nat.mod_eq_of_lt
    ((card_filter_le _ _).trans_lt (by simpa using hk))] at cnt
  refine cnt.trans (congrArg Finset.card ?_)
  ext j
  simp [bits]
  tauto

/-- Count the set bits in the first $32 · 2^k$ positions. -/
def count (k x : ℕ) : ℕ :=
  (List.range 32).foldr (fun r z ↦ subtotal k x r + z) 0

/-- The packed count is the cardinality of the corresponding filtered range. -/
theorem count_eq {k : ℕ} (hk : 32 * 2 ^ k < 2 ^ 32 - 1) (x : ℕ) :
    count k x = #{j ∈ range (32 * 2 ^ k) | x.testBit j} := by
  have aux (l : ℕ) :
      (List.range l).foldr (fun r z ↦ subtotal k x r + z) 0 =
        ∑ r ∈ range l, subtotal k x r := by
    induction l with
    | zero => simp
    | succ l ih =>
      rw [List.range_succ, List.foldr_append, sum_range_succ, ← ih]
      suffices ∀ t : List ℕ, ∀ a : ℕ, t.foldr (fun r z ↦ subtotal k x r + z) a =
          t.foldr (fun r z ↦ subtotal k x r + z) 0 + a by
        simpa using this (List.range l) (subtotal k x l)
      intro t a
      induction t with
      | nil => simp
      | cons m t h => simp [h, add_assoc]
  rw [count, aux, card_eq_sum_card_fiberwise (f := fun j ↦ j % 32) (t := range 32)
    (by intro j _; exact mem_range.mpr (Nat.mod_lt j (by decide)))]
  refine sum_congr rfl fun r hr ↦ ?_
  rw [subtotal_eq hk (mem_range.mp hr), filter_filter]

end TopologyByExample.IndependentProjection.Table
