/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Light
import Mathlib.Tactic.Linarith

/-!
# Bounds for decisions on a measured tree

An increasing event can be tested on arbitrarily high levels. Finite sums
over a level therefore suffice both for a countable union bound and to
bound the number of values occurring with large probability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.PartitionTight Forcing.RandomGuess Set Filter

variable {p : ZFSet.{u}} {B : Set Str} {C : ℕ → Set Str} {a : ℝ} {i : ℕ}

/-- It is enough that the event becomes visible on later levels. -/
theorem low_of_eventually (hp : IsCond p)
    (h : ∀ s ∈ tree p, s ∈ B → ∀ᶠ j in atTop, ∀ t : Str, s <+: t → j ≤ t.length → t ∈ C j)
    (hl : ∀ j, Low p (C j) a) : Low p B a := by
  classical
  intro k
  have hm := hp.nearlyFair.toIsMass
  have he : ∀ᶠ j in atTop, ∀ s : Str, s.length = k → s ∈ tree p → s ∈ B →
      ∀ t : Str, s <+: t → j ≤ t.length → t ∈ C j := by
    refine (List.finite_length_eq Bool k).eventually_all.mpr fun s _ ↦ ?_
    by_cases h' : s ∈ tree p ∧ s ∈ B
    · exact (h s h'.1 h'.2).mono fun _ h _ _ ↦ h
    exact .of_forall fun _ hs hb ↦ (h' ⟨hs, hb⟩).elim
  obtain ⟨j, hj⟩ := he.exists
  refine le_trans ?_ (hl j (k + j))
  rw [sumAt_sumAt]
  refine sumAt_le fun s _ hs ↦ ?_
  have h0 := hm.nonneg s
  have h1 : 0 ≤ sumAt ((C j).indicator (mass p)) s j :=
    sumAt_nonneg (indicator_nonneg fun t _ ↦ hm.nonneg t)
  by_cases h' : s ∈ B
  · rw [indicator_of_mem h']
    rcases h0.eq_or_lt with h0 | h0
    · exact h0.symm.trans_le h1
    rw [← hm.sumAt_eq (s := s) (k := j)]
    exact sumAt_le fun t ht hlt ↦
      (indicator_of_mem (hj _ (by simpa using hs) h0 h' t ht (by omega)) _).ge
  rwa [indicator_of_notMem h']

theorem low_geometric (hp : IsCond p) (hc : ∀ q, ∀ t ∈ C q, ∀ u : Str, t <+: u → u ∈ C q)
    (hl : ∀ q ≥ i, Low p (C q) (2⁻¹ ^ q)) :
    Low p {t | ∃ q ≥ i, t ∈ C q} (2 * 2⁻¹ ^ i) := by
  let D (j : ℕ) := {t | ∃ q ≥ i, q < i + j ∧ t ∈ C q}
  have hD (j) : Low p (D j) (2 * 2⁻¹ ^ i - 2 * 2⁻¹ ^ (i+j)) := by
    induction j with
    | zero =>
      have h0 : D 0 = ∅ := Set.eq_empty_of_forall_notMem fun _ ⟨_, h, h', _⟩ ↦ h.not_gt h'
      intro k
      have e := sumAt_mul (C := 0) (f := mass p) (s := []) (k := k)
      simp only [zero_mul] at e
      simp only [h0, indicator_empty, Nat.add_zero, sub_self, zero_mul]
      exact e.le
    | succ j ih =>
      rw [show 2 * (2⁻¹ : ℝ) ^ i - 2 * 2⁻¹ ^ (i+j.succ) =
        (2 * 2⁻¹ ^ i - 2 * 2⁻¹ ^ (i+j)) + 2⁻¹ ^ (i+j) by
          rw [Nat.add_succ, pow_succ _ (i+j)]; ring]
      refine ih.union (hl _ (Nat.le_add_right _ _)) hp ?_
      rintro t ⟨q, h, h', ht⟩
      rcases Nat.lt_or_ge q (i+j) with hq | hq
      exacts [.inl ⟨_, h, hq, ht⟩, .inr ((show q = i+j by omega) ▸ ht)]
  refine low_of_eventually (C := D) hp ?_ fun j ↦
    (hD j).reduce hp (fun _ _ h ↦ h) (sub_le_self _ (by positivity))
  rintro t _ ⟨q, hq, ht⟩
  exact (eventually_gt_atTop q).mono fun j hj u hu _ ↦ ⟨_, hq, by omega, hc q _ ht _ hu⟩

variable {β : Type} {R : β → Set Str} {w : ℕ}

private theorem sum_decisions (hp : IsCond p)
    (hw : ∀ t ∈ tree p, {v | t ∈ R v}.encard ≤ w) (F : Finset β) (s : Str) (k : ℕ) :
    ∑ v ∈ F, sumAt ((R v).indicator (mass p)) s k ≤ w * mass p s := by
  classical
  have hm := hp.nearlyFair.toIsMass
  induction k generalizing s with
  | zero =>
    change ∑ v ∈ F, (R v).indicator (mass p) s ≤ _
    simp only [indicator_apply, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    rcases (hm.nonneg s).eq_or_lt with h | h
    · simp [← h]
    have hs : ((F.filter fun v ↦ s ∈ R v).card : ℕ∞) ≤ w := by
      rw [← Set.encard_coe_eq_coe_finsetCard]
      exact (Set.encard_le_encard fun _ hv ↦ (Finset.mem_filter.mp hv).2).trans (hw s h)
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast hs) h.le
  | succ k ih =>
    simp only [sumAt, Finset.sum_add_distrib]
    exact (add_le_add (ih _) (ih _)).trans_eq (by rw [← mul_add, hm.add])

/-- The large-probability values of an increasing family of decisions have small width. -/
theorem encard_heavy (hp : IsCond p)
    (hr : ∀ v, ∀ t ∈ R v, ∀ u : Str, t <+: u → u ∈ R v)
    (hw : ∀ t ∈ tree p, {v | t ∈ R v}.encard ≤ w) (q : ℕ) :
    {v | ¬ Low p (R v) (2⁻¹ ^ q)}.encard ≤ (w * 2^q : ℕ) := by
  classical
  by_contra h
  obtain ⟨F, hf, hc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt (not_le.mp h))
  have hfin : F.Finite := Set.finite_of_encard_eq_coe (k := w * 2^q + 1) (by rw [hc]; norm_cast)
  have he : ∀ᶠ k in atTop, ∀ v ∈ F,
      2⁻¹ ^ q * mass p [] ≤ sumAt ((R v).indicator (mass p)) [] k := by
    refine hfin.eventually_all.mpr fun v hv ↦ ?_
    obtain ⟨l, hl⟩ := not_forall.mp (hf hv)
    exact (eventually_ge_atTop l).mono fun k hk ↦
      (le_of_not_ge hl).trans (mono_level hp.nearlyFair.toIsMass (hr v) hk)
  obtain ⟨k, hk⟩ := he.exists
  have h1 := (Finset.sum_le_sum (s := hfin.toFinset)
    fun v hv ↦ hk v (hfin.mem_toFinset.mp hv)).trans (sum_decisions hp hw _ [] k)
  rw [Finset.sum_const, nsmul_eq_mul, ← mul_assoc] at h1
  have h2 := le_of_mul_le_mul_right h1 hp.pos
  rw [inv_pow, ← div_eq_mul_inv, div_le_iff₀ (by positivity)] at h2
  have h3 : hfin.toFinset.card ≤ w * 2^q := by exact_mod_cast h2
  have h4 : hfin.toFinset.card = w * 2^q + 1 := by
    rw [hfin.encard_eq_coe_toFinset_card] at hc
    exact_mod_cast hc
  omega

end TopologyByExample.MeasuredTrees
