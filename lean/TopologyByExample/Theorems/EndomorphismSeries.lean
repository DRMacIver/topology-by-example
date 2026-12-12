/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.KirchSpace
public import Mathlib.Data.Nat.Factorial.Basic

/-!
# Falling factorial series on arithmetic progression spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

theorem binary_uncountable : Uncountable (ℕ → Bool) := by
  constructor
  intro h
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  exact (Bool.not_eq_self _).mp (congrFun hn n).symm

private theorem step (n k : ℕ) : n.descFactorial (k+1) + k * n.descFactorial k =
    n * n.descFactorial k := by
  rw [Nat.descFactorial_succ, ← Nat.add_mul]
  by_cases h : k ≤ n
  · rw [Nat.sub_add_cancel h]
  simp [Nat.descFactorial_of_lt (Nat.lt_of_not_ge h)]

private theorem congr_desc {m n a : ℕ} (h : m ≡ n [MOD a]) (k : ℕ) :
    m.descFactorial k ≡ n.descFactorial k [MOD a] := by
  induction k with
  | zero => exact Nat.ModEq.refl _
  | succ k ih =>
    apply Nat.ModEq.add_right_cancel (ih.mul_left k)
    rw [step, step]
    exact h.mul ih

private def partialSum (b : ℕ → Bool) (n : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => partialSum b n k + (if b k then n.descFactorial (k+1) else 0)

private theorem stable (b : ℕ → Bool) (n k : ℕ) (h : n ≤ k) :
    partialSum b n k = partialSum b n n := by
  induction k, h using Nat.le_induction with
  | base => rfl
  | succ k h ih => rw [partialSum, ih, Nat.descFactorial_of_lt (Nat.lt_succ_of_le h)]; simp

private theorem congr_sum (b : ℕ → Bool) {m n a : ℕ} (h : m ≡ n [MOD a]) :
    partialSum b m m ≡ partialSum b n n [MOD a] := by
  rw [← stable b m (max m n) (le_max_left ..), ← stable b n (max m n) (le_max_right ..)]
  generalize max m n = k
  induction k with
  | zero => exact Nat.ModEq.refl _
  | succ k ih =>
    rw [partialSum, partialSum]
    apply ih.add
    split
    · exact congr_desc h _
    exact Nat.ModEq.refl _

open ArithProgSpace

private def series (M : ModulusSet) (b : ℕ → Bool) : C(ArithProgSpace M, ArithProgSpace M) where
  toFun x := mk (x.val * partialSum b x.val x.val) (by
    apply Nat.mul_pos x.val_pos
    generalize x.val = n
    suffices ∀ k, 0 < partialSum b n k from this _
    intro k
    induction k with
    | zero => exact Nat.one_pos
    | succ k ih => exact Nat.add_pos_left ih _)
  continuous_toFun := by
    apply continuous_def.mpr
    intro U hU
    apply ArithProgSpace.isOpen_iff.mpr
    intro x hx
    obtain ⟨a, ha, hc, hs⟩ := ArithProgSpace.isOpen_iff.mp hU _ hx
    refine ⟨a, ha, hc.of_dvd_right (dvd_mul_right _ _), fun y hy ↦ hs ?_⟩
    change y.val ≡ x.val [MOD a] at hy
    exact hy.mul (congr_sum b hy)

theorem uncountably_many (M : ModulusSet) : ¬CountableEndomorphisms (ArithProgSpace M) := by
  intro h
  have := h.out
  have := binary_uncountable
  suffices Function.Injective (series M) from not_countable this.countable
  intro b c he
  have aux (n : ℕ) (hn : 0 < n) : partialSum b n n = partialSum c n n :=
    Nat.eq_of_mul_eq_mul_left hn (congrArg val (DFunLike.congr_fun he (mk n hn)))
  funext k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    have prev : ∀ j ≤ k, partialSum b (k+1) j = partialSum c (k+1) j := by
      intro j hj
      induction j with
      | zero => rfl
      | succ j hj' => rw [partialSum, partialSum, hj' (by omega), ih j (by omega)]
    have hh := aux (k+1) (by omega)
    rw [partialSum, partialSum, prev k le_rfl, Nat.add_left_cancel_iff] at hh
    have hp := Nat.descFactorial_pos.mpr (le_refl (k+1))
    cases hb : b k <;> cases hc : c k <;> simp_all only [Bool.false_eq_true, ↓reduceIte] <;> omega


theorem golomb : ¬CountableEndomorphisms GolombSpace := uncountably_many golombModuli

theorem kirch : ¬CountableEndomorphisms KirchSpace := uncountably_many kirchModuli

end TopologyByExample.MoreEndomorphisms
