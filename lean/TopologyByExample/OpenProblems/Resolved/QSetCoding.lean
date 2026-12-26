/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Ring.Int.Units
public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Spaces.NiemytzkiOver

/-!
# Uniformization of functions on a Q-set

Let `A` be a set of real numbers all of whose subsets are relative `F_σ`-sets. Let `code n x` be the
integer part of `2 ^ n * x` if its absolute value is less than `4 ^ n`, and a default value
otherwise. So `code n` has only finitely many values, and it separates two given real numbers for
all large `n`. For every function `a` from `A` to the group of two elements there are functions
`v n` that depend only on `code n x`, such that for each `x` in `A` the sequence `v n x` is
eventually equal to `a x`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.QSetAction

/-- The integer part of `2 ^ n * x` if it is small. -/
@[expose] noncomputable def code (n : ℕ) (x : ℝ) : Option (Ioo (-(4 : ℤ) ^ n) (4 ^ n)) :=
  if h : ⌊2 ^ n * x⌋ ∈ Ioo (-(4 : ℤ) ^ n) (4 ^ n) then some ⟨_, h⟩ else none

theorem eventually_mem (x : ℝ) : ∀ᶠ n : ℕ in atTop, ⌊2 ^ n * x⌋ ∈ Ioo (-(4 : ℤ) ^ n) (4 ^ n) := by
  have h1 : ∀ᶠ n : ℕ in atTop, |x| + 1 ≤ (2 : ℝ) ^ n :=
    (tendsto_pow_atTop_atTop_of_one_lt one_lt_two).eventually_ge_atTop _
  filter_upwards [h1] with n hn
  have h2 : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ one_le_two
  have h4 : (4 : ℝ) ^ n = 2 ^ n * 2 ^ n := by rw [← mul_pow]; norm_num
  have h3 := abs_le.1 (show |x| ≤ 2 ^ n - 1 by linarith)
  have h5 : 2 ^ n * x ≤ 2 ^ n * (2 ^ n - 1) := mul_le_mul_of_nonneg_left h3.2 (by positivity)
  have h6 : 2 ^ n * -(2 ^ n - 1) ≤ 2 ^ n * x := mul_le_mul_of_nonneg_left h3.1 (by positivity)
  constructor
  · have h7 := Int.sub_one_lt_floor (2 ^ n * x)
    have : ((-(4 : ℤ) ^ n : ℤ) : ℝ) < ⌊2 ^ n * x⌋ := by push_cast; nlinarith
    exact_mod_cast this
  · refine Int.floor_lt.2 ?_
    push_cast
    nlinarith

/-- A closed set and a point outside have different codes for large `n`. -/
theorem eventually_ne {C : Set ℝ} (hC : IsClosed C) {x : ℝ} (hx : x ∉ C) :
    ∀ᶠ n in atTop, ∀ y ∈ C, code n y ≠ code n x := by
  obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.1 hC.isOpen_compl x hx
  have h1 : ∀ᶠ n : ℕ in atTop, 1 / ε < (2 : ℝ) ^ n :=
    (tendsto_pow_atTop_atTop_of_one_lt one_lt_two).eventually_gt_atTop _
  filter_upwards [eventually_mem x, h1] with n hn h1 y hy hyx
  unfold code at hyx
  rw [dite_eq_left hn] at hyx
  split_ifs at hyx with h
  have h2 : ⌊2 ^ n * y⌋ = ⌊2 ^ n * x⌋ := congrArg Subtype.val (Option.some.inj hyx)
  have h3 := Int.abs_sub_lt_one_of_floor_eq_floor h2
  rw [← mul_sub, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ n)] at h3
  refine hs ?_ hy
  rw [Metric.mem_ball, Real.dist_eq]
  have h4 : 1 < 2 ^ n * ε := (div_lt_iff₀ hε).1 h1
  exact lt_of_mul_lt_mul_left (h3.trans h4) (by positivity)

/-- Uniformization of functions on a Q-set. -/
theorem exists_uniformization {A : Set ℝ} (hA : IsRealQSet A) (a : ℝ → ℤˣ) :
    ∃ v : ℕ → ℝ → ℤˣ, (∀ n x y, code n x = code n y → v n x = v n y) ∧
      ∀ x ∈ A, ∀ᶠ n in atTop, v n x = a x := by
  classical
  have h1 (s : ℤˣ) : ∃ F : ℕ → Set ℝ, (∀ n, IsClosed (F n)) ∧ {x ∈ A | a x = s} = ⋃ n, F n ∩ A :=
    hA _ (sep_subset _ _)
  choose F hF hFs using h1
  obtain ⟨e, he⟩ := exists_surjective_nat (ℤˣ × ℕ)
  let C (k : ℕ) : Set ℝ := F (e k).1 (e k).2
  have hC {k : ℕ} {x : ℝ} (hx : x ∈ C k) (hxA : x ∈ A) : a x = (e k).1 := by
    have : x ∈ ⋃ n, F (e k).1 n ∩ A := mem_iUnion.2 ⟨_, hx, hxA⟩
    rw [← hFs] at this
    exact this.2
  let P (n : ℕ) (x : ℝ) (k : ℕ) : Prop := ∃ y ∈ C k, code n y = code n x
  let v (n : ℕ) (x : ℝ) : ℤˣ := if h : ∃ k, P n x k then (e (Nat.find h)).1 else 1
  refine ⟨v, fun n x y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · have : P n x = P n y := by
      funext k
      simp only [P, hxy]
    simp only [v, this]
  · have h2 : ∃ k, x ∈ C k := by
      have h3 : x ∈ {y ∈ A | a y = a x} := ⟨hx, rfl⟩
      rw [hFs] at h3
      obtain ⟨n, hn, -⟩ := mem_iUnion.1 h3
      obtain ⟨k, hk⟩ := he (a x, n)
      refine ⟨k, ?_⟩
      change x ∈ F (e k).1 (e k).2
      rwa [hk]
    have h3 : ∀ᶠ n in atTop, ∀ k ∈ Finset.range (Nat.find h2), ∀ y ∈ C k, code n y ≠ code n x :=
      (Finset.eventually_all _).2 fun k hk ↦
        eventually_ne (hF _ _) (Nat.find_min h2 (Finset.mem_range.1 hk))
    filter_upwards [h3] with n hn
    have h4 : P n x (Nat.find h2) := ⟨x, Nat.find_spec h2, rfl⟩
    have h5 : ∃ k, P n x k := ⟨_, h4⟩
    have h6 : Nat.find h5 = Nat.find h2 := by
      refine (Nat.find_eq_iff h5).2 ⟨h4, fun k hk ⟨y, hy, hyx⟩ ↦ ?_⟩
      exact hn k (Finset.mem_range.2 hk) y hy hyx
    change (if h : ∃ k, P n x k then (e (Nat.find h)).1 else 1) = a x
    rw [dite_eq_left h5, h6]
    exact (hC (Nat.find_spec h2) hx).symm

end TopologyByExample.OpenProblems.Resolved.QSetAction
