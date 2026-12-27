/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.FirstVariation
public import MLC.Loop
public import MLC.MovingC
public import MLC.Sides
public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.Analysis.Normed.Algebra.Spectrum
public import Mathlib.Topology.ContinuousMap.Units

@[expose] public section

/-! # Collars, Model

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near

/-! ## The model of the collar

`X₀ (χ + iλ) = x_λ(χ)`, the uncorrected arcs of Section 17.2: a conformal map of the upper half-plane onto `{|E| > 1}` that
commutes with the translations by `2π` and `1`. The level is the imaginary part of the parameter. -/

/-- `x_λ(χ) = (i/2π) log (1 + e^{λ - iχ})` at `ω = χ + iλ`, with the branch of the paper (`log (1 + e^{-iω}) = -iω + Log (1 + e^{iω})`). -/
noncomputable def X₀ (ω : ℂ) : ℂ := ω / (2 * π) + I / (2 * π) * log (1 + exp (I * ω))

/-- `1 / X₀'` -/
noncomputable def D₀ (ω : ℂ) : ℂ := 2 * π * (1 + exp (I * ω))

/-- the inverse of `X₀`; its imaginary part is `log |E|` -/
noncomputable def Ω₀ (x : ℂ) : ℂ := 2 * π * x + I * log (1 - exp (2 * π * I * x))

lemma two_pi_ne : (2 * π : ℂ) ≠ 0 := by exact_mod_cast (by positivity : (2 * π : ℝ) ≠ 0)

lemma norm_q (ω : ℂ) : ‖exp (I * ω)‖ = Real.exp (-ω.im) := by rw [norm_exp]; simp

lemma norm_q_lt {ω : ℂ} (h : 0 < ω.im) : ‖exp (I * ω)‖ < 1 := by
  rw [norm_q, Real.exp_lt_one_iff]; linarith

lemma one_add_q_slit {ω : ℂ} (h : 0 < ω.im) : 1 + exp (I * ω) ∈ slitPlane := mem_slitPlane_of_norm_lt_one (norm_q_lt h)

lemma one_add_q_ne {ω : ℂ} (h : 0 < ω.im) : 1 + exp (I * ω) ≠ 0 := slitPlane_ne_zero (one_add_q_slit h)

lemma D₀_ne {ω : ℂ} (h : 0 < ω.im) : D₀ ω ≠ 0 := mul_ne_zero two_pi_ne (one_add_q_ne h)

lemma hasDerivAt_X₀ {ω : ℂ} (h : 0 < ω.im) : HasDerivAt X₀ (1 / D₀ ω) ω := by
  have h1 : HasDerivAt (fun ω : ℂ => 1 + exp (I * ω)) (exp (I * ω) * I) ω := by
    have : HasDerivAt (fun ω : ℂ => I * ω) I ω := by simpa using (hasDerivAt_id' ω).const_mul I
    exact this.cexp.const_add 1
  have h2 := ((hasDerivAt_id' ω).div_const (2 * π : ℂ)).add ((h1.clog (one_add_q_slit h)).const_mul (I / (2 * π)))
  refine h2.congr_deriv ?_
  have h3 := one_add_q_ne h
  have h4 := two_pi_ne
  rw [D₀]; field_simp
  linear_combination exp (I * ω) * I_sq

lemma exp_I_add (ω : ℂ) (m : ℤ) : exp (I * (ω + 2 * π * m)) = exp (I * ω) := by
  rw [mul_add, exp_add, show I * (2 * π * m) = m * (2 * π * I) by ring, exp_int_mul_two_pi_mul_I, mul_one]

lemma X₀_add (ω : ℂ) (m : ℤ) : X₀ (ω + 2 * π * m) = X₀ ω + m := by
  have := two_pi_ne
  rw [X₀, X₀, exp_I_add]; field_simp; ring

/-- `e^{2πi X₀} = e^{iω}/(1 + e^{iω})`; this is `E(x_λ(χ)) = -R e^{-iχ}` -/
lemma exp_X₀ {ω : ℂ} (h : 0 < ω.im) : exp (2 * π * I * X₀ ω) = exp (I * ω) / (1 + exp (I * ω)) := by
  have h1 : 2 * π * I * X₀ ω = I * ω - log (1 + exp (I * ω)) := by
    have := two_pi_ne
    rw [X₀]; field_simp; linear_combination log (1 + exp (I * ω)) * I_sq
  rw [h1, exp_sub, exp_log (one_add_q_ne h)]

lemma one_sub_exp_X₀ {ω : ℂ} (h : 0 < ω.im) : 1 - exp (2 * π * I * X₀ ω) = (1 + exp (I * ω))⁻¹ := by
  rw [exp_X₀ h]; have := one_add_q_ne h; field_simp; ring

/-- the field `V` along the arcs -/
lemma Vinf_X₀ {ω : ℂ} (h : 0 < ω.im) : Vinf (X₀ ω) * D₀ ω = I := by
  have h1 := one_sub_exp_X₀ h
  have h2 := one_add_q_ne h
  have h3 := two_pi_ne
  rw [Vinf, D₀, show exp (2 * π * I * X₀ ω) - 1 = -(1 + exp (I * ω))⁻¹ by rw [← h1]; ring]
  field_simp; linear_combination -I_sq

lemma Ω₀_X₀ {ω : ℂ} (h : 0 < ω.im) : Ω₀ (X₀ ω) = ω := by
  have h3 := two_pi_ne
  rw [Ω₀, one_sub_exp_X₀ h, log_inv _ (slitPlane_arg_ne_pi (one_add_q_slit h)), X₀]
  field_simp; ring

/-- the domain `{|E| > 1}` -/
def Dom : Set ℂ := {x | (exp (2 * π * I * x)).re < 1 / 2}

lemma re_q_lt {ω : ℂ} {a : ℝ} (ha : 0 < a) (h : a ≤ ω.im) :
    (exp (2 * π * I * X₀ ω)).re ≤ 1 / 2 - (1 - Real.exp (-a)) / 8 := by
  have hω : 0 < ω.im := ha.trans_le h
  rw [exp_X₀ hω]
  set q := exp (I * ω)
  have hq : ‖q‖ ≤ Real.exp (-a) := by simp only [q]; rw [norm_q]; exact Real.exp_le_exp.2 (by linarith)
  have hq1 : Real.exp (-a) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have hN : 0 < normSq (1 + q) := normSq_pos.2 (one_add_q_ne hω)
  have e : (q / (1 + q)).re = 1 / 2 - (1 - normSq q) / (2 * normSq (1 + q)) := by
    rw [div_re, ← add_div, eq_sub_iff_add_eq, div_add_div _ _ hN.ne' (by positivity), div_eq_iff (by positivity)]
    simp only [normSq_apply, add_re, add_im, one_re, one_im]; ring
  have h1 : normSq (1 + q) ≤ 4 := by
    rw [normSq_eq_norm_sq]
    have := norm_add_le (1 : ℂ) q
    rw [norm_one] at this
    nlinarith [norm_nonneg (1 + q)]
  have h2 : normSq q ≤ Real.exp (-a) := by
    rw [normSq_eq_norm_sq]; nlinarith [norm_nonneg q]
  rw [e]
  have : (1 - Real.exp (-a)) / 8 ≤ (1 - normSq q) / (2 * normSq (1 + q)) := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]
    nlinarith
  linarith

lemma hasDerivAt_Ω₀ {x : ℂ} (h : x ∈ Dom) :
    HasDerivAt Ω₀ (2 * π / (1 - exp (2 * π * I * x))) x ∧ ‖2 * π / (1 - exp (2 * π * I * x))‖ ≤ 4 * π := by
  have hre : 1 / 2 < (1 - exp (2 * π * I * x)).re := by
    have : (exp (2 * π * I * x)).re < 1 / 2 := h
    rw [sub_re, one_re]; linarith
  have hsl : 1 - exp (2 * π * I * x) ∈ slitPlane := Or.inl (by linarith)
  constructor
  · have h1 : HasDerivAt (fun x : ℂ => 2 * π * I * x) (2 * π * I) x := by
      simpa using (hasDerivAt_id' x).const_mul (2 * π * I : ℂ)
    have h0 : HasDerivAt (fun x : ℂ => 2 * π * x) (2 * π) x := by
      simpa using (hasDerivAt_id' x).const_mul (2 * π : ℂ)
    have h2 := h0.add (((h1.cexp.const_sub 1).clog hsl).const_mul I)
    refine h2.congr_deriv ?_
    have := slitPlane_ne_zero hsl
    field_simp; linear_combination -exp (2 * π * I * x) * I_sq
  · have h3 : 1 / 2 ≤ ‖1 - exp (2 * π * I * x)‖ := hre.le.trans (re_le_norm _)
    rw [norm_div, div_le_iff₀ (by linarith)]
    have : ‖(2 * π : ℂ)‖ = 2 * π := by simp [abs_of_pos Real.pi_pos]
    rw [this]; nlinarith [Real.pi_pos]

lemma margin {a : ℝ} (ha : 0 < a) : ∃ d > 0, ∀ ω : ℂ, a ≤ ω.im → ball (X₀ ω) d ⊆ Dom := by
  have hq1 : Real.exp (-a) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have hq0 := Real.exp_pos (-a)
  set κ := 1 - Real.exp (-a)
  have hκ : 0 < κ := by simp only [κ]; linarith
  have hc : Tendsto (fun u : ℂ => exp (2 * π * I * u) - 1) (𝓝 0) (𝓝 0) := by
    have : Continuous fun u : ℂ => exp (2 * π * I * u) - 1 := by fun_prop
    simpa using this.tendsto 0
  obtain ⟨d, hd, hd'⟩ := Metric.tendsto_nhds_nhds.1 hc (κ ^ 2 / 8) (by positivity)
  refine ⟨d, hd, fun ω hω x hx => ?_⟩
  have hω0 : 0 < ω.im := ha.trans_le hω
  have h1 := re_q_lt ha hω
  have h2 := hd' (x := x - X₀ ω) (by rw [dist_zero_right]; exact mem_ball_iff_norm.1 hx)
  rw [dist_zero_right] at h2
  have h3 : ‖exp (2 * π * I * X₀ ω)‖ ≤ 1 / κ := by
    rw [exp_X₀ hω0, norm_div]
    have h4 : ‖exp (I * ω)‖ ≤ Real.exp (-a) := by rw [norm_q]; exact Real.exp_le_exp.2 (by linarith)
    have h5 : κ ≤ ‖1 + exp (I * ω)‖ := by
      have := norm_sub_norm_le (1 : ℂ) (-exp (I * ω))
      rw [norm_one, norm_neg, sub_neg_eq_add] at this; simp only [κ]; linarith
    gcongr; linarith
  have h6 : exp (2 * π * I * x) = exp (2 * π * I * X₀ ω) + exp (2 * π * I * X₀ ω) * (exp (2 * π * I * (x - X₀ ω)) - 1) := by
    rw [mul_sub_one, ← exp_add]; ring_nf
  have h7 : ‖exp (2 * π * I * X₀ ω) * (exp (2 * π * I * (x - X₀ ω)) - 1)‖ < κ / 8 := by
    rw [norm_mul]
    calc _ ≤ 1 / κ * ‖exp (2 * π * I * (x - X₀ ω)) - 1‖ := by gcongr
      _ < 1 / κ * (κ ^ 2 / 8) := by gcongr
      _ = κ / 8 := by field_simp
  rw [Dom, mem_ofPred_eq, h6, add_re]
  linarith [re_le_norm (exp (2 * π * I * X₀ ω) * (exp (2 * π * I * (x - X₀ ω)) - 1))]

/-- `X₀` is bi-Lipschitz on bounded parts of the collar: the lower bound -/
lemma X₀_lower {a B : ℝ} (ha : 0 < a) (hB : 0 < B) : ∃ c > 0, ∀ ω ω' : ℂ, a ≤ ω.im → a ≤ ω'.im → ‖ω - ω'‖ ≤ B →
    c * ‖ω - ω'‖ ≤ ‖X₀ ω - X₀ ω'‖ := by
  obtain ⟨d, hd, H⟩ := margin ha
  refine ⟨min (1 / (4 * π)) (d / B), by positivity, fun ω ω' h1 h2 h3 => ?_⟩
  rcases lt_or_ge ‖X₀ ω - X₀ ω'‖ d with h | h
  · have h4 := (convex_ball (X₀ ω') d).norm_image_sub_le_of_norm_hasDerivWithin_le (f := Ω₀)
      (f' := fun x => 2 * π / (1 - exp (2 * π * I * x))) (C := 4 * π)
      (fun x hx => (hasDerivAt_Ω₀ (H ω' h2 hx)).1.hasDerivWithinAt) (fun x hx => (hasDerivAt_Ω₀ (H ω' h2 hx)).2)
      (mem_ball_self hd) (mem_ball_iff_norm.2 h)
    rw [Ω₀_X₀ (ha.trans_le h1), Ω₀_X₀ (ha.trans_le h2)] at h4
    calc _ ≤ 1 / (4 * π) * ‖ω - ω'‖ := by gcongr; exact min_le_left _ _
      _ ≤ 1 / (4 * π) * (4 * π * ‖X₀ ω - X₀ ω'‖) := by gcongr
      _ = _ := by field_simp
  · calc _ ≤ d / B * B := by gcongr; exact min_le_right _ _
      _ = d := by field_simp
      _ ≤ _ := h

lemma norm_inv_D₀ {a : ℝ} (ha : 0 < a) {ω : ℂ} (h : a ≤ ω.im) : ‖1 / D₀ ω‖ ≤ 1 / (1 - Real.exp (-a)) := by
  have hq1 : Real.exp (-a) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have h4 : ‖exp (I * ω)‖ ≤ Real.exp (-a) := by rw [norm_q]; exact Real.exp_le_exp.2 (by linarith)
  have h5 := norm_sub_norm_le (1 : ℂ) (-exp (I * ω))
  rw [norm_one, norm_neg, sub_neg_eq_add] at h5
  rw [norm_div, norm_one, D₀, norm_mul]
  have : ‖(2 * π : ℂ)‖ = 2 * π := by simp [abs_of_pos Real.pi_pos]
  rw [this]
  have h6 : (1 - Real.exp (-a)) ≤ 2 * π * ‖1 + exp (I * ω)‖ := by nlinarith [Real.pi_gt_three]
  exact one_div_le_one_div_of_le (by linarith) h6

lemma X₀_lip {a : ℝ} (ha : 0 < a) {ω ω' : ℂ} (h : a ≤ ω.im) (h' : a ≤ ω'.im) :
    ‖X₀ ω - X₀ ω'‖ ≤ 1 / (1 - Real.exp (-a)) * ‖ω - ω'‖ :=
  (convex_halfSpace_im_ge a).norm_image_sub_le_of_norm_hasDerivWithin_le (f' := fun ω => 1 / D₀ ω)
    (fun _ hx => (hasDerivAt_X₀ (ha.trans_le hx)).hasDerivWithinAt) (fun _ hx => norm_inv_D₀ ha hx) h' h

/-- the derivative of `X₀` is uniformly continuous -/
lemma X₀_approx {a ε : ℝ} (ha : 0 < a) (hε : 0 < ε) : ∃ ρ > 0, ∀ ω ω₁ ω₂ : ℂ, a ≤ ω.im → ‖ω₁ - ω‖ ≤ ρ → ‖ω₂ - ω‖ ≤ ρ →
    ‖X₀ ω₁ - X₀ ω₂ - 1 / D₀ ω * (ω₁ - ω₂)‖ ≤ ε * ‖ω₁ - ω₂‖ := by
  have ha2 : 0 < a / 2 := by positivity
  have hq1 : Real.exp (-(a / 2)) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  set κ := 1 / (1 - Real.exp (-(a / 2)))
  have hκ : 0 < κ := by simp only [κ]; exact one_div_pos.2 (by linarith)
  have hc : Tendsto (fun u : ℂ => 2 * π * (exp (I * u) - 1)) (𝓝 0) (𝓝 0) := by
    have : Continuous fun u : ℂ => 2 * π * (exp (I * u) - 1) := by fun_prop
    simpa using this.tendsto 0
  obtain ⟨ρ, hρ, H⟩ := Metric.tendsto_nhds_nhds.1 hc (ε / κ ^ 2) (by positivity)
  refine ⟨min (ρ / 2) (a / 2), by positivity, fun ω ω₁ ω₂ h h1 h2 => ?_⟩
  have him : ∀ x ∈ closedBall ω (min (ρ / 2) (a / 2)), a / 2 ≤ x.im := fun x hx => by
    rw [mem_closedBall_iff_norm] at hx
    have h3 := (abs_le.1 ((abs_im_le_norm (x - ω)).trans (hx.trans (min_le_right _ _)))).1
    rw [sub_im] at h3; linarith
  have hd : ∀ x ∈ closedBall ω (min (ρ / 2) (a / 2)), HasDerivWithinAt (fun x => X₀ x - 1 / D₀ ω * x) (1 / D₀ x - 1 / D₀ ω)
      (closedBall ω (min (ρ / 2) (a / 2))) x := fun x hx => by
    have := (hasDerivAt_X₀ (ha2.trans_le (him x hx))).sub ((hasDerivAt_id' x).const_mul (1 / D₀ ω))
    rw [mul_one] at this; exact this.hasDerivWithinAt
  have hb : ∀ x ∈ closedBall ω (min (ρ / 2) (a / 2)), ‖1 / D₀ x - 1 / D₀ ω‖ ≤ ε := fun x hx => by
    have h3 := him x hx
    have hω : a / 2 ≤ ω.im := by linarith
    have h4 : 1 / D₀ x - 1 / D₀ ω = 1 / D₀ x * (1 / D₀ ω) * (-(exp (I * ω) * (2 * π * (exp (I * (x - ω)) - 1)))) := by
      have e : exp (I * x) = exp (I * ω) * exp (I * (x - ω)) := by rw [← exp_add]; ring_nf
      have n1 := D₀_ne (ha2.trans_le h3)
      have n2 := D₀_ne (ha2.trans_le hω)
      rw [div_sub_div _ _ n1 n2, one_div_mul_one_div, one_div_mul_eq_div]
      congr 1; rw [D₀, D₀, e]; ring
    have h5 := H (x := x - ω) (by
      rw [dist_zero_right]; rw [mem_closedBall_iff_norm] at hx
      linarith [hx.trans (min_le_left _ _)])
    rw [dist_zero_right] at h5
    rw [h4, norm_mul, norm_mul, norm_neg, norm_mul]
    have h6 := norm_inv_D₀ ha2 h3
    have h7 := norm_inv_D₀ ha2 hω
    have h8 := (norm_q_lt (ha2.trans_le hω)).le
    calc _ ≤ κ * κ * (1 * (ε / κ ^ 2)) := by gcongr
      _ = ε := by field_simp
  have := (convex_closedBall ω _).norm_image_sub_le_of_norm_hasDerivWithin_le hd hb
    (mem_closedBall_iff_norm.2 (le_min (h2.trans (min_le_left _ _)) (h2.trans (min_le_right _ _))))
    (mem_closedBall_iff_norm.2 (le_min (h1.trans (min_le_left _ _)) (h1.trans (min_le_right _ _))))
  refine le_trans (le_of_eq ?_) this
  congr 1; ring

lemma X₀_bound {a b B : ℝ} (ha : 0 < a) (hB : 0 ≤ B) : ∃ K > 0, ∀ ω : ℂ, a ≤ ω.im → ω.im ≤ b → |ω.re| ≤ B → ‖X₀ ω‖ ≤ K := by
  have hq1 : Real.exp (-a) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  have hκ : 0 < 1 / (1 - Real.exp (-a)) := one_div_pos.2 (by linarith)
  refine ⟨‖X₀ (a * I)‖ + 1 / (1 - Real.exp (-a)) * (B + |b - a|) + 1, by positivity, fun ω h1 h2 h3 => ?_⟩
  have h4 := X₀_lip ha h1 (ω' := a * I) (by simp)
  have h5 := norm_sub_norm_le (X₀ ω) (X₀ (a * I))
  have h6 : ‖ω - a * I‖ ≤ B + |b - a| := by
    refine (norm_le_abs_re_add_abs_im _).trans ?_
    simp only [sub_re, sub_im, mul_re, mul_im, ofReal_re, ofReal_im, I_re, I_im, mul_zero, mul_one, sub_zero, add_zero]
    have : |ω.im - a| ≤ |b - a| := by rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]; linarith
    simpa using add_le_add h3 this
  have h7 : 1 / (1 - Real.exp (-a)) * ‖ω - a * I‖ ≤ 1 / (1 - Real.exp (-a)) * (B + |b - a|) := by gcongr
  linarith

/-- gluing Lipschitz bounds along vertical lines -/
lemma glue_lip {e : ℂ → ℂ} {a b ε u v w : ℝ}
    (h1 : ∀ ω ω' : ℂ, ω.re ∈ Icc u v → ω'.re ∈ Icc u v → ω.im ∈ Icc a b → ω'.im ∈ Icc a b → ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖)
    (h2 : ∀ ω ω' : ℂ, ω.re ∈ Icc v w → ω'.re ∈ Icc v w → ω.im ∈ Icc a b → ω'.im ∈ Icc a b → ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖) :
    ∀ ω ω' : ℂ, ω.re ∈ Icc u w → ω'.re ∈ Icc u w → ω.im ∈ Icc a b → ω'.im ∈ Icc a b → ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖ := by
  have key : ∀ ω ω' : ℂ, ω.re ∈ Icc u v → ω'.re ∈ Icc v w → ω.im ∈ Icc a b → ω'.im ∈ Icc a b →
      ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖ := by
    intro ω ω' hω hω' hi hi'
    rcases eq_or_lt_of_le (hω.2.trans hω'.1) with h | h
    · exact h2 ω ω' ⟨by linarith [hω'.1], by linarith [hω'.2]⟩ hω' hi hi'
    set t := (v - ω.re) / (ω'.re - ω.re)
    have hd : 0 < ω'.re - ω.re := by linarith
    have ht0 : 0 ≤ t := div_nonneg (by linarith [hω.2]) hd.le
    have ht1 : t ≤ 1 := by rw [div_le_one hd]; linarith [hω'.1]
    set p : ℂ := ω + t * (ω' - ω)
    have hpr : p.re = v := by
      simp only [p, t, add_re, re_ofReal_mul, sub_re]; field_simp; ring
    have hpi : p.im ∈ Icc a b := by
      have : p.im = (1 - t) * ω.im + t * ω'.im := by simp only [p, add_im, im_ofReal_mul, sub_im]; ring
      rw [this]
      constructor
      · nlinarith [hi.1, hi'.1]
      · nlinarith [hi.2, hi'.2]
    have e1 := h1 ω p hω ⟨by rw [hpr]; linarith [hω.1, hω.2], hpr.le⟩ hi hpi
    have e2 := h2 p ω' ⟨hpr.ge, by rw [hpr]; linarith [hω'.1, hω'.2]⟩ hω' hpi hi'
    have n1 : ‖ω - p‖ = t * ‖ω - ω'‖ := by
      rw [show ω - p = t * (ω - ω') by simp only [p]; ring, norm_mul, norm_real, Real.norm_of_nonneg ht0]
    have n2 : ‖p - ω'‖ = (1 - t) * ‖ω - ω'‖ := by
      rw [show p - ω' = ((1 - t : ℝ) : ℂ) * (ω - ω') by simp only [p]; push_cast; ring, norm_mul, norm_real,
        Real.norm_of_nonneg (by linarith)]
    have := norm_sub_le_norm_sub_add_norm_sub (e ω) (e p) (e ω')
    rw [n1] at e1; rw [n2] at e2; linarith
  intro ω ω' hω hω' hi hi'
  rcases le_total ω.re v with h | h <;> rcases le_total ω'.re v with h' | h'
  · exact h1 _ _ ⟨hω.1, h⟩ ⟨hω'.1, h'⟩ hi hi'
  · exact key _ _ ⟨hω.1, h⟩ ⟨h', hω'.2⟩ hi hi'
  · rw [norm_sub_rev, norm_sub_rev ω]; exact key _ _ ⟨hω'.1, h'⟩ ⟨h, hω.2⟩ hi' hi
  · exact h2 _ _ ⟨h, hω.2⟩ ⟨h', hω'.2⟩ hi hi'

lemma lip_strip {e : ℂ → ℂ} {a b ε : ℝ} (M : ℕ) (h : ∀ m : ℤ, -(M : ℤ) ≤ m → m < M → ∀ ω ω' : ℂ,
      ω.re ∈ Icc (2 * π * m) (2 * π * (m + 1)) → ω'.re ∈ Icc (2 * π * m) (2 * π * (m + 1)) →
      ω.im ∈ Icc a b → ω'.im ∈ Icc a b → ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖) (hM : 0 < M) :
    ∀ ω ω' : ℂ, |ω.re| ≤ 2 * π * M → |ω'.re| ≤ 2 * π * M → ω.im ∈ Icc a b → ω'.im ∈ Icc a b →
      ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖ := by
  have key : ∀ N : ℕ, N < 2 * M → ∀ ω ω' : ℂ, ω.re ∈ Icc (2 * π * (-(M : ℝ))) (2 * π * (-(M : ℝ) + (N + 1))) →
      ω'.re ∈ Icc (2 * π * (-(M : ℝ))) (2 * π * (-(M : ℝ) + (N + 1))) → ω.im ∈ Icc a b → ω'.im ∈ Icc a b →
      ‖e ω - e ω'‖ ≤ ε * ‖ω - ω'‖ := by
    intro N
    induction N with
    | zero =>
      intro _
      have := h (-(M : ℤ)) le_rfl (by omega)
      push_cast at this ⊢
      simpa only [zero_add] using this
    | succ N ih =>
      intro hN
      have h1 := h (-(M : ℤ) + (N + 1)) (by omega) (by omega)
      push_cast at h1 ⊢
      refine glue_lip (ih (by omega)) ?_
      rw [← add_assoc (-(M : ℝ)) ((N : ℝ) + 1) 1]; exact h1
  intro ω ω' h1 h2
  have h3 := key (2 * M - 1) (by omega)
  have e1 : -(M : ℝ) + (((2 * M - 1 : ℕ) : ℝ) + 1) = M := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [e1] at h3
  rw [abs_le] at h1 h2
  exact h3 ω ω' ⟨by linarith, h1.2⟩ ⟨by linarith, h2.2⟩

end MLC.Near
