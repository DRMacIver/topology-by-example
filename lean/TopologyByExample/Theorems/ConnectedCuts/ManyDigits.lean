/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Scales
public import TopologyByExample.Theorems.ConnectedCuts.Weights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Subset sums cannot have uniformly sparse binary expansions

Starting at a large scale, keep or discard the largest block of weights
so that every expansion of the final sum needs a digit at this scale.
The entire remaining weight is too small to change that conclusion.
Apply induction to the smaller weights at a strictly lower scale.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ConnectedCuts.Dyadic

open Finset

/-- Cardinality multiplier allowing each further scale. -/
def factor (K : ℕ) : ℕ := 32 * (K + 1) + 1

theorem factor_pos (K : ℕ) : 0 < factor K := Nat.succ_pos _

variable {ι : Type*} {s : Finset ι} {w : ι → ℤ} {K n B : ℕ}

private theorem either_block {T W : ℤ} {l : ℕ} (b : ℤ)
    (ht : 0 < T) (hw : ((32 * (K + 1) : ℕ) : ℤ) * T ≤ W)
    (hl : (2 : ℤ) ^ l ≤ 8 * T) (hb : 4 * (W + T) ≤ 2 ^ B) :
    (∀ j : ℤ, K * (2 : ℤ) ^ l + T < |b - j * 2 ^ B|) ∨
    ∀ j : ℤ, K * (2 : ℤ) ^ l + T < |b + W - j * 2 ^ B| := by
  push_cast at hw
  apply far_alternative b
  · linarith [mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg (α := ℤ) K),
      mul_nonneg (Nat.cast_nonneg (α := ℤ) K) ht.le]
  · linarith [show 0 < (2 : ℤ) ^ B by positivity]
  · positivity

/-- Even in the presence of a fixed prior sum, suitable subset sums force
arbitrarily many distinct digits below the given bound. -/
theorem many_digits (hw : ∀ i ∈ s, 0 < w i) (hs : factor K ^ n ≤ s.card)
    (hb : 4 * ∑ i ∈ s, w i ≤ 2 ^ B) (b : ℤ) :
    ∃ u ⊆ s, ∀ E : Finset ℕ, Gaps K (b + ∑ i ∈ u, w i) E →
      n ≤ (E.filter (· < B)).card := by
  classical
  induction n generalizing s B b with
  | zero => exact ⟨∅, empty_subset _, fun _ _ ↦ Nat.zero_le _⟩
  | succ n ih =>
    rw [pow_succ'] at hs
    obtain ⟨t, ht, hcard, htpos, hlarge⟩ :=
      split_weights w hw (pow_pos (factor_pos K) n) (D := 32 * (K + 1)) hs
    obtain ⟨l, hl, hu⟩ := exists_scale htpos
    rw [← sum_sdiff ht] at hb
    obtain ⟨v, hv, hfar⟩ : ∃ v ⊆ s \ t, ∀ j : ℤ,
        K * (2 : ℤ) ^ l + (∑ i ∈ t, w i) < |b + (∑ i ∈ v, w i) - j * 2 ^ B| := by
      rcases either_block b htpos hlarge hu hb with h | h
      · exact ⟨∅, empty_subset _, by simpa only [sum_empty, add_zero]⟩
      · exact ⟨s \ t, Subset.rfl, h⟩
    have hwt := fun i hi ↦ hw i (ht hi)
    obtain ⟨u, hsub, hmany⟩ := ih hwt hcard.ge hl (b + ∑ i ∈ v, w i)
    refine ⟨v ∪ u, union_subset (hv.trans sdiff_subset) (hsub.trans ht), fun E he ↦ ?_⟩
    rw [sum_union (sdiff_disjoint.mono hv hsub), ← add_assoc] at he
    have hp : 0 ≤ ∑ i ∈ u, w i := sum_nonneg fun i hi ↦ (hwt i (hsub hi)).le
    have hle : ∑ i ∈ u, w i ≤ ∑ i ∈ t, w i :=
      sum_le_sum_of_subset_of_nonneg hsub (fun i hi _ ↦ (hwt i hi).le)
    exact Nat.succ_le_of_lt (lt_of_le_of_lt (hmany E he) (next_digit hfar hp hle he))

/-- No sufficiently large family of positive integers has all its subset
sums representable by at most `K` signed powers of two. -/
theorem exists_not_sparse (hw : ∀ i ∈ s, 0 < w i)
    (hs : factor K ^ (K + 1) ≤ s.card) : ∃ u ⊆ s, ¬ Sparse K (∑ i ∈ u, w i) := by
  have hn := card_pos.mp (lt_of_lt_of_le (pow_pos (factor_pos K) _) hs)
  obtain ⟨B, hb, _⟩ := exists_scale (sum_pos hw hn)
  obtain ⟨u, hsub, hu⟩ := many_digits hw hs hb 0
  refine ⟨u, hsub, ?_⟩
  rintro ⟨E, he, hg⟩
  rw [zero_add] at hu
  exact Nat.not_succ_le_self _ ((hu E hg).trans ((card_filter_le _ _).trans he))

end TopologyByExample.ConnectedCuts.Dyadic
