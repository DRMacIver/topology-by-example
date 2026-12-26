/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Constructions
public import Mathlib.Topology.Algebra.InfiniteSum.Defs
public import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Tactic

/-!
# An open map of a countable power of the line which fades at the end of the parameter interval

For a parameter `h ≥ 0` and two real sequences `τ`, `c` we define a real number
`fade h τ c`, continuous in all variables, which is zero for `h = 0`. For `h > 0` it is
`v / (1 + B |v|)`, where `v` is the locally finite sum of `max 0 (1 - h k) c k` and `B` is the
locally finite sum of `max 0 (1 - h (k + |τ k|))`.

For fixed `h > 0` every real number is a value. Moreover the map `(h, τ, c) ↦ (h, fade h τ c)` is
open onto the set of all `(h, φ)` with `φ = 0` whenever `h = 0`. The reason near `h = 0` is that
prescribing the first `N` entries of `τ` still allows `B ≤ N`, by making the other entries large,
while the value `v` can be adjusted with the entry `c N`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Finset

namespace TopologyByExample.OpenProblems.Resolved.FadingScale

/-- The damping sum. -/
noncomputable def damp (h : ℝ) (τ : ℕ → ℝ) : ℝ := ∑' k : ℕ, max 0 (1 - h * (k + |τ k|))

/-- The linear sum. -/
noncomputable def lin (h : ℝ) (c : ℕ → ℝ) : ℝ := ∑' k : ℕ, max 0 (1 - h * k) * c k

/-- The fading function. -/
noncomputable def fade (h : ℝ) (τ c : ℕ → ℝ) : ℝ :=
  if h = 0 then 0 else lin h c / (1 + damp h τ * |lin h c|)

theorem fade_zero (τ c : ℕ → ℝ) : fade 0 τ c = 0 := by simp [fade]

private theorem damp_eq {h : ℝ} (h0 : 0 ≤ h) {M : ℕ} (hM : 1 ≤ h * M) (τ : ℕ → ℝ) :
    damp h τ = ∑ k ∈ range M, max 0 (1 - h * (k + |τ k|)) := by
  refine tsum_eq_sum fun k hk ↦ max_eq_left ?_
  have hk' : (M : ℝ) ≤ k := by exact_mod_cast not_lt.1 (mt mem_range.2 hk)
  have h1 : h * M ≤ h * (k + |τ k|) :=
    mul_le_mul_of_nonneg_left (hk'.trans (le_add_of_nonneg_right (abs_nonneg _))) h0
  linarith

private theorem lin_eq {h : ℝ} (h0 : 0 ≤ h) {M : ℕ} (hM : 1 ≤ h * M) (c : ℕ → ℝ) :
    lin h c = ∑ k ∈ range M, max 0 (1 - h * k) * c k := by
  refine tsum_eq_sum fun k hk ↦ ?_
  have hk' : (M : ℝ) ≤ k := by exact_mod_cast not_lt.1 (mt mem_range.2 hk)
  have h1 : h * M ≤ h * k := mul_le_mul_of_nonneg_left hk' h0
  rw [max_eq_left (by linarith), zero_mul]

private theorem exists_large {h : ℝ} (h0 : 0 < h) (N : ℕ) : ∃ M : ℕ, N < M ∧ 1 ≤ h * M := by
  obtain ⟨M, hM⟩ := exists_nat_ge (1 / h)
  refine ⟨max M (N + 1), by omega, ?_⟩
  have h1 : (M : ℝ) ≤ (max M (N + 1) : ℕ) := by exact_mod_cast le_max_left _ _
  have h2 := (div_le_iff₀' h0).1 (hM.trans h1)
  exact h2

private theorem damp_nonneg (h : ℝ) (τ : ℕ → ℝ) : 0 ≤ damp h τ :=
  tsum_nonneg fun _ ↦ le_max_left _ _

section Continuity

variable {Z : Type*} [TopologicalSpace Z] {h : Z → ℝ} {τ c : Z → ℕ → ℝ}

private theorem eventually_large (hh : Continuous h) {z : Z} (hz : 0 < h z) :
    ∃ M : ℕ, ∀ᶠ y in 𝓝 z, 0 < h y ∧ 1 ≤ h y * M := by
  obtain ⟨M, -, hM⟩ := exists_large (half_pos hz) 0
  refine ⟨M, ?_⟩
  filter_upwards [hh.continuousAt.eventually (lt_mem_nhds (half_lt_self hz))] with y hy
  exact ⟨(half_pos hz).trans hy, hM.trans (mul_le_mul_of_nonneg_right hy.le (Nat.cast_nonneg _))⟩

private theorem continuousAt_damp (hh : Continuous h) (hτ : Continuous τ) {z : Z} (hz : 0 < h z) :
    ContinuousAt (fun y ↦ damp (h y) (τ y)) z := by
  obtain ⟨M, hM⟩ := eventually_large hh hz
  have hc : Continuous fun y ↦ ∑ k ∈ range M, max 0 (1 - h y * (k + |τ y k|)) :=
    continuous_finsetSum _ fun k _ ↦ continuous_const.max (continuous_const.sub
      (hh.mul (continuous_const.add ((continuous_apply k).comp hτ).abs)))
  refine hc.continuousAt.congr ?_
  filter_upwards [hM] with y hy
  exact (damp_eq hy.1.le hy.2 _).symm

private theorem continuousAt_lin (hh : Continuous h) (hc : Continuous c) {z : Z} (hz : 0 < h z) :
    ContinuousAt (fun y ↦ lin (h y) (c y)) z := by
  obtain ⟨M, hM⟩ := eventually_large hh hz
  have hc' : Continuous fun y ↦ ∑ k ∈ range M, max 0 (1 - h y * k) * c y k :=
    continuous_finsetSum _ fun k _ ↦ (continuous_const.max (continuous_const.sub
      (hh.mul continuous_const))).mul ((continuous_apply k).comp hc)
  refine hc'.continuousAt.congr ?_
  filter_upwards [hM] with y hy
  exact (lin_eq hy.1.le hy.2 _).symm

/-- The fading function is continuous. -/
theorem continuous_fade (hh : Continuous h) (h0 : ∀ z, 0 ≤ h z) (hτ : Continuous τ)
    (hc : Continuous c) : Continuous fun z ↦ fade (h z) (τ z) (c z) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  rcases (h0 z).lt_or_eq with hz | hz
  · have hd := continuousAt_damp hh hτ hz
    have hl := continuousAt_lin hh hc hz
    have : ContinuousAt (fun y ↦ lin (h y) (c y) /
        (1 + damp (h y) (τ y) * |lin (h y) (c y)|)) z :=
      hl.div (continuousAt_const.add (hd.mul hl.abs))
        (by have := mul_nonneg (damp_nonneg (h z) (τ z)) (abs_nonneg (lin (h z) (c z))); positivity)
    refine this.congr ?_
    filter_upwards [hh.continuousAt.eventually (lt_mem_nhds hz)] with y hy
    rw [fade, ite_eq_right hy.ne']
  · rw [ContinuousAt, ← hz, fade_zero, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨M, hM⟩ := exists_nat_gt (2 / ε)
    have hM0 : (0 : ℝ) < M := (by positivity : 0 < 2 / ε).trans hM
    have hev : ∀ᶠ y in 𝓝 z, ∀ k ∈ range M, h y * (k + |τ y k|) < 1 / 2 := by
      refine (Finset.eventually_all _).2 fun k _ ↦ ?_
      have hk : Continuous fun y ↦ h y * (k + |τ y k|) :=
        hh.mul (continuous_const.add ((continuous_apply k).comp hτ).abs)
      refine hk.continuousAt.eventually (gt_mem_nhds ?_)
      simp only [← hz, zero_mul]
      norm_num
    filter_upwards [hev] with y hy
    rw [Real.dist_eq, sub_zero]
    rcases (h0 y).lt_or_eq with hy0 | hy0
    swap
    · rw [← hy0, fade_zero, abs_zero]
      exact hε
    obtain ⟨M', hMM', hM'⟩ := exists_large hy0 M
    have hB : (M : ℝ) / 2 ≤ damp (h y) (τ y) := by
      rw [damp_eq hy0.le hM']
      calc (M : ℝ) / 2 = ∑ k ∈ range M, (1 / 2 : ℝ) := by
            rw [sum_const, card_range, nsmul_eq_mul]; ring
        _ ≤ ∑ k ∈ range M, max 0 (1 - h y * (k + |τ y k|)) :=
            sum_le_sum fun k hk ↦ le_max_of_le_right (by linarith [hy k hk])
        _ ≤ _ := sum_le_sum_of_subset_of_nonneg (range_subset_range.2 hMM'.le)
            fun _ _ _ ↦ le_max_left _ _
    rw [fade, ite_eq_right hy0.ne']
    set B := damp (h y) (τ y)
    set v := lin (h y) (c y)
    have hBpos : 0 < B := (half_pos hM0).trans_le hB
    have hden : 0 < 1 + B * |v| := by positivity
    rw [abs_div, abs_of_pos hden, div_lt_iff₀ hden]
    have h1 : 1 < ε * B := by
      have := (div_lt_iff₀ hε).1 hM
      nlinarith
    nlinarith [abs_nonneg v]

end Continuity

/-! ### Solving for the value -/

private theorem solve {B φ : ℝ} (h : B * |φ| < 1) :
    φ / (1 - B * |φ|) / (1 + B * |φ / (1 - B * |φ|)|) = φ := by
  have h1 : 0 < 1 - B * |φ| := by linarith
  rw [abs_div, abs_of_pos h1]
  have h2 : 1 + B * (|φ| / (1 - B * |φ|)) = 1 / (1 - B * |φ|) := by
    field_simp
    ring
  rw [h2]
  field_simp

private theorem unsolve {B v : ℝ} (hB : 0 ≤ B) :
    B * |v / (1 + B * |v|)| < 1 ∧
      v / (1 + B * |v|) / (1 - B * |v / (1 + B * |v|)|) = v := by
  have h1 : 0 < 1 + B * |v| := by positivity
  rw [abs_div, abs_of_pos h1]
  have h2 : 1 - B * (|v| / (1 + B * |v|)) = 1 / (1 + B * |v|) := by
    field_simp
    ring
  refine ⟨?_, by rw [h2]; field_simp⟩
  have : 0 < 1 / (1 + B * |v|) := by positivity
  linarith

private theorem lin_update {h : ℝ} (h0 : 0 < h) (c : ℕ → ℝ) (N : ℕ) (x : ℝ) :
    lin h (Function.update c N x) = lin h c + max 0 (1 - h * N) * (x - c N) := by
  obtain ⟨M, hNM, hM⟩ := exists_large h0 N
  rw [lin_eq h0.le hM, lin_eq h0.le hM, ← sub_eq_iff_eq_add', ← sum_sub_distrib,
    sum_eq_single N]
  · rw [Function.update_self]; ring
  · intro k _ hk
    rw [Function.update_of_ne hk, sub_self]
  · intro hN
    exact absurd (mem_range.2 hNM) hN

/-- Prescribing finitely many entries still allows all values that are not too large. -/
theorem exists_fade_eq {h : ℝ} (h0 : 0 < h) (τ c : ℕ → ℝ) {N : ℕ} (hN : h * N < 1) {φ : ℝ}
    (hφ : N * |φ| < 1) : ∃ τ' c' : ℕ → ℝ, (∀ k < N, τ' k = τ k ∧ c' k = c k) ∧
      fade h τ' c' = φ := by
  let τ' : ℕ → ℝ := fun k ↦ if k < N then τ k else 1 / h
  obtain ⟨M, hNM, hM⟩ := exists_large h0 N
  have hB : damp h τ' ≤ N := by
    rw [damp_eq h0.le hM]
    calc ∑ k ∈ range M, max 0 (1 - h * (k + |τ' k|))
        ≤ ∑ k ∈ range M, if k < N then (1 : ℝ) else 0 := sum_le_sum fun k _ ↦ ?_
      _ = N := by
        rw [← sum_filter]
        have : (range M).filter (· < N) = range N := by
          ext k
          simp only [mem_filter, Finset.mem_range]
          omega
        rw [this]
        simp
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    split_ifs with hk
    · refine max_le zero_le_one ?_
      have := mul_nonneg h0.le (add_nonneg hk0 (abs_nonneg (τ' k)))
      linarith
    · refine max_le le_rfl ?_
      simp only [τ', ite_eq_right hk, abs_of_pos (one_div_pos.2 h0), mul_add,
        mul_one_div_cancel h0.ne']
      have := mul_nonneg h0.le hk0
      linarith
  have hlt : damp h τ' * |φ| < 1 := (mul_le_mul_of_nonneg_right hB (abs_nonneg _)).trans_lt hφ
  set v := φ / (1 - damp h τ' * |φ|) with hv
  have hco : 0 < 1 - h * N := by linarith
  refine ⟨τ', Function.update c N (c N + (v - lin h c) / (1 - h * N)), fun k hk ↦
    ⟨ite_eq_left hk, Function.update_of_ne hk.ne _ _⟩, ?_⟩
  have hl : lin h (Function.update c N (c N + (v - lin h c) / (1 - h * N))) = v := by
    rw [lin_update h0, max_eq_right hco.le]
    field_simp
    ring
  rw [fade, ite_eq_right h0.ne', hl]
  exact solve hlt

/-- The map `(h, τ, c) ↦ (h, fade h τ c)` is open onto its range. -/
theorem eventually_exists_fade_eq {h : ℝ} (h0 : 0 ≤ h) (τ c : ℕ → ℝ) (N : ℕ) {ε : ℝ}
    (hε : 0 < ε) : ∀ᶠ p : ℝ × ℝ in 𝓝 (h, fade h τ c), 0 ≤ p.1 → (p.1 = 0 → p.2 = 0) →
      ∃ τ' c' : ℕ → ℝ, (∀ k < N, |τ' k - τ k| < ε ∧ |c' k - c k| < ε) ∧
        fade p.1 τ' c' = p.2 := by
  rcases h0.lt_or_eq with h0 | rfl
  · have hf : fade h τ c = lin h c / (1 + damp h τ * |lin h c|) := ite_eq_right h0.ne'
    obtain ⟨h1, h2⟩ := unsolve (v := lin h c) (damp_nonneg h τ)
    rw [← hf] at h1 h2
    have hd : ContinuousAt (fun p : ℝ × ℝ ↦ damp p.1 τ) (h, fade h τ c) :=
      continuousAt_damp continuous_fst continuous_const h0
    have hl : ContinuousAt (fun p : ℝ × ℝ ↦ lin p.1 c) (h, fade h τ c) :=
      continuousAt_lin continuous_fst continuous_const h0
    have hm : ContinuousAt (fun p : ℝ × ℝ ↦ damp p.1 τ * |p.2|) (h, fade h τ c) :=
      hd.mul continuous_snd.continuousAt.abs
    have hx : ContinuousAt (fun p : ℝ × ℝ ↦ p.2 / (1 - damp p.1 τ * |p.2|) - lin p.1 c)
        (h, fade h τ c) :=
      (continuous_snd.continuousAt.div (continuousAt_const.sub hm)
        (by change 1 - damp h τ * |fade h τ c| ≠ 0; linarith)).sub hl
    have hx0 : fade h τ c / (1 - damp h τ * |fade h τ c|) - lin h c = 0 := by
      rw [h2, sub_self]
    filter_upwards [continuous_fst.continuousAt.eventually (lt_mem_nhds h0),
      hm.eventually (gt_mem_nhds h1),
      hx.eventually (Metric.ball_mem_nhds _ hε)] with p hp1 hp2 hp3 _ _
    rw [hx0, Real.dist_eq, sub_zero] at hp3
    set d := p.2 / (1 - damp p.1 τ * |p.2|) - lin p.1 c with hd
    refine ⟨τ, Function.update c 0 (c 0 + d), fun k _ ↦ ⟨by simpa using hε, ?_⟩, ?_⟩
    · rcases eq_or_ne k 0 with rfl | hk
      · rw [Function.update_self, add_sub_cancel_left]
        exact hp3
      · rw [Function.update_of_ne hk, sub_self, abs_zero]
        exact hε
    · have hl' : lin p.1 (Function.update c 0 (c 0 + d)) = p.2 / (1 - damp p.1 τ * |p.2|) := by
        rw [lin_update hp1, hd]
        simp
      rw [fade, ite_eq_right (ne_of_gt hp1), hl']
      exact solve hp2
  · have e1 : ContinuousAt (fun p : ℝ × ℝ ↦ p.1 * N) (0, fade 0 τ c) := by fun_prop
    have e2 : ContinuousAt (fun p : ℝ × ℝ ↦ N * |p.2|) (0, fade 0 τ c) := by fun_prop
    filter_upwards [e1.eventually (gt_mem_nhds (show (0 : ℝ) * N < 1 by simp)),
      e2.eventually (gt_mem_nhds (show (N : ℝ) * |fade 0 τ c| < 1 by simp [fade_zero]))]
      with p hp1 hp2 hp hp0
    rcases hp.lt_or_eq with hp | hp
    · obtain ⟨τ', c', h1, h2⟩ := exists_fade_eq hp τ c hp1 hp2
      exact ⟨τ', c', fun k hk ↦ by simp [h1 k hk, hε], h2⟩
    · refine ⟨τ, c, fun k _ ↦ by simp [hε], ?_⟩
      rw [← hp, fade_zero, hp0 hp.symm]

/-- For a positive parameter every real number is a value. -/
theorem exists_fade_eq_of_imp {h : ℝ} (h0 : 0 ≤ h) {φ : ℝ} (hφ : h = 0 → φ = 0) :
    ∃ τ c : ℕ → ℝ, fade h τ c = φ := by
  rcases h0.lt_or_eq with h0 | rfl
  · obtain ⟨τ, c, -, h⟩ := exists_fade_eq h0 0 0 (N := 0) (φ := φ) (by simp) (by simp)
    exact ⟨τ, c, h⟩
  · exact ⟨0, 0, by rw [fade_zero, hφ rfl]⟩

end TopologyByExample.OpenProblems.Resolved.FadingScale

end
