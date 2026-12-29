/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Sign
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Choosing a guide from finitely many sign changes

Each sign change on a compact set avoiding zero costs a fixed distance.
Induct on the available distance and insert one simple root at an
actual zero of the given function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {f : ℝ → ℝ} {K : Set ℝ}

private theorem const_guide {c : ℝ} (hc : c ≠ 0) (h : ∀ x ∈ K, 0 < f x * c) :
    Guide f (fun _ ↦ c) K := by
  exact ⟨continuous_const, by simp [hc], h, fun _ h ↦ (hc h).elim,
    fun _ h ↦ (hc h).elim, fun _ h ↦ (hc h).elim⟩

private theorem first_change (hf : Continuous f) (hk : IsCompact K)
    (hn : ∀ x ∈ K, f x ≠ 0) {a : ℝ} (ha : IsLeast K a)
    (he : (K ∩ {x | f x * f a ≤ 0}).Nonempty) :
    ∃ b ∈ K, a ≤ b ∧ f b * f a < 0 ∧
      ∃ r, a < r ∧ r < b ∧ f r = 0 ∧
        ∀ x ∈ K, x < b → x < r ∧ f x * f b < 0 := by
  obtain ⟨b, hb⟩ := (hk.inter_right
    (isClosed_le (hf.mul continuous_const) continuous_const)).exists_isLeast he
  have hb' : f b * f a < 0 :=
    lt_of_le_of_ne hb.1.2 (mul_ne_zero (hn _ hb.1.1) (hn _ ha.1))
  have h (x) (hx : x ∈ K) (hxb : x < b) : 0 < f x * f a :=
    lt_of_not_ge fun h ↦ hxb.not_ge (hb.2 ⟨hx, h⟩)
  have hp (x) (hx : x ∈ K) (hxb : x < b) : f x * f b < 0 := by
    have h' := h _ hx hxb
    rcases mul_pos_iff.mp h' with hp | hp <;>
      rcases mul_neg_iff.mp hb' with hn | hn <;>
      first | exact mul_neg_of_pos_of_neg hp.1 hn.1 | exact mul_neg_of_neg_of_pos hp.1 hn.1 |
        linarith
  let A := (K ∩ Iic b) ∩ {x | 0 ≤ f x * f a}
  have hc : IsCompact A := (hk.inter_right isClosed_Iic).inter_right
    (isClosed_le continuous_const (hf.mul continuous_const))
  obtain ⟨c, hmax⟩ := hc.exists_isGreatest
    ⟨a, ⟨ha.1, ha.2 hb.1.1⟩, show 0 ≤ f a * f a from mul_self_nonneg _⟩
  have hcb : c < b := lt_of_le_of_ne hmax.1.1.2 fun he ↦
    hb'.not_ge (he ▸ hmax.1.2)
  obtain ⟨r, hr, hr₀⟩ := sign_crossing hf hcb.le (hp _ hmax.1.1.1 hcb)
  refine ⟨b, hb.1.1, ha.2 hb.1.1, hb', r, lt_of_le_of_lt (ha.2 hmax.1.1.1) hr.1,
    hr.2, hr₀, fun x hx hxb ↦ ?_⟩
  exact ⟨lt_of_le_of_lt (hmax.2 ⟨⟨hx, hxb.le⟩, (h _ hx hxb).le⟩) hr.1, hp _ hx hxb⟩

private theorem guide_aux (hf : Continuous f) {δ : ℝ} (n : ℕ) (hk : IsCompact K)
    (hn : ∀ x ∈ K, f x ≠ 0)
    (hd : ∀ x ∈ K, ∀ y ∈ K, x ≤ y → f y * f x < 0 → δ ≤ y - x)
    (hb : ∀ x ∈ K, ∀ y ∈ K, y - x < n * δ) : ∃ q, Guide f q K := by
  induction n generalizing K with
  | zero =>
    have h : K = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦ by
      simpa using hb x hx x hx
    exact ⟨_, const_guide one_ne_zero (by simp [h])⟩
  | succ n ih =>
    rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨_, const_guide one_ne_zero (by simp)⟩
    obtain ⟨a, ha⟩ := hk.exists_isLeast hne
    by_cases he : (K ∩ {x | f x * f a ≤ 0}).Nonempty
    · obtain ⟨b, hb', hab, hba, r, hr, hr', hz, hs⟩ := first_change hf hk hn ha he
      have h₁ := hd _ ha.1 _ hb' hab hba
      have h₂ (x) (hx : x ∈ K ∩ Ici b) (y) (hy : y ∈ K ∩ Ici b) :
          y - x < n * δ := by
        have h := hb _ ha.1 _ hy.1
        rw [Nat.cast_succ, add_mul, one_mul] at h
        linarith only [h, h₁, show b ≤ x from hx.2]
      obtain ⟨q, hg⟩ := ih (hk.inter_right isClosed_Ici) (fun x hx ↦ hn x hx.1)
        (fun x hx y hy ↦ hd x hx.1 y hy.1) h₂
      exact ⟨_, hg.extend ha.1 hb' hr hr' hz hs⟩
    exact ⟨_, const_guide (hn _ ha.1) (fun x hx ↦ lt_of_not_ge fun h ↦ he ⟨x, hx, h⟩)⟩

/-- Admit a continuous guide taking the correct signs on any prescribed
compact set avoiding the zeros of the original function. -/
theorem exists_guide (hf : Continuous f) (hk : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) (hn : ∀ x ∈ K, ε ≤ |f x|) : ∃ q, Guide f q K := by
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous hf.continuousOn) ε hε
  obtain ⟨r, _, hr⟩ := hk.isBounded.subset_ball_lt 0 0
  obtain ⟨n, h⟩ := exists_nat_gt (2*r/δ)
  refine guide_aux hf (δ := δ) n hk (fun x hx ↦ abs_pos.mp (hε.trans_le (hn x hx))) ?_ ?_
  · intro x hx y hy hxy hs
    by_contra! he
    have hc := hu x hx y hy (by rwa [Real.dist_eq, abs_sub_comm, abs_of_nonneg
      (sub_nonneg.mpr hxy)])
    rw [Real.dist_eq, abs_lt] at hc
    rcases mul_neg_iff.mp hs with hp | hp
    · have h' := hn x hx
      rw [abs_of_neg hp.2] at h'
      linarith
    have h' := hn x hx
    rw [abs_of_pos hp.2] at h'
    linarith
  intro x hx y hy
  have h₁ := hr hx
  have h₂ := hr hy
  rw [mem_ball, Real.dist_eq, sub_zero, abs_lt] at h₁ h₂
  linarith only [h₁.1, h₂.2, (div_lt_iff₀ hδ).mp h]

end TopologyByExample.FixedPointIndex.Cancellation
