/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.FiniteCase

@[expose] public section

/-! # PropositionA3, Integers

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)
open Bornology

section integers

/-- an entire function of period `1` and polynomial growth is constant -/
lemma const_of_periodic : ∀ (n : ℕ) (T : ℂ → ℂ), Differentiable ℂ T → (∀ x, T (x + 1) = T x) → (∃ C : ℝ, ∀ x, ‖T x‖ ≤ C * (1 + ‖x‖) ^ n) →
    ∀ x, T x = T 0 := by
  intro n
  induction n with
  | zero =>
    rintro T hT - ⟨C, hC⟩ x
    exact hT.apply_eq_apply_of_bounded (isBounded_iff_forall_norm_le.2 ⟨C, by rintro _ ⟨x, rfl⟩; simpa using hC x⟩) x 0
  | succ n ih =>
    rintro T hT hp ⟨C, hC⟩ x
    have hC0 : 0 ≤ C := by have := (norm_nonneg _).trans (hC 0); simpa using this
    have hT' : Differentiable ℂ (deriv T) := (hT.contDiff (n := 2)).differentiable_deriv_two
    have h1 := ih (deriv T) hT' (fun x => by
      have := deriv_comp_add_const (f := T) 1 x
      rw [← this]; congr 1; exact funext hp) ⟨C * 2 ^ (n + 1), fun x => by
      have hR : 0 < 1 + ‖x‖ := by positivity
      have := norm_deriv_le_of_forall_mem_sphere_norm_le (c := x) (f := T) (C := C * (2 * (1 + ‖x‖)) ^ (n + 1)) hR hT.diffContOnCl
        fun z hz => by
          refine (hC z).trans ?_
          rw [mem_sphere, dist_eq_norm] at hz
          have := norm_sub_norm_le z x
          gcongr; linarith
      refine this.trans (le_of_eq ?_)
      rw [mul_pow, pow_succ (1 + ‖x‖)]; field_simp⟩
    have hd : ∀ x, HasDerivAt (fun x => T x - deriv T 0 * x) 0 x := fun x => by
      have := (hT x).hasDerivAt.fun_sub ((hasDerivAt_id' x).const_mul (deriv T 0))
      rwa [h1 x, mul_one, sub_self] at this
    have h2 := fun x => is_const_of_deriv_eq_zero (fun x => (hd x).differentiableAt) (fun x => (hd x).deriv) x 0
    have h3 := h2 1
    have h4 := hp 0
    rw [zero_add] at h4
    simp only [mul_zero, sub_zero, mul_one, h4] at h3
    have h5 : deriv T 0 = 0 := by linear_combination -h3
    have h6 := h2 x
    simp only [h5, zero_mul, sub_zero] at h6
    exact h6

/-- `W = e^{2π i x}` -/
noncomputable def WW (x : ℂ) : ℂ := Complex.exp (2 * π * I * x)

lemma hasDerivAt_WW (x : ℂ) : HasDerivAt WW (2 * π * I * WW x) x := by
  have h := (((hasDerivAt_id' x).const_mul (2 * π * I : ℂ))).cexp
  exact h.congr_deriv (by rw [WW]; ring)

lemma differentiable_WW : Differentiable ℂ WW := fun x => (hasDerivAt_WW x).differentiableAt

lemma WW_add_one (x : ℂ) : WW (x + 1) = WW x := by
  rw [WW, mul_add, Complex.exp_add, mul_one, Complex.exp_two_pi_mul_I, mul_one, WW]

lemma WW_ne (x : ℂ) : WW x ≠ 0 := Complex.exp_ne_zero _

lemma WW_zero : WW 0 = 1 := by simp [WW]

lemma norm_WW (x : ℂ) : ‖WW x‖ = Real.exp (-(2 * π * x.im)) := by
  rw [WW, Complex.norm_exp]; congr 1
  simp

lemma WW_eq_one {x : ℂ} : WW x = 1 ↔ ∃ n : ℤ, x = n := by
  rw [WW, Complex.exp_eq_one_iff]
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, mul_left_cancel₀ (show (2 * π * I : ℂ) ≠ 0 by simp [hpi]) (by rw [hn]; ring)⟩
  · rintro ⟨n, rfl⟩; exact ⟨n, by ring⟩

lemma WW_surj {w : ℂ} (hw : w ≠ 0) : ∃ x, WW x = w := by
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  refine ⟨Complex.log w / (2 * π * I), ?_⟩
  rw [WW, mul_div_cancel₀ _ (by simp [hpi]), Complex.exp_log hw]

lemma factor {F : ℂ → ℂ} (hF : AnalyticAt ℂ F 0) (h0 : F 0 = 0) : ∃ w : ℂ → ℂ, AnalyticAt ℂ w 0 ∧ (∀ᶠ x in 𝓝 (0 : ℂ), F x = x * w x) ∧ w 0 = deriv F 0 := by
  have h2 : ((1 : ℕ) : ℕ∞) ≤ analyticOrderAt F 0 := by
    rw [Nat.cast_one, Order.one_le_iff_ne_zero, ne_eq, hF.analyticOrderAt_eq_zero, not_not]; exact h0
  obtain ⟨w, hw, he⟩ := (natCast_le_analyticOrderAt hF).1 h2
  have he : ∀ᶠ x in 𝓝 (0 : ℂ), F x = x * w x := he.mono fun x hx => by simpa using hx
  refine ⟨w, hw, he, ?_⟩
  rw [EventuallyEq.deriv_eq he]
  have h1 : deriv (fun x => x * w x) 0 = _ := ((hasDerivAt_id' (0 : ℂ)).mul hw.differentiableAt.hasDerivAt).deriv
  rw [h1]; simp

/-- the integers in `ℂ` -/
def ZZ : Set ℂ := range fun n : ℤ => (n : ℂ)

lemma WW_eq_one' {x : ℂ} : WW x = 1 ↔ x ∈ ZZ := by
  rw [WW_eq_one]; exact ⟨fun ⟨n, h⟩ => ⟨n, h.symm⟩, fun ⟨n, h⟩ => ⟨n, h.symm⟩⟩

lemma isClosed_ZZ : IsClosed ZZ := by
  have : ZZ = WW ⁻¹' {1} := by ext x; exact WW_eq_one'.symm
  rw [this]; exact isClosed_singleton.preimage differentiable_WW.continuous

lemma periodic_int {α : Type*} {F : ℂ → α} (h : ∀ x, F (x + 1) = F x) (x : ℂ) (n : ℤ) : F (x + n) = F x := by
  have : Function.Periodic F 1 := h
  simpa using this.int_mul n x

lemma add_int_mem {x : ℂ} (n : ℤ) : x + n ∈ ZZ ↔ x ∈ ZZ := by
  rw [← WW_eq_one', ← WW_eq_one', periodic_int WW_add_one]

/-- **The form of `Q_*` when the marks are the integers.** -/
lemma Q_form {Q h : ℂ → ℂ} (hQ : DifferentiableOn ℂ Q ZZᶜ) (hper : ∀ x ∉ ZZ, Q (x + 1) = Q x) {K : ℝ} (hK : 0 ≤ K)
    (hg : ∀ x : ℂ, 1 ≤ |x.im| → ‖Q x‖ ≤ K * (1 + ‖x‖) ^ 4) (hh : AnalyticAt ℂ h 0)
    (hhQ : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * Q x) (h0 : h 0 = 1) :
    ∃ A₀ A₁ A₂ : ℂ, A₀ + A₁ + A₂ = -(4 * π ^ 2) ∧ ∀ x ∉ ZZ, Q x * (WW x - 1) ^ 2 = A₀ + A₁ * WW x + A₂ * WW x ^ 2 := by
  have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  have hWa : AnalyticAt ℂ WW 0 := differentiable_WW.analyticAt 0
  obtain ⟨ω, hω, hWω, hω0⟩ := factor (F := fun x => WW x - 1) (hWa.sub analyticAt_const) (by simp [WW_zero])
  have hω0 : ω 0 = 2 * π * I := by
    rw [hω0, ((hasDerivAt_WW 0).sub_const 1).deriv, WW_zero, mul_one]
  have hωne : ω 0 ≠ 0 := by rw [hω0]; simp [hpi]
  -- the double pole
  obtain ⟨N₂, hN₂, hN, -⟩ := factor (F := fun x => h x + 4 * π ^ 2 * WW x / ω x ^ 2)
    (hh.add ((analyticAt_const.mul hWa).div (hω.pow 2) (pow_ne_zero 2 hωne))) (by
      rw [h0, hω0, WW_zero, mul_pow, mul_pow, I_sq]; field_simp; ring)
  set b := N₂ 0
  -- the simple pole
  obtain ⟨g, hg1, hgN, -⟩ := factor (F := fun x => N₂ x - b * π * I * (WW x + 1) / ω x)
    (hN₂.sub ((analyticAt_const.mul (hWa.add analyticAt_const)).div hω hωne)) (by
      rw [hω0, WW_zero]; have := I_ne_zero; field_simp; simp only [b]; ring)
  set T : ℂ → ℂ := fun x => Q x + 4 * π ^ 2 * WW x / (WW x - 1) ^ 2 - b * π * I * (WW x + 1) / (WW x - 1)
  have hTper : ∀ x ∉ ZZ, T (x + 1) = T x := fun x hx => by simp only [T]; rw [hper x hx, WW_add_one]
  have hTperZ : ∀ (n : ℤ), ∀ x ∉ ZZ, T (x + n) = T x := by
    classical
    intro n x hx
    have := periodic_int (F := fun x => if x ∈ ZZ then (0 : ℂ) else T x) (fun y => by
      have h1 : y + 1 ∈ ZZ ↔ y ∈ ZZ := by simpa using add_int_mem (x := y) 1
      by_cases hy : y ∈ ZZ
      · simp [h1, hy]
      · simp only [h1, hy, ite_false]; exact hTper y hy) x n
    have h2 : x + n ∉ ZZ := fun h => hx ((add_int_mem n).1 h)
    simpa [hx, h2] using this
  have hT0 : ∀ᶠ x in 𝓝[≠] (0 : ℂ), x ∉ ZZ ∧ T x = g x := by
    have hωe : ∀ᶠ x in 𝓝 (0 : ℂ), ω x ≠ 0 := hω.continuousAt.eventually_ne hωne
    filter_upwards [hhQ, hWω.filter_mono nhdsWithin_le_nhds, hN.filter_mono nhdsWithin_le_nhds, hgN.filter_mono nhdsWithin_le_nhds,
      hωe.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with x a1 a2 a3 a4 a5 a6
    have a6 : x ≠ 0 := a6
    have a7 : WW x - 1 ≠ 0 := by rw [a2]; exact mul_ne_zero a6 a5
    refine ⟨fun h => a7 (sub_eq_zero.2 (WW_eq_one'.2 h)), ?_⟩
    have e1 : x ^ 2 * T x = x * (x * g x) := by
      have e0 : x ^ 2 * (Q x + 4 * π ^ 2 * WW x / (x * ω x) ^ 2) = x * N₂ x := by rw [← a3, a1]; field_simp
      have e2 : x * (b * π * I * (WW x + 1) / ω x) = x ^ 2 * (b * π * I * (WW x + 1) / (x * ω x)) := by field_simp
      simp only [T]; rw [a2, ← a4]; linear_combination e0 + e2
    have : x ^ 2 * T x = x ^ 2 * g x := by rw [e1]; ring
    exact mul_left_cancel₀ (pow_ne_zero 2 a6) this
  have hTd : DifferentiableOn ℂ T ZZᶜ := by
    have hW := differentiable_WW.differentiableOn (s := ZZᶜ)
    have hne : ∀ x ∈ ZZᶜ, WW x - 1 ≠ 0 := fun x hx h => hx (WW_eq_one'.1 (sub_eq_zero.1 h))
    exact (hQ.add ((hW.const_mul _).div ((hW.sub_const 1).pow 2) fun x hx => pow_ne_zero 2 (hne x hx))).sub
      (((hW.add_const 1).const_mul _).div (hW.sub_const 1) hne)
  obtain ⟨F, hF, hFT⟩ := entire_ext isClosed_ZZ hTd (by
    rintro _ ⟨n, rfl⟩
    have ht : Tendsto (fun y : ℂ => y - n) (𝓝[≠] (n : ℂ)) (𝓝[≠] 0) := tendsto_nhdsWithin_iff.2
      ⟨by have : ContinuousAt (fun y : ℂ => y - n) n := by fun_prop
          have := this.tendsto; rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds,
        by filter_upwards [self_mem_nhdsWithin] with y hy using sub_ne_zero.2 hy⟩
    refine ⟨fun y => g (y - n), AnalyticAt.comp (g := g) (by rwa [sub_self]) (analyticAt_id.sub analyticAt_const), ?_⟩
    filter_upwards [ht.eventually hT0] with y hy
    have h1 := hTperZ n (y - n) hy.1
    rw [sub_add_cancel] at h1
    exact ⟨fun h => hy.1 ((add_int_mem n).1 (by rwa [sub_add_cancel])), h1.trans hy.2⟩)
  have hFper : ∀ x, F (x + 1) = F x := by
    have hd : Dense ZZᶜ := (countable_range _).dense_compl ℝ
    have := Continuous.ext_on hd (f := fun x => F (x + 1)) (g := F) (by have := hF.continuous; fun_prop) hF.continuous fun x hx => by
      have h1 : x + 1 ∉ ZZ := fun h => hx (by simpa using (add_int_mem (x := x) 1).1 (by simpa using h))
      show F (x + 1) = F x
      rw [hFT x hx, hFT _ h1, hTper x hx]
    exact fun x => congrFun this x
  -- the growth
  have hWb : ∀ x : ℂ, 1 ≤ |x.im| → ‖WW x / (WW x - 1) ^ 2‖ ≤ 4 ∧ ‖(WW x + 1) / (WW x - 1)‖ ≤ 4 := by
    intro x hx
    have he : Real.exp (-(2 * π)) ≤ 1 / 2 := by
      have h1 : Real.exp (-(2 * π)) ≤ Real.exp (-1) := Real.exp_le_exp.2 (by linarith [Real.pi_gt_three])
      have h2 := Real.exp_neg_one_lt_d9; linarith
    rcases le_total 0 x.im with h | h
    · rw [abs_of_nonneg h] at hx
      have h1 : ‖WW x‖ ≤ 1 / 2 := by
        rw [norm_WW]; exact (Real.exp_le_exp.2 (by nlinarith [Real.pi_pos])).trans he
      have h2 : 1 / 2 ≤ ‖WW x - 1‖ := by
        have := norm_sub_norm_le 1 (WW x); rw [norm_one, norm_sub_rev] at this; linarith
      have h3 : ‖WW x + 1‖ ≤ 3 / 2 := (norm_add_le _ _).trans (by rw [norm_one]; linarith)
      constructor
      · rw [norm_div, norm_pow, div_le_iff₀ (by positivity)]; nlinarith
      · rw [norm_div, div_le_iff₀ (by positivity)]; linarith
    · rw [abs_of_nonpos h] at hx
      have h1 : 2 ≤ ‖WW x‖ := by
        rw [norm_WW]
        have h3 : Real.exp (2 * π) ≤ Real.exp (-(2 * π * x.im)) := Real.exp_le_exp.2 (by nlinarith [Real.pi_pos])
        have h4 : Real.exp (2 * π) * Real.exp (-(2 * π)) = 1 := by rw [← Real.exp_add]; simp
        have h5 := Real.exp_pos (2 * π)
        nlinarith
      have h2 : ‖WW x‖ / 2 ≤ ‖WW x - 1‖ := by
        have := norm_sub_norm_le (WW x) 1; rw [norm_one] at this; linarith
      have h3 : ‖WW x + 1‖ ≤ 3 / 2 * ‖WW x‖ := (norm_add_le _ _).trans (by rw [norm_one]; linarith)
      have h6 : 0 < ‖WW x - 1‖ := by linarith
      constructor
      · rw [norm_div, norm_pow, div_le_iff₀ (by positivity)]
        have : (‖WW x‖ / 2) ^ 2 ≤ ‖WW x - 1‖ ^ 2 := by gcongr
        nlinarith
      · rw [norm_div, div_le_iff₀ h6]; linarith
  set K₁ := K + 16 * π ^ 2 + 4 * ‖b‖ * π
  have hK1 : 0 ≤ K₁ := by positivity
  have hT1 : ∀ x : ℂ, 1 ≤ |x.im| → ‖F x‖ ≤ K₁ * (1 + ‖x‖) ^ 4 := by
    intro x hx
    have hxZ : x ∉ ZZ := by rintro ⟨n, rfl⟩; simp at hx; norm_num at hx
    obtain ⟨a1, a2⟩ := hWb x hx
    rw [hFT x hxZ]
    have e : T x = Q x + 4 * π ^ 2 * (WW x / (WW x - 1) ^ 2) - b * π * I * ((WW x + 1) / (WW x - 1)) := by simp only [T]; ring
    have b1 : ‖(4 * π ^ 2 * (WW x / (WW x - 1) ^ 2) : ℂ)‖ ≤ 16 * π ^ 2 := by
      rw [norm_mul, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le, Complex.norm_ofNat]
      nlinarith [sq_nonneg π]
    have b2 : ‖b * π * I * ((WW x + 1) / (WW x - 1))‖ ≤ 4 * ‖b‖ * π := by
      rw [norm_mul, norm_mul, norm_mul, Complex.norm_I, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le, mul_one]
      have : 0 ≤ ‖b‖ * π := by positivity
      nlinarith
    have b3 : 1 ≤ (1 + ‖x‖) ^ 4 := one_le_pow₀ (by linarith [norm_nonneg x])
    rw [e]
    refine (norm_sub_le _ _).trans ((add_le_add (norm_add_le _ _) le_rfl).trans ?_)
    have b4 := hg x hx
    have b5 : 0 ≤ (16 * π ^ 2 + 4 * ‖b‖ * π) := by positivity
    simp only [K₁]; nlinarith
  obtain ⟨M, hM⟩ := (isCompact_closedBall (0 : ℂ) 2).exists_bound_of_continuousOn hF.continuous.continuousOn
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 (mem_closedBall_self (by norm_num)))
  have hconst := const_of_periodic 4 F hF hFper ⟨K₁ + M, fun x => by
    have b3 : 1 ≤ (1 + ‖x‖) ^ 4 := one_le_pow₀ (by linarith [norm_nonneg x])
    rcases le_total 1 |x.im| with h | h
    · refine (hT1 x h).trans ?_
      gcongr; linarith
    · have h1 : F (x + (-⌊x.re⌋ : ℤ)) = F x := periodic_int hFper x _
      rw [← h1]
      refine (hM _ (mem_closedBall_zero_iff.2 ?_)).trans (by nlinarith)
      refine (Complex.norm_le_abs_re_add_abs_im _).trans ?_
      have h2 : (x + ((-⌊x.re⌋ : ℤ) : ℂ)).re = Int.fract x.re := by
        rw [Complex.add_re, Complex.intCast_re, Int.cast_neg]; exact (sub_eq_add_neg _ _).symm
      have h3 : (x + ((-⌊x.re⌋ : ℤ) : ℂ)).im = x.im := by simp
      rw [h2, h3, abs_of_nonneg (Int.fract_nonneg _)]
      linarith [Int.fract_lt_one x.re]⟩
  refine ⟨F 0 - b * π * I, -2 * F 0 - 4 * π ^ 2, F 0 + b * π * I, by ring, fun x hx => ?_⟩
  have hne : WW x - 1 ≠ 0 := fun h => hx (WW_eq_one'.1 (sub_eq_zero.1 h))
  have e1 := hFT x hx
  rw [hconst x] at e1
  have e2 : Q x = F 0 - 4 * π ^ 2 * WW x / (WW x - 1) ^ 2 + b * π * I * (WW x + 1) / (WW x - 1) := by rw [e1]; simp only [T]; ring
  rw [e2]; field_simp; ring

end integers

end MLC.Ident
