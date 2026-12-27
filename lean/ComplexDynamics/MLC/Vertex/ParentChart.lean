/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Linearize
public import MLC.NearTools
public import Mathlib.Analysis.Calculus.ImplicitContDiff
public import Mathlib.Analysis.Complex.BorelCaratheodory
public import Mathlib.NumberTheory.DiophantineApproximation.Basic

@[expose] public section

/-! # Vertex, Parent Chart

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 5. The function `Z` near `μ = 1`, from the chart of the parent -/

/-- A primitive `k`-th root of unity is at distance at least `1/k` from `1`. -/
lemma root_dist {ξ : ℂ} {k : ℕ} (hk : 2 ≤ k) (hξ : IsPrimitiveRoot ξ k) : 1 / (k : ℝ) ≤ ‖ξ - 1‖ := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hn : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  by_contra h
  push Not at h
  rw [lt_div_iff₀ hk0] at h
  have h1 : ∀ j : ℕ, ‖ξ ^ j - 1‖ ≤ j * ‖ξ - 1‖ := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have e : ξ ^ (j + 1) - 1 = ξ ^ j * (ξ - 1) + (ξ ^ j - 1) := by ring
      rw [e]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_pow, hn, one_pow, one_mul]
      push_cast; linarith
  have h2 : ∀ j ∈ Finset.range k, 0 < (ξ ^ j).re := fun j hj => by
    have h3 : ‖ξ ^ j - 1‖ < 1 := by
      refine (h1 j).trans_lt (lt_of_le_of_lt ?_ h)
      rw [mul_comm]; gcongr; exact (Finset.mem_range.1 hj).le
    have h4 := (abs_lt.1 ((abs_re_le_norm _).trans_lt h3)).1
    simp only [sub_re, one_re] at h4; linarith
  have h5 : 0 < (∑ j ∈ Finset.range k, ξ ^ j).re := by
    rw [re_sum]; exact Finset.sum_pos h2 ⟨0, Finset.mem_range.2 (by omega)⟩
  rw [hξ.geom_sum_eq_zero (by omega)] at h5
  simp at h5

/-- The chart of the parent is univalent on `D(ξ, 2κ/k)`. -/
lemma parent_inj {κ : ℝ} (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) {ψp : ℂ → ℂ} (h : Chart.IsChart' κ ψp) {k : ℕ} (hk : 2 ≤ k)
    {ξ : ℂ} (hξ : IsPrimitiveRoot ξ k) : InjOn ψp (ball ξ (2 * κ / k)) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  rcases h with h | rfl
  · refine (h.inj_circle ξ (hξ.norm'_eq_one (by omega))).mono (ball_subset_ball ?_)
    rw [div_le_iff₀ hk0]; nlinarith [hκ.1]
  · intro v hv w hw he
    rw [mem_ball_iff_norm] at hv hw
    have h1 : (v - w) * (2 - (v + w)) = 0 := by simp only [Chart.cardioid] at he; linear_combination 4 * he
    rcases mul_eq_zero.1 h1 with h2 | h2
    · exact sub_eq_zero.1 h2
    · exfalso
      have h3 : 2 * (ξ - 1) = -((v - ξ) + (w - ξ)) := by linear_combination -h2
      have h4 := norm_add_le (v - ξ) (w - ξ)
      rw [← norm_neg, ← h3, norm_mul, Complex.norm_ofNat] at h4
      have h5 := root_dist hk hξ
      have h6 : 2 * κ / k < 1 / k := by gcongr; linarith [hκ.2]
      linarith

/-- **`Z` near `1` and for large `k`** (first step of the proof of Lemma 5.3): `Z = k² log(ψp⁻¹ ∘ ψ / ξ)` on every convex
open set `U ∋ 1` of radius `R` about `1` with `C R ≤ k`. For `k ≥ 3 C` this is the whole disk `D(0, 1 + κ/2)`; for all `k`
it is `D(1, 1/C)`. -/
lemma near {κ : ℝ} (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (ψp ψ : ℂ → ℂ) (k : ℕ) (ξ : ℂ),
    Chart.IsChart' κ ψp → Chart.IsChart κ ψ → 2 ≤ k → IsPrimitiveRoot ξ k → ψ 1 = ψp ξ →
    deriv ψ 1 = -(ξ * deriv ψp ξ) / k ^ 2 → ∀ (U : Set ℂ) (R : ℝ), IsOpen U → (1 : ℂ) ∈ U → U ⊆ ball 0 (1 + κ / 2) →
    (∀ μ ∈ U, ‖μ - 1‖ ≤ R) → C * R ≤ k →
    ∃ Z : ℂ → ℂ, DifferentiableOn ℂ Z U ∧ Z 1 = 0 ∧ deriv Z 1 = -1 ∧ ∀ μ ∈ U, ‖Z μ‖ ≤ C * ‖μ - 1‖ ∧
      ψp (ξ * exp (Z μ / k ^ 2)) = ψ μ ∧ ‖ξ * exp (Z μ / k ^ 2) - ξ‖ ≤ C * ‖μ - 1‖ / k ^ 2 ∧
      ξ * exp (Z μ / k ^ 2) ∈ ball ξ (2 * κ / k) := by
  obtain ⟨A, hA1, hA⟩ := Chart.chart_deriv koebe hκ
  obtain ⟨hκ0, hκ1⟩ := hκ
  have hA0 : 0 < A := by linarith
  have hC5 : 5 * A ^ 2 ≤ 5 * A ^ 2 / κ := by
    rw [le_div_iff₀ hκ0]; exact mul_le_of_le_one_right (by positivity) (by linarith)
  have hC10 : 10 * A ^ 2 ≤ 10 * A ^ 2 / κ := by
    rw [le_div_iff₀ hκ0]; exact mul_le_of_le_one_right (by positivity) (by linarith)
  refine ⟨10 * A ^ 2 / κ, by nlinarith, fun ψp ψ k ξ hp hc hk hξ hroot hder U R hU h1U hUs hR hRk => ?_⟩
  set C := 10 * A ^ 2 / κ
  have hC0 : 0 < C := by positivity
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hξn : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hξ0 : ξ ≠ 0 := norm_pos_iff.1 (by rw [hξn]; exact one_pos)
  set D := ball ξ (2 * κ / k)
  have hr0 : 0 < 2 * κ / k := by positivity
  have hrκ : 2 * κ / k ≤ κ := by rw [div_le_iff₀ hk0]; nlinarith
  have hDsub : D ⊆ ball 0 (1 + κ) := fun w hw => by
    rw [mem_ball_iff_norm] at hw
    rw [mem_ball_zero_iff]
    have := norm_add_le (w - ξ) ξ
    rw [sub_add_cancel, hξn] at this; linarith
  have hpd : DifferentiableOn ℂ ψp D := hp.diff.mono hDsub
  have hpi : InjOn ψp D := parent_inj ⟨hκ0, hκ1⟩ hp hk hξ
  set s := ‖deriv ψp ξ‖
  have hs : 0 < s := koebe.deriv_ne hr0 hpd hpi
  -- the size of `ψ μ - ψ 1`
  have hn1 : ‖(1 : ℂ)‖ < 1 + κ / 2 := by rw [norm_one]; linarith
  have hd1 : ‖deriv ψ 1‖ = s / k ^ 2 := by
    rw [hder, norm_div, norm_neg, norm_mul, hξn, one_mul, norm_pow, Complex.norm_natCast]
  have hinc : ∀ μ ∈ U, ‖ψ μ - ψp ξ‖ ≤ A ^ 2 * (s / k ^ 2) * ‖μ - 1‖ := fun μ hμ => by
    rw [← hroot]
    refine Chart.incr_le hκ0 hc.diff (fun w hw => ?_) hn1 (by simpa using hUs hμ)
    calc _ ≤ A * ‖deriv ψ 0‖ := (hA ψ hc w hw).1
      _ ≤ A * (A * ‖deriv ψ 1‖) := by gcongr; exact (hA ψ hc 1 hn1).2
      _ = _ := by rw [hd1]; ring
  -- the inverse branch
  have hex : ∀ μ ∈ U, ∀ r : ℝ, r ≤ 2 * κ / k → 5 * A ^ 2 * ‖μ - 1‖ / k ^ 2 ≤ r → 0 < r →
      ∃ w ∈ ball ξ r, ψp w = ψ μ := fun μ hμ r hr1 hr2 hr3 => by
    have h2 := koebe.quarter hr3 (hpd.mono (ball_subset_ball hr1)) (hpi.mono (ball_subset_ball hr1))
    refine h2 ?_
    rw [mem_ball_iff_norm]
    rcases eq_or_ne μ 1 with rfl | hne
    · rw [hroot, sub_self, norm_zero]; positivity
    · have h3 : 0 < ‖μ - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 hne)
      calc _ ≤ A ^ 2 * (s / k ^ 2) * ‖μ - 1‖ := hinc μ hμ
        _ < 5 / 4 * (A ^ 2 * (s / k ^ 2) * ‖μ - 1‖) := by
            have : 0 < A ^ 2 * (s / k ^ 2) * ‖μ - 1‖ := by positivity
            linarith
        _ = 5 * A ^ 2 * ‖μ - 1‖ / k ^ 2 * s / 4 := by ring
        _ ≤ _ := by gcongr
  have hsmall : ∀ μ ∈ U, 5 * A ^ 2 * ‖μ - 1‖ / k ^ 2 ≤ κ / (2 * k) := fun μ hμ => by
    have h2 : C * ‖μ - 1‖ ≤ k := le_trans (by gcongr; exact hR μ hμ) hRk
    have h3 : 10 * A ^ 2 * ‖μ - 1‖ ≤ k * κ := by
      have : C * ‖μ - 1‖ = 10 * A ^ 2 * ‖μ - 1‖ / κ := by simp only [C]; ring
      rwa [this, div_le_iff₀ hκ0] at h2
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hκk : κ / (2 * k) < 2 * κ / k := by
    rw [div_lt_div_iff₀ (by positivity) hk0]; nlinarith [mul_pos hκ0 hk0]
  set w : ℂ → ℂ := fun μ => invFunOn ψp D (ψ μ)
  have himg : ∀ μ ∈ U, ψ μ ∈ ψp '' D := fun μ hμ => by
    obtain ⟨v, hv, he⟩ := hex μ hμ _ le_rfl ((hsmall μ hμ).trans hκk.le) hr0
    exact ⟨v, hv, he⟩
  have hwD : ∀ μ ∈ U, w μ ∈ D := fun μ hμ => invFunOn_mem (himg μ hμ)
  have hwe : ∀ μ ∈ U, ψp (w μ) = ψ μ := fun μ hμ => invFunOn_eq (himg μ hμ)
  have hwn : ∀ μ ∈ U, ‖w μ - ξ‖ ≤ 5 * A ^ 2 * ‖μ - 1‖ / k ^ 2 := fun μ hμ => by
    refine le_of_forall_pos_lt_add fun e he => ?_
    obtain ⟨v, hv, hve⟩ := hex μ hμ (min (2 * κ / k) (5 * A ^ 2 * ‖μ - 1‖ / k ^ 2 + e)) (min_le_left _ _)
      (le_min ((hsmall μ hμ).trans hκk.le) (by linarith)) (lt_min hr0 (by positivity))
    have hvw : v = w μ := hpi (ball_subset_ball (min_le_left _ _) hv) (hwD μ hμ) (hve.trans (hwe μ hμ).symm)
    rw [mem_ball_iff_norm, hvw] at hv
    exact hv.trans_le (min_le_right _ _)
  have hw1 : w 1 = ξ := by
    have := hwn 1 h1U
    rw [sub_self, norm_zero, mul_zero, zero_div] at this
    exact sub_eq_zero.1 (norm_le_zero_iff.1 this)
  have hψa : ∀ μ ∈ U, DifferentiableAt ℂ ψ μ := fun μ hμ =>
    hc.diff.differentiableAt (isOpen_ball.mem_nhds (ball_subset_ball (by linarith) (hUs hμ)))
  have hp0 : ∀ v ∈ D, deriv ψp v ≠ 0 := fun v hv => Koebe.deriv_ne_zero_of_injOn isOpen_ball hpd hpi hv
  have hwd : ∀ μ ∈ U, HasDerivAt w ((deriv ψp (w μ))⁻¹ * deriv ψ μ) μ := fun μ hμ => by
    have h2 := Chart.hasDerivAt_invFunOn isOpen_ball hpd hpi (hwD μ hμ) (hp0 _ (hwD μ hμ))
    exact h2.comp_of_eq μ (hψa μ hμ).hasDerivAt (hwe μ hμ)
  -- the logarithm
  have hq : ∀ μ ∈ U, ‖w μ / ξ - 1‖ ≤ 5 * A ^ 2 * ‖μ - 1‖ / k ^ 2 := fun μ hμ => by
    have : w μ / ξ - 1 = (w μ - ξ) / ξ := by field_simp
    rw [this, norm_div, hξn, div_one]; exact hwn μ hμ
  have hq4 : ∀ μ ∈ U, ‖w μ / ξ - 1‖ ≤ 1 / 2 := fun μ hμ => by
    refine ((hq μ hμ).trans (hsmall μ hμ)).trans ?_
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hslit : ∀ μ ∈ U, w μ / ξ ∈ slitPlane := fun μ hμ => by
    refine Or.inl ?_
    have := (abs_le.1 ((abs_re_le_norm _).trans (hq4 μ hμ))).1
    simp only [sub_re, one_re] at this; linarith
  have hkc : (k : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hk0.ne')
  have hexp : ∀ μ ∈ U, ξ * exp ((k : ℂ) ^ 2 * log (w μ / ξ) / k ^ 2) = w μ := fun μ hμ => by
    rw [mul_div_cancel_left₀ _ hkc, exp_log (slitPlane_ne_zero (hslit μ hμ))]; field_simp
  have hZd : ∀ μ ∈ U, HasDerivAt (fun μ => (k : ℂ) ^ 2 * log (w μ / ξ))
      ((k : ℂ) ^ 2 * ((deriv ψp (w μ))⁻¹ * deriv ψ μ / ξ / (w μ / ξ))) μ := fun μ hμ =>
    (((hwd μ hμ).div_const ξ).clog (hslit μ hμ)).const_mul _
  refine ⟨fun μ => (k : ℂ) ^ 2 * log (w μ / ξ), fun μ hμ => (hZd μ hμ).differentiableAt.differentiableWithinAt, ?_, ?_,
    fun μ hμ => ⟨?_, ?_, ?_, ?_⟩⟩
  · simp [hw1, div_self hξ0]
  · have hs' : deriv ψp ξ ≠ 0 := norm_pos_iff.1 hs
    have hkc' : (k : ℂ) ≠ 0 := by exact_mod_cast hk0.ne'
    rw [(hZd 1 h1U).deriv, hw1, hder]; field_simp
  · have h2 := Complex.norm_log_one_add_half_le_self (z := w μ / ξ - 1) (hq4 μ hμ)
    rw [add_sub_cancel] at h2
    simp only
    rw [norm_mul, norm_pow, Complex.norm_natCast]
    calc _ ≤ (k : ℝ) ^ 2 * (3 / 2 * (5 * A ^ 2 * ‖μ - 1‖ / k ^ 2)) := by
          gcongr; exact h2.trans (by gcongr; exact hq μ hμ)
      _ = 15 / 2 * A ^ 2 * ‖μ - 1‖ := by field_simp; ring
      _ ≤ _ := by gcongr; nlinarith [sq_nonneg A]
  · rw [hexp μ hμ]; exact hwe μ hμ
  · rw [hexp μ hμ]
    refine (hwn μ hμ).trans ?_
    gcongr; nlinarith [sq_nonneg A]
  · rw [hexp μ hμ]; exact hwD μ hμ

end MLC.Vertex
