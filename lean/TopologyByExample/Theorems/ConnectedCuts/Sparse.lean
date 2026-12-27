/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Tactic.Positivity

/-!
# A bound for sums of signed powers of two

If the exponents of at most `K` signed powers of two miss the interval
`[l,h)`, their sum differs from a multiple of `2^h` by at most `K * 2^l`.
We use the resulting gap test to count the points of sets in the coset
ring of a Boolean vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ConnectedCuts.Dyadic

/-- A gap in the set of exponents gives a bound modulo a power of two. -/
def Gaps (K : ℕ) (z : ℤ) (E : Finset ℕ) : Prop :=
  ∀ l h : ℕ, Disjoint E (Finset.Ico l h) →
    ∃ j : ℤ, |z - j * 2 ^ h| ≤ K * (2 : ℤ) ^ l

/-- A certificate with at most `K` exponents and the corresponding gap bounds. -/
def Sparse (K : ℕ) (z : ℤ) : Prop := ∃ E : Finset ℕ, E.card ≤ K ∧ Gaps K z E

variable {K M : ℕ} {x y : ℤ}

theorem Sparse.zero : Sparse 0 0 := by
  exact ⟨∅, by simp, fun l h _ ↦ ⟨0, by simp⟩⟩

theorem Sparse.pow (n : ℕ) : Sparse 1 (2 ^ n) := by
  refine ⟨{n}, by simp, fun l h hd ↦ ?_⟩
  by_cases hn : h ≤ n
  · refine ⟨2 ^ (n - h), ?_⟩
    rw [← pow_add, Nat.sub_add_cancel hn, sub_self, abs_zero]
    positivity
  · have hl : n < l := by
      by_contra! hnl
      exact Finset.disjoint_left.mp hd (Finset.mem_singleton_self n)
        (Finset.mem_Ico.mpr ⟨hnl, lt_of_not_ge hn⟩)
    refine ⟨0, ?_⟩
    rw [zero_mul, sub_zero, abs_of_nonneg (by positivity), Nat.cast_one, one_mul]
    exact pow_le_pow_right₀ (by decide) hl.le

theorem Sparse.mono (h : Sparse K x) (hle : K ≤ M) : Sparse M x := by
  obtain ⟨E, he, hg⟩ := h
  refine ⟨E, he.trans hle, fun l b hd ↦ ?_⟩
  obtain ⟨j, hj⟩ := hg l b hd
  exact ⟨j, hj.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast hle) (by positivity))⟩

theorem Sparse.neg (h : Sparse K x) : Sparse K (-x) := by
  obtain ⟨E, he, hg⟩ := h
  refine ⟨E, he, fun l b hd ↦ ?_⟩
  obtain ⟨j, hj⟩ := hg l b hd
  exact ⟨-j, by rw [neg_mul, neg_sub_neg, abs_sub_comm]; exact hj⟩

theorem Sparse.add (h : Sparse K x) (g : Sparse M y) : Sparse (K + M) (x + y) := by
  obtain ⟨E, he, hg⟩ := h
  obtain ⟨F, hf, hh⟩ := g
  refine ⟨E ∪ F, (Finset.card_union_le _ _).trans (add_le_add he hf), fun l b hd ↦ ?_⟩
  obtain ⟨i, hi⟩ := hg l b (hd.mono_left Finset.subset_union_left)
  obtain ⟨j, hj⟩ := hh l b (hd.mono_left Finset.subset_union_right)
  refine ⟨i + j, ?_⟩
  rw [add_mul, add_sub_add_comm, Nat.cast_add, add_mul]
  exact (abs_add_le _ _).trans (add_le_add hi hj)

theorem Sparse.sub (h : Sparse K x) (g : Sparse M y) : Sparse (K + M) (x - y) := by
  rw [sub_eq_add_neg]
  exact h.add g.neg

end TopologyByExample.ConnectedCuts.Dyadic
