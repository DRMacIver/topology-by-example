/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.First
import TopologyByExample.Forcing.Arithmetic.Choice
import TopologyByExample.Forcing.MeasuredTrees.Rates.Heavy

/-!
# Avoiding finite lists of value tests

Group the even and odd columns separately. Each of the two columns at
place n has at most 2n + 2 alternatives. Combining them costs a factor
of at most 2ⁿ in weight for n ≥ 3, and a narrow factor in width.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PointKept RandomKept PartitionTight RandomGuess Filter
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {y : ℕ → Bool} {S : ℕ → Set ℕ} {e d n m : ℕ}

private def Covers (a b : Test) := (∀ s ∈ a.1, s ∈ b.1) ∧ (∀ z ∈ a.2, z ∈ b.2)

private theorem two_bound (hn : 3 ≤ n) : 2 * n + 2 ≤ 2^n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n _ ih => rw [pow_succ]; omega

private theorem exists_comb {B : Set Test} (he : e ≤ d)
    (hd : ∀ q ≥ d, (q + 1) * maxWidth e q ≤ maxWidth d q)
    (hm : 2 * n ≤ m) (hm' : m ≤ 2 * n + 1)
    (hB : ∀ t ∈ B, Small e m t) (hb : B.encard ≤ (↑(m + 1) : ℕ∞)) :
    ∃ t, Small d n t ∧ (3 ≤ n → ∀ a ∈ B, Covers a t) := by
  classical
  by_cases hn : 3 ≤ n
  swap
  · exact ⟨_, small_empty _ _, fun h ↦ (hn h).elim⟩
  have hf := Set.finite_of_encard_le_coe hb
  let ts := hf.toFinset.toList
  have ht (a) : a ∈ ts ↔ a ∈ B := by simp [ts]
  have hlen : ts.length ≤ m+1 := by
    rw [hf.encard_eq_coe_toFinset_card, Nat.cast_le] at hb
    simpa [ts] using hb
  have hs (a) (ha : a ∈ ts) := hB a ((ht a).mp ha)
  have hlev (q s v) (h : (q,s,v) ∈ (comb ts).2) : m ≤ q ∧ v < CreatureQSet.Num.P q := by
    obtain ⟨a, ha, h'⟩ := List.mem_flatMap.mp h
    exact (hs a ha).level _ _ _ h'
  refine ⟨comb ts, ⟨?_, fun q s v h ↦ ⟨by have := (hlev q s v h).1; omega,
    (hlev q s v h).2⟩, fun q hq w ↦ ?_⟩, ?_⟩
  · have hl : (ts.length : ℝ≥0∞) ≤ 2 ^ n := by
      have h : ts.length ≤ 2 ^ n := by have := two_bound hn; omega
      exact_mod_cast h
    refine (weight_comb_le fun a ha ↦ (hs a ha).weight.trans
      (pow_le_pow_of_le_one zero_le (by simp) hm)).trans ((mul_le_mul_left hl _).trans_eq ?_)
    rw [two_mul, pow_add, ← mul_assoc, ← mul_pow, ENNReal.mul_inv_cancel (by simp) (by simp),
      one_pow, one_mul]
  · rcases Nat.lt_or_ge q m with h | h
    · have he : fib (comb ts) q w = ∅ := Set.eq_empty_of_forall_notMem
        fun v ⟨s, hv, _⟩ ↦ h.not_ge (hlev q s v hv).1
      simp [he]
    refine (encard_comb_le (E := fun _ ↦ e) fun i t hi ↦
      (hs t (List.mem_of_getElem? hi)).width q (he.trans hq) w).trans (Nat.cast_le.mpr ?_)
    simpa using (Nat.mul_le_mul_right (maxWidth e q) (show ts.length ≤ q+1 by omega)).trans
      (hd q hq)
  exact fun _ a ha ↦ ⟨fun _ h ↦ List.mem_flatMap.mpr ⟨a, (ht _).mpr ha, h⟩,
    fun _ h ↦ List.mem_flatMap.mpr ⟨a, (ht _).mpr ha, h⟩⟩

theorem Free.avoid_options (h : Free 𝒩 y S) (ha : ArithClosed 𝒩)
    {B : ℕ → ℕ → Set Test} (hB : Ar 𝒩 fun p : ℕ × ℕ × Test ↦ p.2.2 ∈ B p.1 p.2.1)
    (hs : ∀ i m, ∀ t ∈ B i m, Small e m t)
    (hb : ∀ i m, (B i m).encard ≤ (↑(m + 1) : ℕ∞)) :
    ∀ᶠ i in atTop, ∀ m ≥ 2 * i, ∀ t ∈ B (2 * i) m, ¬ Bad y S t := by
  obtain ⟨d, he, hd⟩ := (MeasuredTrees.narrow_succ.mul (narrow_width e)).exists_le_width e
  have hp (r : ℕ) (hr : r ≤ 1) : ∀ᶠ i in atTop, ∀ n ≥ i,
      ∀ t ∈ B (2 * i) (2 * n + r), ¬ Bad y S t := by
    let R (p : ℕ × ℕ) (t : Test) := Small d p.2 t ∧
      (3 ≤ p.2 → ∀ a ∈ B (2 * p.1) (2 * p.2 + r), Covers a t)
    have hR : Ar 𝒩 fun p : (ℕ × ℕ) × Test ↦ R p.1 p.2 := by
      obtain ⟨Z, hZ, hz⟩ : ∃ Z, Ar 𝒩 Z ∧ ∀ i n t, t ∈ B i n ↔ Z (i,n,t) :=
        ⟨_, hB, fun _ _ _ ↦ Iff.rfl⟩
      refine Ar.and ha ((ar_small ha).comp ha
        (f := fun p : (ℕ × ℕ) × Test ↦ (d,p.1.2,p.2)) (by arith ha)) ?_
      simp only [hz, Covers, two_mul]
      arith ha [hZ]
    obtain ⟨g, hg, hg'⟩ := exists_fun ha (R := R) hR fun p ↦
      exists_comb he hd (Nat.le_add_right _ r) (by omega) (hs _ _) (hb _ _)
    obtain ⟨k, hk⟩ := h d (fun i n ↦ g (i,n)) hg (fun i n ↦ (hg' (i,n)).1)
    filter_upwards [eventually_ge_atTop k, eventually_ge_atTop 3] with i hi hi' n hn t ht hbad
    apply hk i hi n hn
    have hc := (hg' (i,n)).2 (hi'.trans hn) t ht
    rcases hbad with ⟨s, hs, he⟩ | ⟨q, s, v, hv, he, hb⟩
    · exact .inl ⟨_, hc.1 _ hs, he⟩
    exact .inr ⟨_, _, _, hc.2 _ hv, he, hb⟩
  filter_upwards [hp 0 (by decide), hp 1 le_rfl] with i h0 h1 m hm
  rcases Nat.mod_two_eq_zero_or_one m with h | h
  · simpa only [show 2 * (m / 2) + 0 = m by omega] using h0 (m / 2) (by omega)
  simpa only [show 2 * (m / 2) + 1 = m by omega] using h1 (m / 2) (by omega)

end TopologyByExample.Forcing.MeasuredQSet
