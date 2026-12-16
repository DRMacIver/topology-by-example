/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0568`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0568/Finite.lean
section _Consolidated_001

/-!
# A quadratic averaging inequality for translations on finite tori

Average one coordinate at a time. The drop in the mean square controls a unit step,
so telescoping controls the half-turn in that coordinate. Summing the drops charges
only the variance of a random translation by a vector of bits.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Finset
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

/-- A discrete torus of side length `m` with `m²` coordinates. -/
abbrev Block (m : ℕ) := Fin (m ^ 2) → ZMod m

/-- Vectors of independent binary steps. -/
abbrev Bits (m : ℕ) := Fin (m ^ 2) → ZMod 2

/-- View a bit vector as a translation on the torus. -/
def basic {m : ℕ} (b : Bits m) : Block m := fun j => ((b j).val : ZMod m)

/-- Translation by the integer part of half the side length along a single axis. -/
def half {m : ℕ} (j : Fin (m ^ 2)) : Block m := Pi.single j ((m / 2 : ℕ) : ZMod m)

variable {m : ℕ} [NeZero m]

private def unitStep (j : Fin (m ^ 2)) : Block m := Pi.single j 1

private def stepOn (s : Finset (Fin (m ^ 2))) (u : Bits m) : Block m :=
  fun i => if i ∈ s then basic u i else 0

private def smooth (s : Finset (Fin (m ^ 2))) (f : Block m → ℝ) (x : Block m) : ℝ :=
  𝔼 u, f (x + stepOn s u)

private theorem shift (f : Block m → ℝ) (z : Block m) : (𝔼 x, f (x + z)) = 𝔼 x, f x :=
  Fintype.expect_equiv (Equiv.addRight z) _ _ fun _ => rfl

omit [NeZero m] in
private theorem smooth_step (s : Finset (Fin (m ^ 2))) (j : Fin (m ^ 2)) (hj : j ∉ s)
    (f : Block m → ℝ) (x : Block m) :
    smooth (insert j s) f x = (smooth s f x + smooth s f (x + unitStep j)) / 2 := by
  let flip : Bits m := Pi.single j 1
  let g := fun u : Bits m => f (x + stepOn (insert j s) u)
  have hflip : (𝔼 u, g (u + flip)) = 𝔼 u, g u :=
    Fintype.expect_equiv (Equiv.addRight flip) _ _ fun _ => rfl
  change (𝔼 u, g u) = _
  apply (eq_div_iff (by norm_num : (2 : ℝ) ≠ 0)).2
  rw [mul_two]
  nth_rw 2 [← hflip]
  unfold smooth
  rw [← expect_add_distrib, ← expect_add_distrib]
  apply expect_congr rfl
  intro u _
  have aux (v : Bits m) : stepOn (insert j s) v =
      stepOn s v + Pi.single j ((v j).val : ZMod m) := by
    funext i
    by_cases hi : i = j
    · subst i; simp [stepOn, basic, hj]
    · simp [stepOn, hi]
  have he : stepOn s (u + flip) = stepOn s u := by
    funext i
    by_cases hi : i = j
    · subst i; simp [stepOn, hj]
    · simp [stepOn, flip, basic, hi]
  unfold g
  rw [aux, aux, he]
  have ht : (u + flip) j = u j + 1 := by simp [flip]
  rw [ht]
  have hu : u j = 0 ∨ u j = 1 := (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) _
  rcases hu with hu | hu <;>
    simp [hu, show (1 : ZMod 2).val = 1 by rfl, show (1 : ZMod 2) + 1 = 0 by decide,
      unitStep, add_comm, add_left_comm]

private def energy (f : Block m → ℝ) : ℝ := 𝔼 x, (f x) ^ 2

private def diff (a : Block m) (f : Block m → ℝ) (x : Block m) : ℝ := f x - f (x + a)

omit [NeZero m] in
private theorem smooth_diff (s : Finset (Fin (m ^ 2))) (a : Block m) (f : Block m → ℝ) :
    smooth s (diff a f) = diff a (smooth s f) := by
  funext x
  simp only [smooth, diff, expect_sub_distrib, add_right_comm x a]

private theorem diff_bound (a : Block m) (f : Block m → ℝ) :
    energy (diff a f) ≤ 4 * energy f := by
  have h : (𝔼 x, (f x - f (x + a)) ^ 2) ≤
      𝔼 x, 2 * (f x ^ 2 + f (x + a) ^ 2) :=
    expect_le_expect fun x _ => by nlinarith [sq_nonneg (f x + f (x + a))]
  rw [← mul_expect, expect_add_distrib, shift (fun x => f x ^ 2) a] at h
  unfold energy diff
  linarith

private theorem drop (s : Finset (Fin (m ^ 2))) (j : Fin (m ^ 2)) (hj : j ∉ s)
    (f : Block m → ℝ) :
    energy (diff (unitStep j) (smooth s f)) =
      4 * (energy (smooth s f) - energy (smooth (insert j s) f)) := by
  let g := smooth s f
  have h : energy (diff (unitStep j) g) + 4 * energy (smooth (insert j s) f) =
      2 * (energy g + energy g) := by
    unfold energy
    have ht := shift (fun x => g x ^ 2) (unitStep j)
    nth_rw 2 [← ht]
    rw [mul_expect, ← expect_add_distrib, ← expect_add_distrib,
      mul_expect]
    apply expect_congr rfl
    intro x _
    rw [smooth_step s j hj]
    unfold diff g
    ring
  unfold g at h
  linarith

private theorem path_bound (a : Block m) (n : ℕ) (f : Block m → ℝ) :
    energy (diff (n • a) f) ≤ (n : ℝ) ^ 2 * energy (diff a f) := by
  let g (x : Block m) (i : ℕ) := f (x + i • a)
  have h (x : Block m) : (diff (n • a) f x) ^ 2 ≤
      (n : ℝ) * ∑ i ∈ range n, (diff a f (x + i • a)) ^ 2 := by
    have hs := sq_sum_le_card_mul_sum_sq (s := range n) (f := fun i => g x i - g x (i + 1))
    rw [sum_range_sub', card_range] at hs
    simpa only [diff, g, zero_smul, add_zero, add_smul, one_smul, add_assoc] using hs
  have hh := expect_le_expect (s := univ) (fun x _ => h x)
  rw [← mul_expect, expect_sum_comm] at hh
  have he (i : ℕ) : (𝔼 x, diff a f (x + i • a) ^ 2) = energy (diff a f) :=
    shift (fun x => diff a f x ^ 2) _
  simp_rw [he, sum_const, card_range, nsmul_eq_mul, ← mul_assoc, ← sq] at hh
  simpa only [nsmul_eq_mul, energy] using hh

private theorem loss (s : Finset (Fin (m ^ 2))) (a : Block m) (f : Block m → ℝ) :
    energy (diff a f) - energy (diff a (smooth s f)) ≤
      4 * (energy f - energy (smooth s f)) := by
  induction s using Finset.induction_on with
  | empty =>
    have he : smooth ∅ f = f := by
      funext x
      have hz (u : Bits m) : stepOn ∅ u = 0 := by ext; simp [stepOn]
      simp [smooth, hz]
    rw [he]
    simp
  | @insert j s hj ih =>
    have hc : diff (unitStep j) (diff a (smooth s f)) =
        diff a (diff (unitStep j) (smooth s f)) := by
      funext x
      simp only [diff, add_right_comm x a]
      ring
    have h := drop s j hj (diff a f)
    rw [smooth_diff, smooth_diff, hc] at h
    linarith [drop s j hj f, diff_bound a (diff (unitStep j) (smooth s f))]

private theorem total (s : Finset (Fin (m ^ 2))) (hm : Even m) (f : Block m → ℝ) :
    ∑ j ∈ s, energy (diff (half j) f) ≤
      (4 * s.card + (m : ℝ) ^ 2) * (energy f - energy (smooth s f)) := by
  induction s using Finset.induction_on with
  | empty =>
    have he : smooth ∅ f = f := by
      funext x
      have hz (u : Bits m) : stepOn ∅ u = 0 := by ext; simp [stepOn]
      simp [smooth, hz]
    simp [he]
  | @insert j s hj ih =>
    have ha : (m / 2) • unitStep j = half j := by
      unfold unitStep half
      rw [← Pi.single_smul, nsmul_eq_mul, mul_one]
    have h := path_bound (unitStep j) (m / 2) (smooth s f)
    rw [ha, drop s j hj] at h
    have hm' : 2 * ((m / 2 : ℕ) : ℝ) = (m : ℝ) := by
      exact_mod_cast Nat.mul_div_cancel' hm.two_dvd
    have hp : 4 * ((m / 2 : ℕ) : ℝ) ^ 2 = (m : ℝ) ^ 2 := by
      nlinarith [congrArg (fun x : ℝ => x ^ 2) hm']
    have he : energy (diff (half j) (smooth s f)) ≤ (m : ℝ) ^ 2 *
        (energy (smooth s f) - energy (smooth (insert j s) f)) := by
      rw [← hp]
      linarith
    have hmono : energy (smooth (insert j s) f) ≤ energy (smooth s f) := by
      have hn : 0 ≤ energy (diff (unitStep j) (smooth s f)) :=
        expect_nonneg fun _ _ => sq_nonneg _
      linarith [drop s j hj f]
    rw [sum_insert hj, card_insert_of_notMem hj, Nat.cast_add, Nat.cast_one]
    linarith [loss s (half j) f, mul_le_mul_of_nonneg_left hmono (Nat.cast_nonneg (α := ℝ) s.card)]

private theorem variance (f : Block m → ℝ) :
    (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x, (f (x + basic u) - f (x + basic v)) ^ 2) =
      2 * (energy f - energy (smooth univ f)) := by
  have eq (x : Block m) : (𝔼 u : Bits m, 𝔼 v : Bits m,
      (f (x + basic u) - f (x + basic v)) ^ 2) =
      2 * ((𝔼 u, f (x + basic u) ^ 2) - smooth univ f x ^ 2) := by
    have he (u : Bits m) : stepOn univ u = basic u := by ext; simp [stepOn]
    simp only [sub_sq, expect_add_distrib, expect_sub_distrib, Fintype.expect_const,
      ← mul_expect, ← expect_mul, smooth, he]
    ring
  rw [show (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x, (f (x + basic u) - f (x + basic v)) ^ 2) =
      (𝔼 x, 𝔼 u : Bits m, 𝔼 v : Bits m, (f (x + basic u) - f (x + basic v)) ^ 2) from ?_]
  · simp_rw [eq, ← mul_expect, expect_sub_distrib]
    rw [expect_comm univ univ (fun x u => f (x + basic u) ^ 2)]
    simp_rw [show ∀ u, (𝔼 x, f (x + basic u) ^ 2) = energy f from
      fun u => shift (fun x => f x ^ 2) (basic u), Fintype.expect_const]
    rfl
  · rw [expect_comm univ univ (fun x u => 𝔼 v, (f (x + basic u) - f (x + basic v)) ^ 2)]
    exact expect_congr rfl fun u _ => expect_comm _ _ _

/-- The average squared displacement under a half-turn in a uniformly random coordinate
is bounded by the mean square discrepancy of two independent binary translations. -/
theorem block_bound (hm : Even m) (f : Block m → ℝ) :
    (𝔼 j : Fin (m ^ 2), 𝔼 x, (f x - f (x + half j)) ^ 2) ≤
    (5 / 2 : ℝ) * (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x,
      (f (x + basic u) - f (x + basic v)) ^ 2) := by
  rw [variance, Fintype.expect_eq_sum_div_card, Fintype.card_fin]
  apply (div_le_iff₀ (Nat.cast_pos.mpr (pow_pos (NeZero.pos m) 2))).mpr
  have h := total univ hm f
  rw [card_univ, Fintype.card_fin] at h
  push_cast at h ⊢
  change ∑ j : Fin (m ^ 2), energy (diff (half j) f) ≤ _
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0568

end
end _Consolidated_001
