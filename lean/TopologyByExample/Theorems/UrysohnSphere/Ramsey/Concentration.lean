/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.InformationTheory.Hamming
public import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Concentration on words over a finite alphabet

A real observable changing by at most one when a single letter changes has variance at
most the word length. We apply this to distances from sets of words, simultaneously
for finitely many sets and finitely many permutations of the word space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Finset
open scoped BigOperators

namespace TopologyByExample.Urysohn

variable {A : Type*} [Fintype A] [Nonempty A] {n : ℕ}

private theorem expect_shift_sq (f : A → ℝ) (c : ℝ) :
    (𝔼 x, (f x - c) ^ 2) =
      (𝔼 x, (f x - 𝔼 y, f y) ^ 2) + ((𝔼 x, f x) - c) ^ 2 := by
  simp only [sub_sq, expect_add_distrib, expect_sub_distrib, ← expect_mul,
    ← mul_expect, Fintype.expect_const]
  ring

omit [Nonempty A] in
private theorem expect_cons (f : (Fin (n + 1) → A) → ℝ) :
    (𝔼 w, f w) = 𝔼 a, 𝔼 w : Fin n → A, f (Fin.cons a w) := by
  rw [← expect_product']
  exact (Fintype.expect_equiv (Fin.consEquiv fun _ : Fin (n + 1) ↦ A) _ f fun _ ↦ rfl).symm

/-- The uniform variance bound obtained by conditioning on the first letter. -/
private theorem variance_le (f : (Fin n → A) → ℝ)
    (hf : ∀ w v (i : Fin n), (∀ j, j ≠ i → w j = v j) → f w ≤ f v + 1) :
    (𝔼 w, (f w - 𝔼 v, f v) ^ 2) ≤ n := by
  induction n with
  | zero =>
    apply expect_le univ_nonempty
    intro w _
    have hw : (𝔼 v, f v) = f w := by
      exact (expect_congr rfl fun v _ ↦ congrArg f (Subsingleton.elim v w)).trans
        (Fintype.expect_const (ι := Fin 0 → A) _)
    rw [hw, sub_self, zero_pow (by decide), Nat.cast_zero]
  | succ n ih =>
    let g (a : A) (w : Fin n → A) := f (Fin.cons a w)
    let m (a : A) := 𝔼 w, g a w
    have hvar (a : A) : (𝔼 w, (g a w - m a) ^ 2) ≤ n := by
      apply ih (g a)
      intro w v i hw
      apply hf _ _ i.succ
      intro j hj
      cases j using Fin.cases with
      | zero => rw [Fin.cons_zero, Fin.cons_zero]
      | succ j =>
        rw [Fin.cons_succ, Fin.cons_succ]
        exact hw j fun heq ↦ hj (congrArg Fin.succ heq)
    have hm (a b : A) : m a ≤ m b + 1 := by
      calc
        m a ≤ 𝔼 w, (g b w + 1) := by
          apply expect_le_expect
          intro w _
          apply hf _ _ 0
          intro j hj
          cases j using Fin.cases with
          | zero => exact (hj rfl).elim
          | succ j => rw [Fin.cons_succ, Fin.cons_succ]
        _ = m b + 1 := by rw [expect_add_distrib, Fintype.expect_const]
    have hmean (a : A) : (m a - 𝔼 b, m b) ^ 2 ≤ 1 := by
      rw [sq_le_one_iff_abs_le_one, abs_le]
      constructor
      · have h := expect_le univ_nonempty (f := m) fun b _ ↦ hm b a
        linarith
      · have h := le_expect univ_nonempty (f := m) (a := m a - 1)
          fun b _ ↦ sub_le_iff_le_add.mpr (hm a b)
        linarith
    rw [expect_cons, expect_cons f, Nat.cast_succ]
    apply expect_le univ_nonempty
    intro a _
    rw [expect_shift_sq]
    exact add_le_add (hvar a) (hmean a)

private theorem expect_perm_sq_le (f : (Fin n → A) → ℝ)
    (hf : ∀ w v (i : Fin n), (∀ j, j ≠ i → w j = v j) → f w ≤ f v + 1)
    (σ : Equiv.Perm (Fin n → A)) :
    (𝔼 w, (f (σ w) - f w) ^ 2) ≤ 4 * n := by
  let m := 𝔼 w, f w
  let d (w : Fin n → A) := (f w - m) ^ 2
  have hvar : (𝔼 w, d w) ≤ n := variance_le f hf
  have heq : (𝔼 w, d (σ w)) = 𝔼 w, d w :=
    Fintype.expect_equiv σ _ d fun _ ↦ rfl
  calc
    _ ≤ 𝔼 w, (2 * d (σ w) + 2 * d w) := by
      apply expect_le_expect
      intro w _
      dsimp only [d]
      linarith only [sq_nonneg (f (σ w) + f w - 2 * m)]
    _ ≤ 4 * n := by
      rw [expect_add_distrib, ← mul_expect, ← mul_expect, heq]
      linarith


omit [Fintype A] in
private theorem exists_perm_small [Finite A] {ι : Type*} [Fintype ι]
    (σ : ι → Equiv.Perm (Fin n → A))
    (f : ι → (Fin n → A) → ℝ)
    (hf : ∀ i w v (k : Fin n), (∀ j, j ≠ k → w j = v j) → f i w ≤ f i v + 1)
    {r : ℝ} (hr : 0 < r) (hn : Fintype.card ι * (4 * (n : ℝ)) < r ^ 2) :
    ∃ w, ∀ i, f i (σ i w) < f i w + r := by
  let := Fintype.ofFinite A
  let cost (w : Fin n → A) (i : ι) := (f i (σ i w) - f i w) ^ 2
  have h : (𝔼 w, ∑ i, cost w i) < r ^ 2 := by
    rw [expect_sum_comm]
    refine lt_of_le_of_lt ?_ hn
    calc
      _ ≤ ∑ _ : ι, 4 * (n : ℝ) :=
        sum_le_sum fun i _ ↦ expect_perm_sq_le (f i) (hf i) (σ i)
      _ = _ := by rw [sum_const, card_univ, nsmul_eq_mul]
  obtain ⟨w, _, hw⟩ := exists_lt_of_expect_lt univ_nonempty h
  refine ⟨w, fun i ↦ ?_⟩
  have hi : (f i (σ i w) - f i w) ^ 2 < r ^ 2 :=
    lt_of_le_of_lt (single_le_sum (f := cost w) (fun j _ ↦ sq_nonneg _) (mem_univ i)) hw
  rw [sq_lt_sq, abs_of_pos hr, abs_lt] at hi
  linarith only [hi.2]

omit [Nonempty A] [Fintype A] in
private theorem hamming_change [DecidableEq A] (w v : Fin n → A) (k : Fin n)
    (hv : ∀ j, j ≠ k → w j = v j) : hammingDist w v ≤ 1 := by
  have heq (j : Fin n) (hj : w j ≠ v j) : j = k := by
    by_contra h
    exact hj (hv j h)
  exact card_le_one.mpr fun a ha b hb ↦
    (heq a (mem_filter.mp ha).2).trans (heq b (mem_filter.mp hb).2).symm

universe u v

/-- Fixing the error and number of tests suffices to choose a word length
simultaneously for every nonempty finite alphabet. -/
public theorem exists_uniform_hamming_length (ι : Type u) [Finite ι] {δ : ℝ} (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∀ (A : Type v) [Finite A] [Nonempty A] [DecidableEq A]
      (σ : ι → Equiv.Perm (Fin n → A)) (S : ι → Set (Fin n → A)),
      ∃ w, ∀ i, w ∈ S i → ∃ v ∈ S i, (hammingDist (σ i w) v : ℝ) < δ * n := by
  classical
  let := Fintype.ofFinite ι
  obtain ⟨n, hn⟩ := exists_nat_gt (Fintype.card ι * 4 / δ ^ 2)
  have hn' : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
  have hr : 0 < δ * n := mul_pos hδ hn'
  have hbound : Fintype.card ι * (4 * (n : ℝ)) < (δ * n) ^ 2 := by
    rw [← mul_assoc]
    have h := (div_lt_iff₀ (sq_pos_of_pos hδ)).mp hn
    exact (mul_lt_mul_of_pos_right h hn').trans_eq (by ring)
  refine ⟨n, by exact_mod_cast hn', ?_⟩
  intro A _ _ _ σ S
  let := Fintype.ofFinite A
  let p (i : ι) (v : Fin n → A) := if v ∈ S i then (0 : ℝ) else δ * n
  let cost (i : ι) (w v : Fin n → A) := (hammingDist w v : ℝ) + p i v
  choose v hv using fun i w ↦ Finite.exists_min (cost i w)
  let f (i : ι) (w : Fin n → A) := cost i w (v i w)
  have hf (i : ι) (w u : Fin n → A) (k : Fin n) (hu : ∀ j, j ≠ k → w j = u j) :
      f i w ≤ f i u + 1 := by
    refine (hv i w (v i u)).trans ?_
    have h : (hammingDist w (v i u) : ℝ) ≤ 1 + hammingDist u (v i u) := by
      exact_mod_cast (hammingDist_triangle w u (v i u)).trans
        (Nat.add_le_add_right (hamming_change w u k hu) _)
    dsimp only [f, cost]
    linarith only [h]
  obtain ⟨w, hw⟩ := exists_perm_small σ f hf hr hbound
  refine ⟨w, fun i hi ↦ ?_⟩
  have hw0 : f i w ≤ 0 := by
    simpa only [cost, p, hammingDist_self, Nat.cast_zero, ite_eq_left hi, add_zero] using hv i w w
  have hsmall : cost i (σ i w) (v i (σ i w)) < δ * n :=
    (hw i).trans_le ((add_le_add_left hw0 _).trans_eq (zero_add _))
  have hmem : v i (σ i w) ∈ S i := by
    by_contra h
    simp only [cost, p, ite_eq_right h] at hsmall
    exact (not_lt_of_ge (le_add_of_nonneg_left (Nat.cast_nonneg _))) hsmall
  exact ⟨_, hmem, by simpa only [cost, p, ite_eq_left hmem, add_zero] using hsmall⟩

/-- In a sufficiently long word space, given finitely many sets and one arbitrary permutation
for each set, there is a word whose image under each relevant permutation is close to the
corresponding set. Only sets containing the word are relevant. -/
public theorem exists_hamming_length (A : Type u) (ι : Type v)
    [Finite A] [Nonempty A] [DecidableEq A]
    [Finite ι] {δ : ℝ} (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∀ (σ : ι → Equiv.Perm (Fin n → A)) (S : ι → Set (Fin n → A)),
      ∃ w, ∀ i, w ∈ S i → ∃ v ∈ S i, (hammingDist (σ i w) v : ℝ) < δ * n := by
  obtain ⟨n, hn, h⟩ := exists_uniform_hamming_length.{v, u} ι hδ
  exact ⟨n, hn, h A⟩

end TopologyByExample.Urysohn
