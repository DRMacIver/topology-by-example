/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Readers
import Mathlib.Tactic.Linarith

/-!
# Finite agreements in measured-tree fusion

For a fusion step at place n, the old gaps are small beyond some K. Freeze
at least K levels and ask for the absolute bound on all later gaps. This
sufficient condition for fusion is a bounded formula on the two codes.
Canonical codes record the exact gap sums, so a sufficiently late step
satisfies the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Filter Topology

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N p q : ZFSet.{u}} {k L n : ℕ}

/-- Two conditions have the same masses on the first L levels. -/
def Frozen (p q : ZFSet.{u}) (L : ℕ) := ∀ t : Str, t.length ≤ L → mass q t = mass p t

theorem bounded_frozen (h : ArithModel V θ N) :
    ∃ B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ i j k, BDef N fun ρ ↦ B (ρ i) (ρ j) (ρ k)) ∧
      ∀ p q, IsCond p → IsCond q → ∀ L, B p q (zfNat L) ↔ Frozen p q L := by
  obtain ⟨B, hB, eB⟩ := bounded h (R := fun G U L ↦ ∀ t : Str, t.length ≤ L →
    ∀ r, cut U t r ↔ cut G t r)
    (by unfold cut Has; parith [Primrec.nat_mul, primrec_two_pow])
  refine ⟨B, hB, fun p q hp hq L ↦ (eB _ _ hp.1 hq.1 _).trans ?_⟩
  simp only [cut_iff hp.2, cut_iff hq.2]
  refine forall_congr' fun t ↦ imp_congr_right fun _ ↦ ⟨fun he ↦ ?_, fun e r ↦ ?_⟩
  · rcases lt_trichotomy (mass q t) (mass p t) with h | h | h
    · obtain ⟨r, hl, hu⟩ := exists_rat (hq.nearlyFair.nonneg t) h
      exact (hl.not_ge ((he r).mpr hu.le)).elim
    · exact h
    obtain ⟨r, hl, hu⟩ := exists_rat (hp.nearlyFair.nonneg t) h
    exact (hl.not_ge ((he r).mp hu.le)).elim
  · exact iff_of_eq (congrArg (rat r ≤ ·) e)

/-- The code gives an upper bound of 2⁻ⁿ for the gaps from level K on. -/
def Calm (q : ZFSet.{u}) (n K : ℕ) :=
  (∃ i, i ∈ nums q) ∧ ∀ k ≥ K, ¬ Has (nums q) ([], k + 1) (1, 2 ^ n - 1)

theorem bounded_calm (h : ArithModel V θ N) (n K : ℕ) :
    ∃ B : ZFSet.{u} → Prop, (∀ i, BDef N fun ρ ↦ B (ρ i)) ∧
      ∀ q, IsCond q → (B q ↔ Calm q n K) := by
  obtain ⟨B, hB, eB⟩ := bounded h (R := fun G _ i ↦ (∃ j, j ∈ G) ∧
    ∀ k ≥ i.unpair.2, ¬ Has G ([], k + 1) (1, 2 ^ i.unpair.1 - 1))
    (by unfold Has; parith [Primrec.unpair, primrec_two_pow])
  have hne := h.nonempty
  have he := h.nat (Nat.pair n K)
  have ho := h.omega
  refine ⟨fun q ↦ ∃ i ∈ ZFSet.omega, i = zfNat (Nat.pair n K) ∧ B q q i,
    fun _ ↦ by bdef hne [hB _ _ _], fun q hq ↦ ?_⟩
  simp only [exists_mem_omega, eB _ _ hq.1 hq.1, zfNat_injective.eq_iff,
    exists_eq_left, Nat.unpair_pair, Calm]

private theorem rat_half (n : ℕ) : rat (1, 2 ^ n - 1) = 2⁻¹ ^ n := by
  simp [rat, Nat.cast_sub (Nat.one_le_two_pow (n := n)), inv_pow]

theorem Frozen.gaps {K : ℕ} (h : Frozen p q L) (hL : K ≤ L) (hc : Calm q n K)
    (hq : IsCond q) (k : ℕ) :
    sumAt (gap (mass q)) [] k ≤ sumAt (gap (mass p)) [] k + 2⁻¹ ^ n := by
  by_cases hk : K ≤ k
  · have hg : Laws (nums q) := hq.2.resolve_left (Set.ne_empty_iff_nonempty.mpr hc.1)
    refine ((hg.sum_gap_le_val [] k).trans (hg.val_le (hc.2 _ hk))).trans ?_
    rw [rat_half]
    exact le_add_of_nonneg_left (sumAt_nonneg fun _ ↦ gap_nonneg)
  have hs : sumAt (gap (mass q)) [] k = sumAt (gap (mass p)) [] k := by
    refine sumAt_congr fun t _ ht ↦ ?_
    simp only [List.length_nil, zero_add] at ht
    rw [gap, gap, h _ (by simp; omega), h _ (by simp; omega)]
  exact hs.trans_le (le_add_of_nonneg_right (by positivity))

theorem NearlyFair.exists_calm {m : Str → ℝ} (h : NearlyFair m) (n : ℕ) :
    ∃ K : ℕ, ∀ q : Str → ℝ, NearlyFair q → 0 < q [] →
      (∀ k, sumAt (gap q) [] k ≤ sumAt (gap m) [] k + 2⁻¹ ^ (n+1)) →
      Calm (cond.{u} q) n K := by
  obtain ⟨K, hK⟩ := eventually_atTop.mp (h.tendsto.eventually
    (gt_mem_nhds (show (0 : ℝ) < 2⁻¹ ^ (n+1) by positivity)))
  refine ⟨K, fun q hq h0 hg ↦ ?_⟩
  rw [Calm, cond, nums_natSet]
  refine ⟨Set.ne_empty_iff_nonempty.mp (laws_code hq h0).ne_empty, fun k hk ↦ ?_⟩
  rw [has_code, rat_half, not_le]
  simp only [aux, Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
  have ha := hK k hk
  change sumAt (gap m) [] k < _ at ha
  refine (hg k).trans_lt ?_
  rw [pow_succ] at ha ⊢
  linarith

end TopologyByExample.MeasuredTrees
