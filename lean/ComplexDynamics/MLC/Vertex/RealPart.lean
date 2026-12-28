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

/-! # Vertex, Real Part

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 1. The lower bound for `Re Z` -/

/-- One step of the Taylor expansion with a bound for the quotient. -/
lemma taylor_step {Φ : ℂ → ℂ} {ρ C : ℝ} (hρ : 0 < ρ) (hd : DifferentiableOn ℂ Φ (ball 0 ρ))
    (hC : ∀ t ∈ ball (0 : ℂ) ρ, ‖Φ t‖ ≤ C) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 ρ) ∧ (∀ t ∈ ball (0 : ℂ) ρ, ‖g t‖ ≤ 2 * C / ρ) ∧
      ∀ t, Φ t = Φ 0 + t * g t := by
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) ρ := mem_ball_self hρ
  refine ⟨dslope Φ 0, (Complex.differentiableOn_dslope (isOpen_ball.mem_nhds h0)).2 hd, fun t ht => ?_, fun t => ?_⟩
  · refine norm_dslope_le_div_of_mapsTo_ball hd (fun w hw => ?_) ht
    rw [mem_closedBall, dist_eq_norm]
    linarith [norm_sub_le (Φ w) (Φ 0), hC w hw, hC 0 h0]
  · have := sub_smul_dslope Φ 0 t
    rw [sub_zero, smul_eq_mul] at this
    rw [this]; ring

/-- Taylor expansions of orders one and two with constants that depend only on the radius and the bound. -/
lemma taylor {ρ C : ℝ} (hρ : 0 < ρ) (hC0 : 0 ≤ C) : ∃ K : ℝ, 1 ≤ K ∧ ∀ Φ : ℂ → ℂ, DifferentiableOn ℂ Φ (ball 0 ρ) →
    (∀ t ∈ ball (0 : ℂ) ρ, ‖Φ t‖ ≤ C) → ∃ b : ℂ, ‖deriv Φ 0‖ ≤ K ∧ ‖b‖ ≤ K ∧
      (∀ t ∈ ball (0 : ℂ) ρ, ‖Φ t - (Φ 0 + deriv Φ 0 * t)‖ ≤ K * ‖t‖ ^ 2) ∧
      ∀ t ∈ ball (0 : ℂ) ρ, ‖Φ t - (Φ 0 + deriv Φ 0 * t + b * t ^ 2)‖ ≤ K * ‖t‖ ^ 3 := by
  set C₁ := 2 * C / ρ
  set C₂ := 2 * C₁ / ρ
  set C₃ := 2 * C₂ / ρ
  have hC1 : 0 ≤ C₁ := by positivity
  have hC2 : 0 ≤ C₂ := by positivity
  have hC3 : 0 ≤ C₃ := by positivity
  refine ⟨1 + C₁ + C₂ + C₃, by linarith, fun Φ hd hb => ?_⟩
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) ρ := mem_ball_self hρ
  obtain ⟨g, hg, hgb, eg⟩ := taylor_step hρ hd hb
  obtain ⟨h, hh, hhb, eh⟩ := taylor_step hρ hg hgb
  obtain ⟨l, -, hlb, el⟩ := taylor_step hρ hh hhb
  have hder : deriv Φ 0 = g 0 := by
    have hg' := (hg.differentiableAt (isOpen_ball.mem_nhds h0)).hasDerivAt
    have h1 := ((hasDerivAt_id' (0 : ℂ)).fun_mul hg').const_add (Φ 0)
    have h2 : (fun t => Φ 0 + t * g t) = Φ := funext fun t => (eg t).symm
    rw [h2] at h1
    simpa using h1.deriv
  rw [hder]
  refine ⟨h 0, by linarith [hgb 0 h0], by linarith [hhb 0 h0], fun t ht => ?_, fun t ht => ?_⟩
  · have : Φ t - (Φ 0 + g 0 * t) = t ^ 2 * h t := by linear_combination eg t + t * eh t
    rw [this, norm_mul, norm_pow, mul_comm]
    gcongr; linarith [hhb t ht]
  · have : Φ t - (Φ 0 + g 0 * t + h 0 * t ^ 2) = t ^ 3 * l t := by
      linear_combination eg t + t * eh t + t ^ 2 * el t
    rw [this, norm_mul, norm_pow, mul_comm]
    gcongr; linarith [hlb t ht]

/-- Harnack's inequality (2.6) for the real part, both sides. -/
lemma harnack {h : ℂ → ℂ} (hd : DifferentiableOn ℂ h (ball 0 1)) (hp : ∀ z ∈ ball (0 : ℂ) 1, 0 < (h z).re)
    {z : ℂ} (hz : ‖z‖ < 1) : (1 - ‖z‖) * (h 0).re ≤ (1 + ‖z‖) * (h z).re ∧
      (1 - ‖z‖) * (h z).re ≤ (1 + ‖z‖) * (h 0).re := by
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hz' : z ∈ ball (0 : ℂ) 1 := by simpa using hz
  have hp0 := hp 0 h0
  have hre : ∀ w ∈ ball (0 : ℂ) 1, 0 < (h w + starRingEnd ℂ (h 0)).re := fun w hw => by
    simp only [add_re, conj_re]; linarith [hp w hw]
  have hne : ∀ w ∈ ball (0 : ℂ) 1, h w + starRingEnd ℂ (h 0) ≠ 0 := fun w hw h' => by
    have := hre w hw; rw [h'] at this; simp at this
  have key : ∀ w ∈ ball (0 : ℂ) 1, ‖(h w - h 0) / (h w + starRingEnd ℂ (h 0))‖ ≤ 1 := fun w hw => by
    rw [norm_div, div_le_one (norm_pos_iff.2 (hne w hw)), ← sq_le_sq₀ (norm_nonneg _) (norm_nonneg _),
      Complex.sq_norm, Complex.sq_norm, normSq_apply, normSq_apply]
    simp only [sub_re, add_re, conj_re, sub_im, add_im, conj_im]
    nlinarith [hp w hw]
  have hS := dist_le_div_mul_dist_of_mapsTo_ball (R₂ := 1)
    (f := fun w => (h w - h 0) / (h w + starRingEnd ℂ (h 0)))
    ((hd.sub_const _).div (hd.add_const _) hne) (fun w hw => by simpa using key w hw) hz'
  simp only [sub_self, zero_div, dist_zero_right, div_one, one_mul] at hS
  have hpz := hp z hz'
  set t := ‖z‖
  rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (hne z hz')), ← sq_le_sq₀ (norm_nonneg _) (by positivity), mul_pow,
    Complex.sq_norm (h z - h 0), Complex.sq_norm (h z + _), normSq_apply, normSq_apply] at hS
  simp only [sub_re, add_re, conj_re, sub_im, add_im, conj_im] at hS
  have ht : 0 ≤ t := norm_nonneg z
  have ht2 : t ^ 2 ≤ 1 := by nlinarith
  have h1 : ((h z).re - (h 0).re) ^ 2 ≤ (t * ((h z).re + (h 0).re)) ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.2 ht2) (sq_nonneg ((h z).im - (h 0).im))]
  have h2 := abs_le_of_sq_le_sq' h1 (by positivity)
  constructor <;> nlinarith [h2.1, h2.2]

/-- The point `e^{iθ}` near a root of unity of bounded order (Dirichlet). -/
lemma dirichlet {ζ : ℂ} (hζ : ‖ζ‖ = 1) {N : ℕ} (hN : 0 < N) : ∃ (r : ℕ) (η : ℂ) (τ : ℝ), 1 ≤ r ∧ r ≤ N ∧
    IsPrimitiveRoot η r ∧ η = ζ * exp (τ * I) ∧ |τ| ≤ 7 / (N * r) := by
  set ξ : ℝ := arg ζ / (2 * π)
  obtain ⟨q, hq, hqN⟩ := Real.exists_rat_abs_sub_le_and_den_le ξ hN
  have hpi := Real.pi_pos
  have hden : (0 : ℝ) < q.den := by exact_mod_cast q.den_pos
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨q.den, exp (2 * π * I * q), 2 * π * (q - ξ), q.den_pos, hqN, ?_, ?_, ?_⟩
  · have h := Complex.isPrimitiveRoot_exp_rat q
    convert h using 2
  · have h1 : ζ = exp (2 * π * ξ * I) := by
      have := Complex.norm_mul_exp_arg_mul_I ζ
      rw [hζ, ofReal_one, one_mul] at this
      rw [← this]; congr 2
      simp only [ξ]; push_cast; field_simp
    rw [h1, ← exp_add]; congr 1; push_cast; ring
  · rw [abs_mul, abs_of_pos (by positivity : 0 < 2 * π), abs_sub_comm]
    calc 2 * π * |ξ - q| ≤ 2 * π * (1 / ((N + 1) * q.den)) := by gcongr
      _ ≤ 7 * (1 / (N * q.den)) := by
          gcongr
          · linarith [Real.pi_lt_d2]
          · linarith
      _ = _ := by ring

/-- What the last part of the proof of Lemma 5.3(a) uses about `Z`: it is bounded on `D(0, 1 + c)`, `Z(1) = 0`,
`Z'(1) = -1`, `Re Z > 0` in the disk, and `Re Z ≥ 0` at the parameters with multiplier `1 - x` in the component
attached at the root of unity `η`. In the paper this point is `η (1 + (x + O(x²)) / r²)`; it is
`η exp (Z' (1 - x) / r²)` with the function `Z'` of the attached component, and that is the form used here. -/
structure SatFun (c C A x₀ : ℝ) (Z : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ Z (ball 0 (1 + c))
  bdd : ∀ μ ∈ ball (0 : ℂ) (1 + c), ‖Z μ‖ ≤ C
  one : Z 1 = 0
  der : deriv Z 1 = -1
  pos : ∀ μ ∈ ball (0 : ℂ) 1, 0 < (Z μ).re
  sat : ∀ (r : ℕ) (η : ℂ), 2 ≤ r → IsPrimitiveRoot η r → ∀ x : ℝ, 0 < x → x ≤ x₀ →
    ∃ δ : ℂ, ‖δ‖ ≤ A * x ^ 2 ∧ 0 ≤ (Z (η * exp ((x + δ) / r ^ 2))).re

/-- Taylor expansions of `Z` in the coordinate `t`, `μ = ζ e^t`, about the points of the circle. -/
lemma SatFun.expand {c C A x₀ : ℝ} (hc : 0 < c) (hC : 0 ≤ C) : ∃ ρ K : ℝ, 0 < ρ ∧ ρ ≤ 1 ∧ 1 ≤ K ∧
    ∀ Z, SatFun c C A x₀ Z → ∀ ζ : ℂ, ‖ζ‖ = 1 → ∃ D b : ℂ, ‖D‖ ≤ K ∧ ‖b‖ ≤ K ∧ (ζ = 1 → D = -1) ∧
      (∀ t : ℂ, ‖t‖ < ρ → ‖Z (ζ * exp t) - (Z ζ + D * t)‖ ≤ K * ‖t‖ ^ 2) ∧
      ∀ t : ℂ, ‖t‖ < ρ → ‖Z (ζ * exp t) - (Z ζ + D * t + b * t ^ 2)‖ ≤ K * ‖t‖ ^ 3 := by
  have hl : 0 < Real.log (1 + c) := Real.log_pos (by linarith)
  set ρ := min (Real.log (1 + c)) 1
  have hρ : 0 < ρ := lt_min hl one_pos
  obtain ⟨K, hK, hT⟩ := taylor hρ hC
  refine ⟨ρ, K, hρ, min_le_right _ _, hK, fun Z hZ ζ hζ => ?_⟩
  have hm : ∀ t ∈ ball (0 : ℂ) ρ, ζ * exp t ∈ ball (0 : ℂ) (1 + c) := fun t ht => by
    rw [mem_ball_zero_iff] at ht ⊢
    rw [norm_mul, hζ, one_mul, Complex.norm_exp, ← Real.lt_log_iff_exp_lt (by linarith)]
    exact (re_le_norm t).trans_lt (ht.trans_le (min_le_left _ _))
  obtain ⟨b, h1, h2, h3, h4⟩ := hT (fun t => Z (ζ * exp t))
    (hZ.diff.comp (by fun_prop) hm) (fun t ht => hZ.bdd _ (hm t ht))
  simp only [exp_zero, mul_one] at h3 h4
  refine ⟨_, b, h1, h2, ?_, fun t ht => h3 t (by simpa using ht), fun t ht => h4 t (by simpa using ht)⟩
  rintro rfl
  have hd : HasDerivAt Z (-1) (1 * exp 0) := by
    rw [exp_zero, mul_one, ← hZ.der]
    exact (hZ.diff.differentiableAt (isOpen_ball.mem_nhds (by simpa using hc))).hasDerivAt
  have := (hd.comp (0 : ℂ) ((hasDerivAt_exp 0).const_mul 1)).deriv
  simpa [Function.comp_def] using this

lemma half_le_one_sub_exp {v : ℝ} (h0 : 0 ≤ v) (h1 : v ≤ 1) : v / 2 ≤ 1 - Real.exp (-v) := by
  have h2 := Real.add_one_le_exp v
  have h3 : Real.exp (-v) * Real.exp v = 1 := by rw [← Real.exp_add]; simp
  have h4 := Real.exp_pos (-v)
  nlinarith

/-- A lower bound at the center, and with it at the points `ζ e^{-v}` (Harnack). -/
lemma SatFun.inner {c C A x₀ : ℝ} (hc : 0 < c) (hC : 0 ≤ C) : ∃ p₀ : ℝ, 0 < p₀ ∧ ∀ Z, SatFun c C A x₀ Z →
    p₀ ≤ (Z 0).re ∧ ∀ ζ : ℂ, ‖ζ‖ = 1 → ∀ v : ℝ, 0 < v → v ≤ 1 → p₀ * v / 4 ≤ (Z (ζ * exp (-v : ℝ))).re := by
  obtain ⟨ρ, K, hρ, hρ1, hK, H⟩ := SatFun.expand (A := A) (x₀ := x₀) hc hC
  set v := ρ / (2 * K)
  have hK0 : 0 < K := by linarith
  have hv : 0 < v := by positivity
  have hvρ : v < ρ := by
    rw [div_lt_iff₀ (by positivity)]; nlinarith
  have hvK : K * v = ρ / 2 := by simp only [v]; field_simp
  have hZd : ∀ Z, SatFun c C A x₀ Z → DifferentiableOn ℂ Z (ball 0 1) := fun Z hZ =>
    hZ.diff.mono (ball_subset_ball (by linarith))
  have hn : ∀ ζ : ℂ, ‖ζ‖ = 1 → ∀ w : ℝ, ‖ζ * exp (-w : ℝ)‖ = Real.exp (-w) := fun ζ hζ w => by
    rw [norm_mul, hζ, one_mul, Complex.norm_exp, ofReal_re]
  have key : ∀ Z, SatFun c C A x₀ Z → v ^ 2 / 8 ≤ (Z 0).re := fun Z hZ => by
    obtain ⟨D, b, -, -, hD, h, -⟩ := H Z hZ 1 (by simp)
    have h1 := h (-v : ℝ) (by rw [Complex.norm_real, norm_neg, Real.norm_of_nonneg hv.le]; exact hvρ)
    rw [hD rfl, hZ.one, Complex.norm_real, norm_neg, Real.norm_of_nonneg hv.le] at h1
    have h2 := (abs_le.1 ((abs_re_le_norm _).trans h1)).1
    simp only [sub_re, zero_add, neg_mul, one_mul, neg_re, ofReal_re] at h2
    have h3 : v / 2 ≤ (Z (exp (-v : ℝ))).re := by
      have e : K * v ^ 2 = ρ / 2 * v := by rw [← hvK]; ring
      nlinarith
    have h4 := (harnack (hZd Z hZ) hZ.pos (z := exp (-v : ℝ)) (by
      have := hn 1 (by simp) v; rw [one_mul] at this
      rw [this]; exact Real.exp_lt_one_iff.2 (by linarith))).2
    have h5 := hn 1 (by simp) v
    rw [one_mul] at h5
    rw [h5] at h4
    have h6 := half_le_one_sub_exp hv.le (hvρ.le.trans hρ1)
    have h7 : Real.exp (-v) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    have h8 := hZ.pos 0 (by simp)
    nlinarith
  refine ⟨v ^ 2 / 8, by positivity, fun Z hZ => ⟨key Z hZ, fun ζ hζ w hw hw1 => ?_⟩⟩
  have h7 : Real.exp (-w) < 1 := Real.exp_lt_one_iff.2 (by linarith)
  have h4 := (harnack (hZd Z hZ) hZ.pos (z := ζ * exp (-w : ℝ)) (by rw [hn ζ hζ]; exact h7)).1
  have h8 := hZ.pos (ζ * exp (-w : ℝ)) (by rw [mem_ball_zero_iff, hn ζ hζ]; exact h7)
  rw [hn ζ hζ] at h4
  have h6 := half_le_one_sub_exp hw.le hw1
  have := key Z hZ
  have hp : 0 < v ^ 2 / 8 := by positivity
  nlinarith

/-- The points of the components attached to `H`, with `x` fixed. -/
lemma SatFun.sat' {c C A x₀ x : ℝ} {Z : ℂ → ℂ} (hZ : SatFun c C A x₀ Z) (hx : 0 < x) (hx0 : x ≤ x₀)
    (hA : A * x ≤ 1 / 2) {r : ℕ} {η : ℂ} (hr : 2 ≤ r) (hη : IsPrimitiveRoot η r) :
    ∃ s : ℂ, x / (2 * r ^ 2) ≤ s.re ∧ ‖s‖ ≤ 2 * x / r ^ 2 ∧ 0 ≤ (Z (η * exp s)).re := by
  obtain ⟨δ, h1, h2⟩ := hZ.sat r η hr hη x hx hx0
  have hr0 : (0 : ℝ) < r := by exact_mod_cast (by omega : 0 < r)
  have h3 : ‖δ‖ ≤ x / 2 := by nlinarith
  have e : ((x : ℂ) + δ) / (r : ℂ) ^ 2 = ((1 / (r : ℝ) ^ 2 : ℝ) : ℂ) * (x + δ) := by push_cast; ring
  refine ⟨_, ?_, ?_, h2⟩
  · rw [e, re_ofReal_mul, add_re, ofReal_re]
    have := (abs_le.1 (abs_re_le_norm δ)).1
    calc x / (2 * r ^ 2) = 1 / (r : ℝ) ^ 2 * (x / 2) := by field_simp
      _ ≤ _ := by gcongr; linarith
  · rw [e, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    have : ‖(x : ℂ) + δ‖ ≤ 2 * x := by
      refine (norm_add_le _ _).trans ?_
      rw [Complex.norm_real, Real.norm_of_nonneg hx.le]; linarith
    calc _ ≤ 1 / (r : ℝ) ^ 2 * (2 * x) := by gcongr
      _ = _ := by ring

set_option maxHeartbeats 800000 in
/-- **Near `ζ = 1`**: the coefficient of `τ²` in `Re Z(e^{iτ})` is at least `x / 160`, by the satellite at
`e(1/N)`; so `Re Z(e^{iτ}) ≥ (x / 320) τ²` for `|τ| ≤ 7 / N`. -/
lemma SatFun.near_one {c C A x₀ x ρ K : ℝ} {Z : ℂ → ℂ} (hZ : SatFun c C A x₀ Z) (hx : 0 < x) (hx0 : x ≤ x₀)
    (hA : A * x ≤ 1 / 2) (hx1 : x ≤ 1) (hK : 1 ≤ K) {b : ℂ} (hb : ‖b‖ ≤ K)
    (h3 : ∀ t : ℂ, ‖t‖ < ρ → ‖Z (exp t) - (-t + b * t ^ 2)‖ ≤ K * ‖t‖ ^ 3)
    {N : ℕ} (hN2 : 2 ≤ N) (hN : 4000 * K / x ≤ N) (hNρ : 9 / N < ρ) {τ : ℝ} (hτ : |τ| ≤ 7 / N) :
    x / 320 * τ ^ 2 ≤ (Z (exp (τ * I))).re := by
  have hN0 : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hK0 : 0 < K := by linarith
  have hpi := Real.pi_pos
  have hNx : 4000 * K ≤ N * x := by rwa [div_le_iff₀ hx] at hN
  have hbre := abs_le.1 (abs_re_le_norm b)
  have ha : x / 160 ≤ -b.re := by
    obtain ⟨s, s1, s2, s3⟩ := hZ.sat' hx hx0 hA hN2 (Complex.isPrimitiveRoot_exp N (by omega))
    set T : ℝ := 2 * π / N
    have hT0 : 0 < T := by positivity
    have hT7 : T ≤ 7 / N := by simp only [T]; gcongr; linarith [Real.pi_lt_d2]
    have hNN : (N : ℝ) ≤ N ^ 2 := by
      have : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
      nlinarith only [this]
    have hs' : ‖s‖ ≤ 2 / N := s2.trans (by
      rw [div_le_div_iff₀ (by positivity) hN0]; nlinarith only [hx1, hNN])
    set t : ℂ := T * I + s
    have ht : ‖t‖ ≤ 9 / N := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hT0.le]
      calc _ ≤ 7 / (N : ℝ) + 2 / N := add_le_add hT7 hs'
        _ = _ := by ring
    have e : exp (2 * π * I / N) * exp s = exp t := by
      rw [← exp_add]; congr 1; simp only [t, T]; push_cast; ring
    rw [e] at s3
    have h4 := (abs_le.1 ((abs_re_le_norm _).trans (h3 t (ht.trans_lt hNρ)))).2
    have et : b * t ^ 2 = -((T ^ 2 : ℝ) : ℂ) * b + b * (2 * T * I * s + s ^ 2) := by
      simp only [t]; push_cast; ring_nf; rw [I_sq]; ring
    have h5 : ‖b * (2 * T * I * s + s ^ 2)‖ ≤ K * (2 * T * ‖s‖ + ‖s‖ ^ 2) := by
      rw [norm_mul]; gcongr
      refine (norm_add_le _ _).trans (le_of_eq ?_)
      simp [abs_of_pos hT0]
    have h6 := (abs_le.1 ((abs_re_le_norm _).trans h5)).2
    have h7 : t.re = s.re := by simp [t]
    rw [et] at h4
    simp only [sub_re, add_re, neg_re, h7, ← ofReal_neg, re_ofReal_mul] at h4
    -- multiply by `N²`
    have m1 : N ^ 2 * (K * (2 * T * ‖s‖ + ‖s‖ ^ 2)) ≤ K * (32 / N) := by
      calc _ ≤ (N : ℝ) ^ 2 * (K * (2 * (7 / N) * (2 * x / N ^ 2) + 2 / N * (2 * x / N ^ 2))) := by
            rw [sq ‖s‖]; gcongr
        _ = K * (32 / N) * x := by field_simp; ring
        _ ≤ _ := mul_le_of_le_one_right (by positivity) hx1
    have m2 : N ^ 2 * (K * ‖t‖ ^ 3) ≤ K * (729 / N) := by
      calc _ ≤ (N : ℝ) ^ 2 * (K * (9 / N) ^ 3) := by gcongr
        _ = _ := by field_simp; ring
    have m3 : (N : ℝ) ^ 2 * T ^ 2 = 4 * π ^ 2 := by simp only [T]; field_simp; ring
    have m4 : x / 2 ≤ (N : ℝ) ^ 2 * s.re := by
      calc x / 2 = (N : ℝ) ^ 2 * (x / (2 * N ^ 2)) := by field_simp
        _ ≤ _ := by gcongr
    have m5 : K * (761 / N) ≤ x / 4 := by
      rw [← mul_div_assoc, div_le_iff₀ hN0]; linarith
    have m5' : K * (32 / N) + K * (729 / N) = K * (761 / N) := by ring
    have m6 : (0 : ℝ) ≤ N ^ 2 * (-s.re + (-T ^ 2 * b.re + K * (2 * T * ‖s‖ + ‖s‖ ^ 2)) + K * ‖t‖ ^ 3) := by
      apply mul_nonneg (by positivity); linarith
    have m7 : x / 4 ≤ 4 * π ^ 2 * (-b.re) := by rw [← m3]; linarith
    have hb0 : 0 < -b.re := by
      by_contra hc; push Not at hc
      have := mul_nonpos_of_nonneg_of_nonpos (by positivity : 0 ≤ 4 * π ^ 2) hc
      linarith
    have hpi2 : π ^ 2 ≤ 10 := by nlinarith only [Real.pi_lt_d2, Real.pi_pos]
    have m8 : 4 * π ^ 2 * (-b.re) ≤ 40 * (-b.re) := by gcongr; linarith
    linarith
  have ht : ‖(τ : ℂ) * I‖ = |τ| := by simp
  have h4 := (abs_le.1 ((abs_re_le_norm _).trans (h3 (τ * I) (by
    rw [ht]; refine (hτ.trans ?_).trans_lt hNρ; gcongr; norm_num)))).1
  have et : b * (τ * I) ^ 2 = ((-τ ^ 2 : ℝ) : ℂ) * b := by
    rw [mul_pow, I_sq]; push_cast; ring
  rw [ht, et] at h4
  simp only [sub_re, add_re, neg_re, re_ofReal_mul, I_re, mul_zero, neg_zero, zero_add] at h4
  have h5 : K * |τ| ≤ x / 320 := by
    calc K * |τ| ≤ K * (7 / N) := by gcongr
      _ ≤ _ := by rw [← mul_div_assoc, div_le_iff₀ hN0]; linarith
  have h6 : K * |τ| ^ 3 ≤ x / 320 * τ ^ 2 := by
    rw [← sq_abs τ]
    calc _ = K * |τ| * |τ| ^ 2 := by ring
      _ ≤ _ := by gcongr
  linarith [mul_le_mul_of_nonneg_right ha (sq_nonneg τ)]

set_option maxHeartbeats 800000 in
/-- **Away from `1`**: the contradiction of the paper, with Hopf's lemma and the tangential derivative made explicit. -/
lemma SatFun.far {c C A x₀ x ρ K p₀ : ℝ} {Z : ℂ → ℂ} (hZ : SatFun c C A x₀ Z) (hx : 0 < x) (hx0 : x ≤ x₀)
    (hA : A * x ≤ 1 / 2) (hx1 : x ≤ 1) (hK : 1 ≤ K) (hp₀ : 0 < p₀) (hxρ : x ≤ ρ / 4)
    (hxp : 512 * K * x ≤ p₀) {ζ D : ℂ}
    (hin : ∀ v : ℝ, 0 < v → v ≤ 1 → p₀ * v / 4 ≤ (Z (ζ * exp (-v : ℝ))).re)
    (h2 : ∀ t : ℂ, ‖t‖ < ρ → ‖Z (ζ * exp t) - (Z ζ + D * t)‖ ≤ K * ‖t‖ ^ 2)
    (hcirc : ∀ τ : ℝ, 0 ≤ (Z (ζ * exp (τ * I))).re)
    {N : ℕ} (hN : 6400 * K / (p₀ * x) ≤ N) (hNρ : 28 / N < ρ)
    {v τ' : ℝ} (hv : 0 < v) (hv1 : v ≤ 1) (hvρ : v < ρ) (hvK : K * v ≤ p₀ / 16) (hτ' : 0 < τ') (hτρ : τ' < ρ)
    (hτK : K * τ' ≤ p₀ * x / 2304)
    (q1 : (Z ζ).re ≤ p₀ * v / 16) (q2 : N ^ 2 * (Z ζ).re ≤ p₀ * x / 128) (q3 : (Z ζ).re ≤ τ' * (p₀ * x / 2304))
    {r : ℕ} {η : ℂ} {τ : ℝ} (hr : 2 ≤ r) (hrN : r ≤ N) (hη : IsPrimitiveRoot η r) (he : η = ζ * exp (τ * I))
    (hτ : |τ| ≤ 7 / (N * r)) : False := by
  have hK0 : 0 < K := by linarith
  have hr0 : (0 : ℝ) < r := by exact_mod_cast (by omega : 0 < r)
  have hrN' : (r : ℝ) ≤ N := by exact_mod_cast hrN
  have hN0 : (0 : ℝ) < N := hr0.trans_le hrN'
  have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast (by omega : 1 ≤ r)
  have hN1 : (1 : ℝ) ≤ N := hr1.trans hrN'
  set p := (Z ζ).re
  have hp : 0 ≤ p := by simpa using hcirc 0
  -- Hopf
  have hR : D.re ≤ -(p₀ / 8) := by
    have hn : ‖((-v : ℝ) : ℂ)‖ = v := by rw [Complex.norm_real, norm_neg, Real.norm_of_nonneg hv.le]
    have h4 := (abs_le.1 ((abs_re_le_norm _).trans (h2 (-v : ℝ) (by rw [hn]; exact hvρ)))).2
    rw [hn, mul_comm D] at h4
    simp only [sub_re, add_re, re_ofReal_mul] at h4
    have h5 := hin v hv hv1
    have h6 : v * D.re ≤ v * -(p₀ / 8) := by nlinarith only [hv, hvK, q1, h4, h5]
    exact le_of_mul_le_mul_left h6 hv
  -- the tangential derivative
  have hT : ∀ σ : ℝ, |σ| < ρ → 0 ≤ p - σ * D.im + K * σ ^ 2 := fun σ hσ => by
    have hn : ‖(σ : ℂ) * I‖ = |σ| := by simp
    have h4 := (abs_le.1 ((abs_re_le_norm _).trans (h2 (σ * I) (by rw [hn]; exact hσ)))).2
    have e : (D * (σ * I)).re = -(σ * D.im) := by simp [mul_comm]
    rw [hn, sq_abs] at h4
    simp only [sub_re, add_re, e] at h4
    linarith [hcirc σ]
  have hI : |D.im| ≤ p₀ * x / 1152 := by
    have a1 := hT τ' (by rwa [abs_of_pos hτ'])
    have a2 := hT (-τ') (by rwa [abs_neg, abs_of_pos hτ'])
    have a3 : K * τ' ^ 2 ≤ τ' * (p₀ * x / 2304) := by
      calc _ = τ' * (K * τ') := by ring
        _ ≤ _ := by gcongr
    have a4 : (-τ') ^ 2 = τ' ^ 2 := by ring
    rw [a4] at a2
    rw [abs_le]
    constructor <;> refine le_of_mul_le_mul_left ?_ hτ' <;> linarith
  obtain ⟨s, s1, s2, s3⟩ := hZ.sat' hx hx0 hA hr hη
  set t : ℂ := τ * I + s
  have ht : ‖t‖ ≤ |τ| + ‖s‖ := (norm_add_le _ _).trans (by simp)
  have hτN : |τ| ≤ 7 / N := hτ.trans (by gcongr; exact le_mul_of_one_le_right hN0.le hr1)
  have hsx : ‖s‖ ≤ 2 * x := s2.trans (div_le_self (by positivity) (one_le_pow₀ hr1))
  have htρ : ‖t‖ < ρ := by
    have : 7 / (N : ℝ) = 28 / N / 4 := by ring
    rw [this] at hτN
    linarith
  rw [he, mul_assoc, ← exp_add] at s3
  have h4 := (abs_le.1 ((abs_re_le_norm _).trans (h2 t htρ))).2
  have et : (D * t).re = D.re * s.re - D.im * (τ + s.im) := by simp [t]
  simp only [sub_re, add_re, et] at h4
  have h5 : |D.im * (τ + s.im)| ≤ p₀ * x / 1152 * (|τ| + ‖s‖) := by
    rw [abs_mul]; gcongr
    exact (abs_add_le _ _).trans (by gcongr; exact abs_im_le_norm s)
  have h6 := (abs_le.1 h5).1
  have hsre : 0 ≤ s.re := le_trans (by positivity) s1
  have h7 : D.re * s.re ≤ -(p₀ / 8) * (x / (2 * r ^ 2)) := by nlinarith only [hp₀, hR, s1, hsre]
  have h8 : K * ‖t‖ ^ 2 ≤ K * (2 * |τ| ^ 2 + 2 * ‖s‖ ^ 2) := by
    gcongr
    have : ‖t‖ ^ 2 ≤ (|τ| + ‖s‖) ^ 2 := by gcongr
    linarith only [this, sq_nonneg (|τ| - ‖s‖)]
  -- multiply by `r²`
  have m1 : (r : ℝ) ^ 2 * p ≤ p₀ * x / 128 := le_trans (by gcongr) q2
  have m2 : (r : ℝ) ^ 2 * (p₀ * x / 1152 * (|τ| + ‖s‖)) ≤ p₀ * x / 128 := by
    calc _ ≤ (r : ℝ) ^ 2 * (p₀ * x / 1152 * (7 / (N * r) + 2 * x / r ^ 2)) := by gcongr
      _ = p₀ * x / 1152 * (7 * (r / N) + 2 * x) := by field_simp
      _ ≤ p₀ * x / 1152 * (7 * 1 + 2 * 1) := by gcongr; exact (div_le_one hN0).2 hrN'
      _ = _ := by ring
  have m3 : (r : ℝ) ^ 2 * (-(p₀ / 8) * (x / (2 * r ^ 2))) = -(p₀ * x / 16) := by field_simp; ring
  have m4 : (r : ℝ) ^ 2 * (K * (2 * |τ| ^ 2 + 2 * ‖s‖ ^ 2)) ≤ K * (98 / N) + 8 * K * x ^ 2 := by
    calc _ ≤ (r : ℝ) ^ 2 * (K * (2 * (7 / (N * r)) ^ 2 + 2 * (2 * x / r ^ 2) ^ 2)) := by gcongr
      _ = K * (98 / N ^ 2) + 8 * K * x ^ 2 * (1 / r ^ 2) := by field_simp; ring
      _ ≤ K * (98 / N) + 8 * K * x ^ 2 * 1 := by
          gcongr
          · nlinarith only [hN1]
          · exact (div_le_one (by positivity)).2 (one_le_pow₀ hr1)
      _ = _ := by ring
  have m5 : K * (98 / N) ≤ p₀ * x / 64 := by
    rw [div_le_iff₀ (by positivity)] at hN
    rw [← mul_div_assoc, div_le_iff₀ hN0]; linarith
  have m6 : (0 : ℝ) ≤ r ^ 2 * (p + -(p₀ / 8) * (x / (2 * r ^ 2)) + p₀ * x / 1152 * (|τ| + ‖s‖)
      + K * (2 * |τ| ^ 2 + 2 * ‖s‖ ^ 2)) := by
    apply mul_nonneg (by positivity); linarith
  have hpx : 0 < p₀ * x := by positivity
  have m7 : 8 * K * x ^ 2 ≤ p₀ * x / 64 := by
    calc 8 * K * x ^ 2 = 512 * K * x * x / 64 := by ring
      _ ≤ _ := by gcongr
  have m8 : (r : ℝ) ^ 2 * (p + -(p₀ / 8) * (x / (2 * r ^ 2)) + p₀ * x / 1152 * (|τ| + ‖s‖)
      + K * (2 * |τ| ^ 2 + 2 * ‖s‖ ^ 2)) = r ^ 2 * p + r ^ 2 * (-(p₀ / 8) * (x / (2 * r ^ 2)))
      + r ^ 2 * (p₀ * x / 1152 * (|τ| + ‖s‖)) + r ^ 2 * (K * (2 * |τ| ^ 2 + 2 * ‖s‖ ^ 2)) := by ring
  rw [m8] at m6
  linarith

/-- **The last inequality of (5.3)**: `Re Z ≥ c_V (1 - Re μ)` for `|μ| ≤ 1`, with `c_V` depending only on the bounds.
The paper argues by compactness; this proof is direct, and `c_V` could be made explicit. -/
theorem re_lower {c C A x₀ : ℝ} (hc : 0 < c) (hC : 0 ≤ C) (hA : 0 ≤ A) (hx₀ : 0 < x₀) :
    ∃ cV : ℝ, 0 < cV ∧ ∀ Z, SatFun c C A x₀ Z → ∀ μ : ℂ, ‖μ‖ ≤ 1 → cV * (1 - μ.re) ≤ (Z μ).re := by
  obtain ⟨ρ, K, hρ, hρ1, hK, HE⟩ := SatFun.expand (A := A) (x₀ := x₀) hc hC
  obtain ⟨p₀, hp₀, HI⟩ := SatFun.inner (A := A) (x₀ := x₀) hc hC
  have hK0 : 0 < K := by linarith
  -- `x`
  obtain ⟨x, hx, hx0, hxA, hxρ, hxp⟩ : ∃ x : ℝ, 0 < x ∧ x ≤ x₀ ∧ A * x ≤ 1 / 2 ∧ x ≤ ρ / 4 ∧ 512 * K * x ≤ p₀ := by
    refine ⟨min (min x₀ (1 / (2 * (1 + A)))) (min (ρ / 4) (p₀ / (512 * K))), by positivity,
      (min_le_left _ _).trans (min_le_left _ _), ?_, (min_le_right _ _).trans (min_le_left _ _), ?_⟩
    · calc _ ≤ A * (1 / (2 * (1 + A))) := by gcongr; exact (min_le_left _ _).trans (min_le_right _ _)
        _ ≤ 1 / 2 := by rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]; linarith
    · calc _ ≤ 512 * K * (p₀ / (512 * K)) := by gcongr; exact (min_le_right _ _).trans (min_le_right _ _)
        _ = p₀ := by field_simp
  have hx1 : x ≤ 1 := by linarith
  -- `N`
  obtain ⟨N, hN⟩ := exists_nat_ge (4000 * K / x + 6400 * K / (p₀ * x) + 29 / ρ + 2)
  have b1 : 0 < 4000 * K / x := by positivity
  have b2 : 0 < 6400 * K / (p₀ * x) := by positivity
  have b3 : 0 < 29 / ρ := by positivity
  have hN2 : 2 ≤ N := by exact_mod_cast (by linarith : (2 : ℝ) ≤ N)
  have hN0 : (0 : ℝ) < N := by linarith
  have hNρ : 28 / (N : ℝ) < ρ := by
    rw [div_lt_iff₀ hN0]
    have : 29 / ρ ≤ N := by linarith
    rw [div_le_iff₀ hρ] at this; linarith
  have hNρ' : 9 / (N : ℝ) < ρ := lt_of_le_of_lt (by gcongr; norm_num) hNρ
  -- `v` and `τ'`
  set v := p₀ * ρ / (16 * K * (1 + p₀))
  have hv : 0 < v := by positivity
  have hvK : K * v ≤ p₀ / 16 := by
    have : K * v = p₀ / 16 * (ρ / (1 + p₀)) := by simp only [v]; field_simp
    rw [this]
    exact mul_le_of_le_one_right (by positivity) ((div_le_one (by positivity)).2 (by linarith))
  have hvρ : v < ρ := by
    simp only [v]; rw [div_lt_iff₀ (by positivity)]
    have : 1 + p₀ ≤ 16 * K * (1 + p₀) := le_mul_of_one_le_left (by positivity) (by linarith)
    nlinarith
  have hpx : 0 < p₀ * x := by positivity
  set τ' := min (ρ / 2) (p₀ * x / (2304 * K))
  have hτ' : 0 < τ' := by positivity
  have hτK : K * τ' ≤ p₀ * x / 2304 := by
    calc _ ≤ K * (p₀ * x / (2304 * K)) := by gcongr; exact min_le_right _ _
      _ = _ := by field_simp
  set p₁ := min (p₀ * v / 16) (min (p₀ * x / 128 / N ^ 2) (τ' * (p₀ * x / 2304)))
  have hp₁ : 0 < p₁ := by positivity
  refine ⟨min (p₁ / 2) (x / 160), by positivity, fun Z hZ => ?_⟩
  have hcl : closedBall (0 : ℂ) 1 ⊆ ball 0 (1 + c) := closedBall_subset_ball (by linarith)
  have hcirc0 : ∀ ζ : ℂ, ‖ζ‖ = 1 → 0 ≤ (Z ζ).re := fun ζ hζ => by
    have h1 : ζ ∈ closure (ball (0 : ℂ) 1) := by
      rw [closure_ball _ one_ne_zero]; simp [hζ]
    have h2 : ContinuousOn Z (closure (ball 0 1)) := by
      rw [closure_ball _ one_ne_zero]; exact hZ.diff.continuousOn.mono hcl
    exact le_on_closure (f := fun _ => (0 : ℝ)) (fun w hw => (hZ.pos w hw).le) continuousOn_const
      (continuous_re.comp_continuousOn h2) h1
  -- the circle
  have hcirc : ∀ ζ : ℂ, ‖ζ‖ = 1 → min (p₁ / 2) (x / 160) * (1 - ζ.re) ≤ (Z ζ).re := by
    intro ζ hζ
    have hre := abs_le.1 ((abs_re_le_norm ζ).trans hζ.le)
    obtain ⟨r, η, τ, hr1, hrN, hη, he, hτ⟩ := dirichlet hζ (by omega : 0 < N)
    obtain ⟨D, b, -, -, -, h2, -⟩ := HE Z hZ ζ hζ
    by_cases hr : r = 1
    · subst hr
      obtain ⟨D', b', -, hb', hD', -, h3⟩ := HE Z hZ 1 (by simp)
      have hη1 : η = 1 := by simpa using hη
      have hζ' : ζ = exp (((-τ : ℝ) : ℂ) * I) := by
        rw [hη1] at he
        push_cast
        rw [neg_mul, exp_neg]
        exact eq_inv_of_mul_eq_one_left he.symm
      have h4 := hZ.near_one hx hx0 hxA hx1 hK hb' (fun t ht => by
        have := h3 t ht
        rwa [hD' rfl, hZ.one, one_mul, zero_add, neg_one_mul] at this) hN2 (by linarith) hNρ' (τ := -τ)
        (by rw [abs_neg]; simpa using hτ)
      rw [← hζ'] at h4
      have h5 : ζ.re = Real.cos τ := by rw [hζ', exp_ofReal_mul_I_re, Real.cos_neg]
      have h6 := Real.one_sub_sq_div_two_le_cos (x := τ)
      calc _ ≤ x / 160 * (1 - ζ.re) := by
            gcongr
            · linarith
            · exact min_le_right _ _
        _ ≤ x / 160 * (τ ^ 2 / 2) := by gcongr; rw [h5]; linarith
        _ ≤ _ := by rw [neg_sq] at h4; linarith
    · by_contra hlt
      push Not at hlt
      have hp : (Z ζ).re ≤ p₁ := by
        refine hlt.le.trans ?_
        calc _ ≤ p₁ / 2 * 2 := mul_le_mul (min_le_left _ _) (by linarith) (by linarith) (by positivity)
          _ = _ := by ring
      refine hZ.far hx hx0 hxA hx1 hK hp₀ hxρ hxp ((HI Z hZ).2 ζ hζ) h2 (fun σ => hcirc0 _ (by
        rw [norm_mul, hζ, one_mul, norm_exp_ofReal_mul_I])) (by linarith) hNρ hv (by linarith) hvρ hvK hτ'
        ((min_le_left _ _).trans_lt (by linarith)) hτK (hp.trans (min_le_left _ _)) ?_
        (hp.trans ((min_le_right _ _).trans (min_le_right _ _))) (by omega) hrN hη he hτ
      have := hp.trans ((min_le_right _ _).trans (min_le_left _ _))
      rwa [le_div_iff₀ (by positivity), mul_comm] at this
  -- harmonic comparison
  intro μ hμ
  set a := min (p₁ / 2) (x / 160)
  have hd : Differentiable ℂ fun w : ℂ => (a : ℂ) * (1 - w) := by fun_prop
  have hdc : DiffContOnCl ℂ (fun w => exp (a * (1 - w) - Z w)) (ball 0 1) := by
    refine DifferentiableOn.diffContOnCl ?_
    rw [closure_ball _ one_ne_zero]
    exact (hd.differentiableOn.sub (hZ.diff.mono hcl)).cexp
  have hre : ∀ w : ℂ, ‖exp (a * (1 - w) - Z w)‖ = Real.exp (a * (1 - w.re) - (Z w).re) := fun w => by
    rw [Complex.norm_exp, sub_re, re_ofReal_mul, sub_re, one_re]
  have := Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball hdc (C := 1) (fun w hw => by
    rw [frontier_ball _ one_ne_zero, mem_sphere_zero_iff_norm] at hw
    rw [hre, Real.exp_le_one_iff]; linarith [hcirc w hw]) (z := μ) (by
      rw [closure_ball _ one_ne_zero]; simpa using hμ)
  rw [hre, Real.exp_le_one_iff] at this
  linarith

end MLC.Vertex
