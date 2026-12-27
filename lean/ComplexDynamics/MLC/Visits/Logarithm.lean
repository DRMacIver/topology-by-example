/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Crossing
public import MLC.FirstVariation
public import MLC.Passage

@[expose] public section

/-! # Visits, Logarithm

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## The functions `X` and `σ ↦ log (e^v - 1)` -/

/-- `log(1 - q)` with the real logarithm, times `-1/(2πi)`: the limit in Lemma 16.2 -/
noncomputable def L (q : ℝ) : ℂ := -(1 / (2 * π * I)) * (Real.log (1 - q) : ℝ)

/-- The change of variable between the two sections: `s = log v` with `v = log μ` in Section 16 and
`br s = log (μ - 1)` in Section 15. It is `s + log((e^v-1)/v)`, tangent to the identity at `Re s = -∞`. -/
noncomputable def br (s : ℂ) : ℂ := s + ell (exp s)

lemma exp_br {s : ℂ} (hs : ‖exp s‖ < 2 * π) : exp (br s) = exp (exp s) - 1 := by
  rw [br, exp_add, Passage.exp_ell hs, Passage.hq_mul]

lemma one_add_exp_br {s : ℂ} (hs : ‖exp s‖ < 2 * π) : 1 + exp (br s) = exp (exp s) := by
  rw [exp_br hs]; ring

lemma br_diff {s : ℂ} (hs : ‖exp s‖ < 2 * π) : DifferentiableAt ℂ br s := by
  have h1 : DifferentiableAt ℂ ell (exp s) :=
    Passage.ell_diff.differentiableAt (isOpen_ball.mem_nhds (by simpa using hs))
  exact differentiableAt_id.add (h1.comp s differentiableAt_exp)

lemma norm_exp_sub_one_le {v : ℂ} (hv : ‖v‖ ≤ 1) : ‖exp v - 1‖ ≤ 2 * ‖v‖ := Complex.norm_exp_sub_one_le hv

lemma one_lt_two_pi : (1 : ℝ) < 2 * π := by linarith [Real.pi_gt_three]

lemma br_re {s : ℂ} (hs : ‖exp s‖ ≤ 1) : (br s).re ≤ s.re + Real.log 2 := by
  have h1 := norm_exp_sub_one_le hs
  rw [← exp_br (hs.trans_lt one_lt_two_pi), norm_exp, norm_exp] at h1
  have h2 : Real.exp (br s).re ≤ Real.exp (s.re + Real.log 2) := by
    rw [Real.exp_add, Real.exp_log two_pos]; linarith
  exact Real.exp_le_exp.1 h2

/-- On the line `Im s = π` the change of variable is real. -/
lemma br_real {y : ℝ} (hy : y < Real.log (2 * π)) :
    br (y + π * I) = (Real.log (1 - Real.exp (-Real.exp y)) : ℝ) + π * I := by
  have h1 := Passage.X_real hy
  unfold X at h1
  have h2 := mul_left_cancel₀ (neg_ne_zero.2 (one_div_ne_zero Passage.tpi_ne)) h1
  rw [br, ← h2]; ring

lemma X_line {y : ℝ} (hy : y < Real.log (2 * π)) : X (y + π * I) = L (Real.exp (-Real.exp y)) := Passage.X_real hy

/-- `X'(σ) = a V(X(σ))` with `a = e^σ`: the solution of `x' = a V(x)` -/
lemma X_deriv {σ : ℂ} (hσ : σ ∈ cover) : HasDerivAt X (exp σ * V (X σ)) σ := by
  have hd : DifferentiableAt ℂ X σ := by
    have h1 : DifferentiableAt ℂ ell (exp σ) :=
      Passage.ell_diff.differentiableAt (isOpen_ball.mem_nhds (by simpa using Passage.norm_exp_lt hσ))
    have h2 : DifferentiableAt ℂ (fun σ => ell (exp σ)) σ := h1.comp σ differentiableAt_exp
    unfold X
    exact ((differentiableAt_id.sub_const _).add h2).const_mul _
  have h1 : HasDerivAt (fun σ => exp (-(2 * π * I * X σ))) (exp (-(2 * π * I * X σ)) * -(2 * π * I * deriv X σ)) σ :=
    ((hd.hasDerivAt.const_mul (2 * π * I)).neg).cexp
  have h2 : HasDerivAt (fun σ => 1 - exp (exp σ)) (-(exp (exp σ) * exp σ)) σ := by
    simpa using ((hasDerivAt_exp σ).cexp).const_sub 1
  have h3 : (fun σ => exp (-(2 * π * I * X σ))) =ᶠ[𝓝 σ] fun σ => 1 - exp (exp σ) := by
    filter_upwards [Passage.isOpen_cover.mem_nhds hσ] with z hz using Passage.exp_X hz
  have h4 := (h1.congr_of_eventuallyEq h3.symm).unique h2
  have h5 := Passage.exp_X hσ
  have h6 : exp (2 * π * I * X σ) * exp (-(2 * π * I * X σ)) = 1 := by rw [← exp_add]; simp
  have h7 := exp_ne_zero (-(2 * π * I * X σ))
  have h8 := Passage.tpi_ne
  refine hd.hasDerivAt.congr_deriv ?_
  apply mul_left_cancel₀ (mul_ne_zero h7 h8)
  have h9 : exp (exp σ) = 1 - exp (-(2 * π * I * X σ)) := by rw [h5]; ring
  rw [h9] at h4
  have h10 : exp (-(2 * π * I * X σ)) * (2 * π * I) * (exp σ * V (X σ))
      = exp σ * (exp (2 * π * I * X σ) * exp (-(2 * π * I * X σ)) - exp (-(2 * π * I * X σ))) := by
    unfold V; field_simp
  rw [h10, h6]
  linear_combination -h4

lemma cover_add_log {σ : ℂ} (hσ : σ ∈ cover) {t : ℝ} (ht : 0 < t) (ht1 : t ≤ 1) : σ + Real.log t ∈ cover := by
  have := Real.log_nonpos ht.le ht1
  have h1 : σ.re < Real.log (2 * π) := hσ
  show (σ + (Real.log t : ℝ)).re < Real.log (2 * π)
  rw [add_re, ofReal_re]; linarith

lemma E_period (x : ℂ) (r : ℤ) : E (r + x) = E x := by
  unfold E
  rw [show -(2 * π * I * (r + x)) = -(2 * π * I * x) + (-r : ℤ) * (2 * π * I) by push_cast; ring, exp_add,
    exp_int_mul_two_pi_mul_I, mul_one]

end MLC.Visits
