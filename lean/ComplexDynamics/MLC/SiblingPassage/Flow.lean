/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Lifts

@[expose] public section

/-! # SiblingPassage, Flow

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M2 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

/-! ## The limiting flow at `m v → 0` -/

lemma g0_eq (y : ℂ) : g 0 y = -exp (2 * π * I * y) / (2 * π * I) := by
  simp [Passage.g, Passage.kap, Passage.hq_zero]

lemma g0_deriv (y : ℂ) : HasDerivAt (g 0) (-exp (2 * π * I * y)) y := by
  have h := ((((hasDerivAt_id y).const_mul (2 * π * I : ℂ)).cexp).neg).div_const (2 * π * I)
  have e : (g 0) = fun y => -exp (2 * π * I * id y) / (2 * π * I) := funext fun y => g0_eq y
  rw [e]
  refine h.congr_deriv ?_
  have := tpi_ne
  simp only [id, mul_one]; field_simp

lemma g_close {R κ : ℝ} (hκ : 0 < κ) : ∃ ε > 0, ∀ a : ℂ, ‖a‖ < ε → ∀ y : ℂ, ‖y‖ ≤ R → ‖g a y - g 0 y‖ ≤ κ := by
  have hc : ContinuousAt kap 0 := (Passage.kap_diffOn.differentiableAt (ball_mem_nhds 0 (by positivity))).continuousAt
  set K := Real.exp (2 * π * R) with hK
  have hK0 : 0 < K := Real.exp_pos _
  obtain ⟨ε₁, hε₁, h1⟩ := Metric.continuousAt_iff.1 hc (κ / (2 * K)) (by positivity)
  refine ⟨min ε₁ κ, by positivity, fun a ha y hy => ?_⟩
  have hπ := Real.pi_gt_three
  have e : g a y - g 0 y = ((kap a - kap 0) * exp (2 * π * I * y) - a) / (2 * π * I) := by
    simp only [Passage.g]; ring
  have h2 : ‖exp (2 * π * I * y)‖ ≤ K := by
    refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
    rw [norm_mul, Passage.norm_tpi]; gcongr
  have h3 : ‖kap a - kap 0‖ ≤ κ / (2 * K) := by
    have := h1 (x := a) (by rw [dist_zero_right]; exact ha.trans_le (min_le_left _ _))
    rw [dist_eq_norm] at this; exact this.le
  rw [e, norm_div, Passage.norm_tpi, div_le_iff₀ (by positivity)]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_mul]
  have h4 : ‖a‖ ≤ κ := (ha.trans_le (min_le_right _ _)).le
  calc ‖kap a - kap 0‖ * ‖exp (2 * π * I * y)‖ + ‖a‖ ≤ κ / (2 * K) * K + κ := by gcongr
    _ = κ * (3 / 2) := by field_simp; ring
    _ ≤ κ * (2 * π) := by gcongr; linarith

/-- the inverse of `y ↦ e^{-2πiy}` near `-1/2` -/
noncomputable def Lw (W : ℂ) : ℂ := -(log (-W) + π * I) / (2 * π * I)

lemma Lw_exp {y : ℂ} (hy : y ∈ ball (-1 / 2 : ℂ) (1 / 4)) : Lw (exp (-(2 * π * I * y))) = y := by
  have hπ := Real.pi_pos
  rw [mem_ball, dist_eq_norm] at hy
  have h1 : -exp (-(2 * π * I * y)) = exp (-(2 * π * I * y) - π * I) := by
    rw [Complex.exp_sub, Complex.exp_pi_mul_I]; ring
  have h2 : (-(2 * π * I * y) - π * I).im = -(2 * π * (y + 1 / 2).re) := by
    simp; ring
  have h3 : |(y + 1 / 2).re| < 1 / 4 := by
    refine (abs_re_le_norm _).trans_lt ?_
    have : y + 1 / 2 = y - (-1 / 2) := by ring
    rw [this]; exact hy
  rw [abs_lt] at h3
  rw [Lw, h1, Complex.log_exp (by rw [h2]; nlinarith) (by rw [h2]; nlinarith)]
  have := tpi_ne
  field_simp; ring

lemma Lw_cont {W : ℂ} (hW : -W ∈ slitPlane) : ContinuousAt Lw W := by
  have h1 : ContinuousAt (fun W : ℂ => log (-W)) W :=
    (continuousAt_clog hW).comp continuous_neg.continuousAt
  exact ((h1.add continuousAt_const).neg).div_const _

lemma slit_of {υ : ℂ} (h1 : ‖υ‖ = 1) (h2 : υ ≠ -1) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    -(-1 - υ / 800) - t ∈ slitPlane := by
  rw [mem_slitPlane_iff]
  by_cases him : υ.im = 0
  · left
    have h3 : υ.re ^ 2 = 1 := by
      have := Complex.sq_norm υ
      rw [h1, Complex.normSq_apply, him] at this; nlinarith
    have h4 : υ.re = 1 := by
      rcases sq_eq_one_iff.1 (by linarith : υ.re ^ 2 = 1) with h | h
      · exact h
      · exact absurd (Complex.ext (by simp [h]) (by simp [him])) h2
    simp [h4]; linarith [ht.2]
  · right; simp; exact him

/-- the path of the limiting flow `dW/dt = 1`, `W = e^{-2πix}` -/
lemma flow_path {W0 : ℂ} (hW : ∀ t ∈ Icc (0 : ℝ) 1, -W0 - t ∈ slitPlane) :
    ContinuousOn (fun t : ℝ => Lw (W0 + t)) (Icc 0 1) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun t : ℝ => Lw (W0 + t)) (g 0 (Lw (W0 + t))) (Icc 0 1) t := by
  have hd : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => Lw (W0 + t)) (g 0 (Lw (W0 + t))) t := by
    intro t ht
    have h1 : HasDerivAt (fun t : ℝ => -W0 - (t : ℂ)) (-1) t := by
      simpa using (Complex.ofRealCLM.hasDerivAt (x := t)).const_sub (-W0)
    have h2 := (h1.clog_real (hW t ht)).add_const (π * I : ℂ) |>.neg.div_const (2 * π * I)
    have e1 : (fun t : ℝ => Lw (W0 + t)) = fun t : ℝ => -(log (-W0 - t) + π * I) / (2 * π * I) := by
      funext t; rw [Lw, show -(W0 + (t : ℂ)) = -W0 - t by ring]
    rw [e1]
    refine h2.congr_deriv ?_
    have hne : -W0 - (t : ℂ) ≠ 0 := slitPlane_ne_zero (hW t ht)
    rw [g0_eq]
    have e2 : 2 * π * I * Lw (W0 + t) = -(log (-W0 - t) + π * I) := by
      rw [Lw]; have := tpi_ne; field_simp; ring_nf
    rw [e2, Complex.exp_neg, Complex.exp_add, Complex.exp_log hne, Complex.exp_pi_mul_I]
    have := tpi_ne
    field_simp
  exact ⟨fun t ht => (hd t ht).continuousAt.continuousWithinAt, fun t ht => (hd t ht).hasDerivWithinAt⟩

lemma pos_iter {c : Comp} {j : ℕ} {v : ℂ} (he : c.e j v ≠ 0) (m : ℕ) (z : ℂ) :
    pos c j v ((c.F v)^[m] z) = (fun y => y + c.D j v y)^[m] (pos c j v z) := by
  have step : ∀ z : ℂ, pos c j v (c.F v z) = pos c j v z + c.D j v (pos c j v z) := by
    intro z
    have : c.D j v (pos c j v z) = (c.F v z - z) / c.e j v := by rw [Comp.D, ch_pos he]
    rw [this, pos, pos]; field_simp; ring
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', step, ih]

end MLC.SibP
