/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Comparison

@[expose] public section

/-! # TwoCoords, Flow

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two
open MLC.Passage

/-! ### The flow in the coordinate `ϖ = exp(-2πix)` -/

/-- The bound on the lift. -/
lemma path_norm {w : ℂ} (h1 : 1 / 12000 ≤ |w.im|) (h2 : ‖w‖ ≤ 4) : ‖I * Complex.log w / (2 * π)‖ ≤ 5 / 2 := by
  have hpi := Real.pi_gt_three
  have hpi2 := Real.pi_lt_d2
  have h3 : 1 / 12000 ≤ ‖w‖ := h1.trans (abs_im_le_norm w)
  have h4 : |Real.log ‖w‖| ≤ 12 := by
    rw [abs_le]
    have he : (12000 : ℝ) ≤ Real.exp 12 := by
      have a1 : (2.7 : ℝ) ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
      have a2 : Real.exp 12 = Real.exp 1 ^ 12 := by rw [← Real.exp_natCast_mul]; norm_num
      rw [a2]; exact le_trans (by norm_num) (pow_le_pow_left₀ (by norm_num) a1 12)
    constructor
    · rw [Real.le_log_iff_exp_le (by linarith), Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by linarith)]
      refine le_trans ?_ he
      rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
    · rw [Real.log_le_iff_le_exp (by linarith)]; linarith
  have h5 : ‖Complex.log w‖ ≤ 12 + π := by
    refine (Complex.norm_le_abs_re_add_abs_im _).trans ?_
    rw [Complex.log_re, Complex.log_im]
    exact add_le_add h4 (Complex.abs_arg_le_pi w)
  have e : ‖(2 * π : ℂ)‖ = 2 * π := by simp [abs_of_pos Real.pi_pos]
  rw [norm_div, norm_mul, norm_I, one_mul, e, div_le_iff₀ (by positivity)]
  linarith

/-- The lift of the segment `ϖ₀ + [0,2]` that passes above 0, and its ends. -/
lemma path_low {x₀ : ℂ} (hx : ‖x₀ - (-1 / 2)‖ < 1 / 200) (him : 1 / 12000 ≤ (exp (-(2 * π * I * x₀))).im)
    (hn : ‖exp (-(2 * π * I * x₀)) + 1‖ ≤ 1 / 1000) :
    ∃ X : ℝ → ℂ, X 0 = x₀ ∧ ‖X 1‖ ≤ 1 / 1000 ∧ (∀ s ∈ Icc (0 : ℝ) 1, ‖X s‖ ≤ 3) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, HasDerivWithinAt X (2 * g 0 (X s)) (Icc 0 1) s := by
  have hpi := Real.pi_gt_three
  have hpi2 := Real.pi_lt_d2
  have hpc : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_pos.ne'
  set ϖ := exp (-(2 * π * I * x₀)) with hϖ
  have him' : ∀ s : ℝ, (ϖ + 2 * s).im = ϖ.im := fun s => by simp
  have hsl : ∀ s : ℝ, ϖ + 2 * s ∈ slitPlane := fun s => Or.inr (by rw [him']; linarith)
  refine ⟨fun s => I * Complex.log (ϖ + 2 * s) / (2 * π), ?_, ?_, fun s hs => ?_, fun s hs => ?_⟩
  · -- the start
    have hre : -1 / 2 - 1 / 200 < x₀.re ∧ x₀.re < -1 / 2 + 1 / 200 := by
      have h1 := (abs_lt.1 ((abs_re_le_norm _).trans_lt hx))
      have e : (x₀ - (-1 / 2)).re = x₀.re + 1 / 2 := by simp; norm_num
      rw [e] at h1; constructor <;> linarith [h1.1, h1.2]
    have him2 : (-(2 * π * I * x₀)).im = -(2 * π * x₀.re) := by simp
    have h3 : (-(2 * π * I * x₀)).im ≤ π := by
      rw [him2]
      by_contra h; push Not at h
      have h4 : ϖ.im = Real.exp (-(2 * π * I * x₀)).re * Real.sin (-(2 * π * x₀.re)) := by
        rw [hϖ, Complex.exp_im, him2]
      have h5 : Real.sin (-(2 * π * x₀.re)) ≤ 0 := by
        rw [← Real.sin_sub_two_pi]
        exact Real.sin_nonpos_of_nonpos_of_neg_pi_le (by nlinarith) (by linarith)
      have := mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos (-(2 * π * I * x₀)).re).le h5
      rw [← h4] at this; linarith
    have h6 : Complex.log ϖ = -(2 * π * I * x₀) := Complex.log_exp (by rw [him2]; nlinarith) h3
    simp only [ofReal_zero, mul_zero, add_zero]
    rw [h6]; field_simp
    linear_combination (-x₀) * I_sq
  · have h1 := Complex.norm_log_one_add_half_le_self (z := ϖ + 1) (by linarith)
    have e : ϖ + 2 * (1 : ℝ) = 1 + (ϖ + 1) := by push_cast; ring
    have e2 : ‖(2 * π : ℂ)‖ = 2 * π := by simp [abs_of_pos Real.pi_pos]
    dsimp only
    rw [e, norm_div, norm_mul, norm_I, one_mul, e2, div_le_iff₀ (by positivity)]
    nlinarith
  · have h1 : ‖ϖ + 2 * s‖ ≤ 4 := by
      have e : ϖ + 2 * s = (ϖ + 1) + ((2 * s - 1 : ℝ) : ℂ) := by push_cast; ring
      rw [e]; refine (norm_add_le _ _).trans ?_
      have : |2 * s - 1| ≤ 1 := abs_le.2 ⟨by linarith [hs.1], by linarith [hs.2]⟩
      rw [Complex.norm_real, Real.norm_eq_abs]; linarith
    exact (path_norm (by rw [him', abs_of_pos (by linarith)]; exact him) h1).trans (by norm_num)
  · have h1 : HasDerivAt (fun s : ℝ => ϖ + 2 * (s : ℂ)) (2 * 1) s :=
      ((Complex.ofRealCLM.hasDerivAt (x := s)).const_mul (2 : ℂ)).const_add ϖ
    have h2 := ((h1.clog_real (hsl s)).const_mul I).div_const (2 * π : ℂ)
    refine (h2.congr_deriv ?_).hasDerivWithinAt
    have hne := slitPlane_ne_zero (hsl s)
    have h3 : exp (2 * π * I * (I * Complex.log (ϖ + 2 * s) / (2 * π))) = (ϖ + 2 * s)⁻¹ := by
      have e : 2 * π * I * (I * Complex.log (ϖ + 2 * s) / (2 * π)) = -Complex.log (ϖ + 2 * s) := by
        field_simp; linear_combination Complex.log (ϖ + 2 * s) * I_sq
      rw [e, Complex.exp_neg, Complex.exp_log hne]
    rw [g_zero, h3]
    have := I_ne_zero
    field_simp
    linear_combination I_sq

/-- The lift of the segment `ϖ₀ + [0,2]` that passes below 0, and its ends. -/
lemma path_up {x₀ : ℂ} (hx : ‖x₀ - (-1 / 2)‖ < 1 / 200) (him : (exp (-(2 * π * I * x₀))).im ≤ -(1 / 12000))
    (hn : ‖exp (-(2 * π * I * x₀)) + 1‖ ≤ 1 / 1000) :
    ∃ X : ℝ → ℂ, X 0 = x₀ ∧ ‖X 1 + 1‖ ≤ 1 / 1000 ∧ (∀ s ∈ Icc (0 : ℝ) 1, ‖X s‖ ≤ 3) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, HasDerivWithinAt X (2 * g 0 (X s)) (Icc 0 1) s := by
  have hpi := Real.pi_gt_three
  have hpi2 := Real.pi_lt_d2
  have hpc : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_pos.ne'
  set ϖ := exp (-(2 * π * I * x₀)) with hϖ
  have him' : ∀ s : ℝ, (-(ϖ + 2 * s)).im = -ϖ.im := fun s => by simp
  have hsl : ∀ s : ℝ, -(ϖ + 2 * s) ∈ slitPlane := fun s => Or.inr (by rw [him']; linarith)
  refine ⟨fun s => I * Complex.log (-(ϖ + 2 * s)) / (2 * π) - 1 / 2, ?_, ?_, fun s hs => ?_, fun s hs => ?_⟩
  · have hre : -1 / 2 - 1 / 200 < x₀.re ∧ x₀.re < -1 / 2 + 1 / 200 := by
      have h1 := (abs_lt.1 ((abs_re_le_norm _).trans_lt hx))
      have e : (x₀ - (-1 / 2)).re = x₀.re + 1 / 2 := by simp; norm_num
      rw [e] at h1; constructor <;> linarith [h1.1, h1.2]
    have him2 : (-(2 * π * I * (x₀ + 1 / 2))).im = -(2 * π * (x₀.re + 1 / 2)) := by simp
    have h5 : -ϖ = exp (-(2 * π * I * (x₀ + 1 / 2))) := by
      have : -(2 * π * I * (x₀ + 1 / 2)) = -(2 * π * I * x₀) - π * I := by ring
      rw [this, Complex.exp_sub, Complex.exp_pi_mul_I, hϖ]; ring
    have h6 : Complex.log (-ϖ) = -(2 * π * I * (x₀ + 1 / 2)) := by
      rw [h5]; exact Complex.log_exp (by rw [him2]; nlinarith) (by rw [him2]; nlinarith)
    simp only [ofReal_zero, mul_zero, add_zero]
    rw [h6]; field_simp
    linear_combination (-(2 * x₀ + 1)) * I_sq
  · have h1 := Complex.norm_log_one_add_half_le_self (z := ϖ + 1) (by linarith)
    have e : -(ϖ + 2 * (1 : ℝ)) = -(1 + (ϖ + 1)) := by push_cast; ring
    have e2 : ‖(2 * π : ℂ)‖ = 2 * π := by simp [abs_of_pos Real.pi_pos]
    set w := 1 + (ϖ + 1) with hw
    have hwim : w.im < 0 := by simp [hw]; linarith
    have hw0 : w ≠ 0 := fun h => by rw [h] at hwim; simp at hwim
    have h7 : Complex.log (-w) = Complex.log w + π * I := by
      have h8 : -w = exp (Complex.log w + π * I) := by
        rw [Complex.exp_add, Complex.exp_log hw0, Complex.exp_pi_mul_I]; ring
      have h9 : (Complex.log w + π * I).im = arg w + π := by simp [Complex.log_im]
      have h10 := Complex.arg_neg_iff.2 hwim
      have h11 := Complex.neg_pi_lt_arg w
      conv_lhs => rw [h8]
      exact Complex.log_exp (by rw [h9]; linarith) (by rw [h9]; linarith)
    have e3 : I * Complex.log (-w) / (2 * π) - 1 / 2 + 1 = I * Complex.log w / (2 * π) := by
      rw [h7]; field_simp; linear_combination π * I_sq
    dsimp only
    rw [e, e3, norm_div, norm_mul, norm_I, one_mul, e2, div_le_iff₀ (by positivity)]
    nlinarith
  · have h1 : ‖-(ϖ + 2 * s)‖ ≤ 4 := by
      have e : ϖ + 2 * s = (ϖ + 1) + ((2 * s - 1 : ℝ) : ℂ) := by push_cast; ring
      rw [norm_neg, e]; refine (norm_add_le _ _).trans ?_
      have : |2 * s - 1| ≤ 1 := abs_le.2 ⟨by linarith [hs.1], by linarith [hs.2]⟩
      rw [Complex.norm_real, Real.norm_eq_abs]; linarith
    refine (norm_sub_le _ _).trans ?_
    have := path_norm (by rw [him', abs_of_pos (by linarith)]; linarith) h1
    have e : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
    rw [e]; linarith
  · have h1 : HasDerivAt (fun s : ℝ => -(ϖ + 2 * (s : ℂ))) (-(2 * 1)) s :=
      (((Complex.ofRealCLM.hasDerivAt (x := s)).const_mul (2 : ℂ)).const_add ϖ).fun_neg
    have h2 := (((h1.clog_real (hsl s)).const_mul I).div_const (2 * π : ℂ)).sub_const (1 / 2)
    refine (h2.congr_deriv ?_).hasDerivWithinAt
    have hne := slitPlane_ne_zero (hsl s)
    have h3 : exp (2 * π * I * (I * Complex.log (-(ϖ + 2 * s)) / (2 * π) - 1 / 2)) = -(-(ϖ + 2 * s))⁻¹ := by
      have e : 2 * π * I * (I * Complex.log (-(ϖ + 2 * s)) / (2 * π) - 1 / 2)
          = -Complex.log (-(ϖ + 2 * s)) - π * I := by
        field_simp; linear_combination Complex.log (-(ϖ + 2 * s)) * I_sq
      rw [e, Complex.exp_sub, Complex.exp_neg, Complex.exp_log hne, Complex.exp_pi_mul_I]; ring
    rw [g_zero, h3]
    have := I_ne_zero
    generalize -(ϖ + 2 * (s : ℂ)) = q at hne ⊢
    field_simp
    linear_combination (-1 : ℂ) * I_sq

/-- The error in the estimates of Section 16 that the proof of Proposition 18.7 needs; it is absolute. -/
noncomputable def δ7 : ℝ := min (1 / 100000) (min (Real.exp (-(8 * π)) / (4 * π)) (Real.exp (-Cg7) / 4000))

lemma δ7_pos : 0 < δ7 := by unfold δ7; have := Real.pi_pos; positivity

/-- **Proposition 18.7**, with `E` and `G` written out: `y ∈ E` if `F_*^j(Ψ(y)) ∈ D₀` for some `j`, and
`G(y) = y + ϕ(F_*^j(Ψ(y))) - j`. The constants `Y` and `C₇` do not depend on the component. -/
theorem prop_18_7 (C : ℝ) (j₀ J : ℕ) : ∃ Y C₇ : ℝ, 1 ≤ Y ∧ 0 < C₇ ∧ C₇ ≤ Y ∧ ∀ (R : Root) (c : Comp), Loc R c C j₀ →
    Fine c δ7 J →
    (∀ y : ℂ, Y < y.im → ∀ j : ℕ, R.F^[j] (c.psi y) ∉ R.D 0) ∧
    ∀ y : ℂ, y.im < -Y → (∃ j : ℕ, R.F^[j] (c.psi y) ∈ R.D 0) ∧
      ∀ j : ℕ, R.F^[j] (c.psi y) ∈ R.D 0 → ‖y + c.phi (R.F^[j] (c.psi y)) - j‖ ≤ C₇ / |y.im| ∧
        ‖y + c.phi (R.F^[j] (c.psi y)) - j‖ ≤ 1 := by
  obtain ⟨K, hK, hsum⟩ := sum_steps
  have hCg := Cg7_ge
  set l₁ : ℝ := 1000 * Real.exp Cg7 * Cg7 ^ 2 with hl₁
  obtain ⟨N, hN⟩ := exists_nat_gt (max l₁ K)
  obtain ⟨L₀, hL₀⟩ : ∃ L₀ : ℕ, (max N J) ≤ L₀ ∧ Big C j₀ L₀ := exists_big C j₀ _
  have hδ1 : δ7 ≤ 1 / 100000 := min_le_left _ _
  have hδ2 : δ7 ≤ Real.exp (-(8 * π)) / (4 * π) := (min_le_right _ _).trans (min_le_left _ _)
  have hδ3 : δ7 ≤ Real.exp (-Cg7) / 4000 := (min_le_right _ _).trans (min_le_right _ _)
  have hδ0 := δ7_pos
  set C₇ := K + 6 * |C| with hC₇
  have hC₇0 : 0 < C₇ := by positivity
  refine ⟨max (max 1 L₀) C₇, C₇, (le_max_left _ _).trans (le_max_left _ _), hC₇0, le_max_right _ _, fun R c L hf => ?_⟩
  have hC := L.base.C_pos
  -- the main estimate at the turn `l`
  have main : ∀ y : ℂ, max (max 1 (L₀ : ℝ)) C₇ < |y.im| → 0 ≤ y.re → y.re < 1 → ∃ l : ℕ, |y.im| ≤ l ∧
      (0 < y.im → ∃ x, c.psi (y - l) = c.ch l 0 x ∧ ‖x + 1‖ < 1 / 200 ∧ j₀ ≤ l) ∧
      (y.im < 0 → c.psi (y - l) ∈ R.D 0 ∧ ‖(y - l) + c.phi (c.psi (y - l))‖ ≤ C₇ / l) := by
    intro y hy hre hre1
    set h := |y.im| with hh
    have hh1 : 1 < h := (le_max_left _ _).trans_lt ((le_max_left _ _).trans_lt hy)
    have hhL : (L₀ : ℝ) < h := (le_max_right _ _).trans_lt ((le_max_left _ _).trans_lt hy)
    set l := ⌈4000 * h⌉₊ with hl
    have l1 : 4000 * h ≤ l := Nat.le_ceil _
    have l2 : (l : ℝ) ≤ 8000 * h := by have := Nat.ceil_lt_add_one (a := 4000 * h) (by linarith); linarith
    have hL₀l : L₀ ≤ l := by exact_mod_cast (by linarith : (L₀ : ℝ) ≤ l)
    have hbig := hL₀.2.mono hL₀l
    obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num hbig
    have hl0 : (0 : ℝ) < l := by linarith
    have hlc : (l : ℂ) ≠ 0 := by exact_mod_cast hl0.ne'
    have hNl : (N : ℝ) ≤ l := by exact_mod_cast ((le_max_left N J).trans hL₀.1).trans hL₀l
    have hJl : J ≤ l := ((le_max_right N J).trans hL₀.1).trans hL₀l
    have hKl : K ≤ l := ((le_max_right l₁ K).trans hN.le).trans hNl
    have hl1l : l₁ ≤ l := ((le_max_left l₁ K).trans hN.le).trans hNl
    obtain ⟨hE, hD⟩ := hf l hJl
    have hyn : ‖y‖ ≤ l / 2000 := by
      have h1 := Complex.norm_le_abs_re_add_abs_im y
      rw [abs_of_nonneg hre] at h1; linarith
    obtain ⟨-, ⟨x₀, p1, p2, p3⟩, p4, -⟩ := L.prop_18_4a hbig (y := y) (by linarith)
    set β := c.Bi l y with hβ
    have hx0N : x₀ ∈ Nn := mem_half (by linarith)
    set ϖ := exp (-(2 * π * I * x₀)) with hϖ
    have q1 : ‖1 + β / l + ϖ‖ ≤ δ7 := by
      have h1 := hE.Ax_est hx0N
      rw [mul_zero, norm_zero, mul_zero, zero_add] at h1
      have h2 : c.Ax l 0 x₀ = -β - 2 * l := by rw [← p3, Comp.bx, Comp.b, Comp.Ax]; ring
      have e : -c.Ax l 0 x₀ / l - E x₀ = 1 + β / l + ϖ := by rw [h2, E, hϖ]; field_simp; ring
      rwa [e] at h1
    have hCl : 4 * C / l = 4 * (C / l) := by ring
    have q2 : ‖β / l‖ ≤ 1 / 2000 + 1 / 100000 := by
      rw [norm_div, Complex.norm_natCast, div_le_iff₀ hl0]
      have := norm_le_norm_add_norm_sub' β y
      linarith
    have q3 : ‖ϖ + 1‖ ≤ 1 / 1000 := by
      have e : ϖ + 1 = (1 + β / l + ϖ) - β / l := by ring
      rw [e]; refine (norm_sub_le _ _).trans ?_; linarith
    have q4 : |ϖ.im + y.im / l| ≤ 1 / 50000 := by
      have e : ϖ.im + y.im / l = (1 + β / l + ϖ).im - ((β - y) / l).im := by
        rw [Complex.div_natCast_im]; simp only [add_im, one_im, Complex.div_natCast_im, sub_im]; ring
      rw [e]
      have a1 := (abs_im_le_norm (1 + β / l + ϖ)).trans q1
      have a2 := abs_im_le_norm ((β - y) / l)
      have a3 : ‖(β - y) / l‖ ≤ 1 / 200000 := by
        rw [norm_div, Complex.norm_natCast, div_le_iff₀ hl0]; linarith
      have := abs_sub (1 + β / l + ϖ).im ((β - y) / l).im
      linarith
    have q5 : 1 / 8000 ≤ h / l := by rw [div_le_div_iff₀ (by norm_num) hl0]; linarith
    have hsm : Real.exp Cg7 * (2 * δ7 + Cg7 ^ 2 / (2 * l)) ≤ 1 / 1000 := by
      have a0 := Real.exp_pos Cg7
      have a1 : Real.exp Cg7 * δ7 ≤ 1 / 4000 := by
        calc _ ≤ Real.exp Cg7 * (Real.exp (-Cg7) / 4000) := mul_le_mul_of_nonneg_left hδ3 a0.le
          _ = _ := by rw [Real.exp_neg]; field_simp
      have a2 : Real.exp Cg7 * (Cg7 ^ 2 / (2 * l)) ≤ 1 / 2000 := by
        rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
        rw [hl₁] at hl1l; linarith
      rw [mul_add]; linarith
    have hl1n : 1 ≤ l := by exact_mod_cast (by linarith : (1 : ℝ) ≤ l)
    -- the end of the `2l` steps
    have cF : ∀ m : ℕ, ∀ x, R.F^[m] (c.ch l 0 x) = c.ch l 0 ((fun x => x + c.D l 0 x)^[m] x) := by
      intro m
      induction m with
      | zero => intro x; rfl
      | succ m ih => intro x; rw [Function.iterate_succ_apply, Function.iterate_succ_apply, ← ih, ← L.F_eq, hE.F_ch]
    have hend : c.psi (y - l) = c.ch l 0 ((fun x => x + c.D l 0 x)^[2 * l] x₀) := by
      rw [← cF, ← p1, ← L.psi_iter (2 * l) (y - l)]
      congr 2; push_cast; ring
    refine ⟨l, by linarith, fun hpos => ?_, fun hneg => ?_⟩
    · have him : ϖ.im ≤ -(1 / 12000) := by
        have e : h = y.im := abs_of_pos hpos
        rw [e] at q5; have := (abs_le.1 q4).2; linarith
      obtain ⟨X, X1, X2, X3, X4⟩ := path_up p2 him q3
      have h1 := follow hl1n hδ0.le hD hsm X4 X3 (2 * l) le_rfl
      have e : ((2 * l : ℕ) : ℝ) / (2 * l) = 1 := by push_cast; field_simp
      rw [e, X1] at h1
      refine ⟨_, hend, ?_, n1⟩
      set x₁ := (fun x => x + c.D l 0 x)^[2 * l] x₀
      have e2 : x₁ + 1 = (x₁ - X 1) + (X 1 + 1) := by ring
      rw [e2]; refine (norm_add_le _ _).trans_lt ?_; linarith
    · have him : 1 / 12000 ≤ ϖ.im := by
        have e : h = -y.im := abs_of_neg hneg
        rw [e] at q5; have := (abs_le.1 q4).1
        have e2 : -y.im / l = -(y.im / l) := by ring
        rw [e2] at q5; linarith
      obtain ⟨X, X1, X2, X3, X4⟩ := path_low p2 him q3
      have h1 := follow hl1n hδ0.le hD hsm X4 X3
      have h2 := hsum c l δ7 hE.diff hE.he hKl hδ2 hD x₀ (2 * l) le_rfl (fun m hm => by
        have a1 := h1 m hm
        rw [X1] at a1
        have a2 := X3 (m / (2 * l)) ⟨by positivity, by
          rw [div_le_one (by positivity)]; exact_mod_cast hm⟩
        have a3 := norm_le_norm_add_norm_sub' ((fun x => x + c.D l 0 x)^[m] x₀) (X (m / (2 * l)))
        linarith)
      have h1 := h1 (2 * l) le_rfl
      have e : ((2 * l : ℕ) : ℝ) / (2 * l) = 1 := by push_cast; field_simp
      rw [e, X1] at h1
      rw [hend]
      set x₁ := (fun x => x + c.D l 0 x)^[2 * l] x₀
      have hx1 : ‖x₁‖ < 1 / 200 := by
        have := norm_le_norm_add_norm_sub' x₁ (X 1); linarith
      refine ⟨L.disk l n1 x₁ (by linarith), ?_⟩
      have h3 := L.prop_18_2b n1 hx1
      have h4 : c.A l 0 (c.ch l 0 x₀) = -β - 2 * l := by rw [← p3, Comp.bx, Comp.b]; ring
      have e3 : (y - l) + c.phi (c.ch l 0 x₁) = (c.phi (c.ch l 0 x₁) - l - c.A l 0 (c.ch l 0 x₁))
          + (c.A l 0 (c.ch l 0 x₁) - c.A l 0 (c.ch l 0 x₀) - ((2 * l : ℕ) : ℂ)) - (β - y) := by
        rw [h4]; push_cast; ring
      rw [e3]
      refine (norm_sub_le _ _).trans ?_
      have h5 := norm_add_le (c.phi (c.ch l 0 x₁) - l - c.A l 0 (c.ch l 0 x₁))
        (c.A l 0 (c.ch l 0 x₁) - c.A l 0 (c.ch l 0 x₀) - ((2 * l : ℕ) : ℂ))
      have e4 : C₇ / l = 2 * C / l + K / l + 4 * C / l := by rw [hC₇, abs_of_pos hC]; ring
      rw [e4]; linarith
  -- `F^j(Ψ(y)) = Ψ(y - j)`
  have back : ∀ (y : ℂ) (j : ℕ), R.F^[j] (c.psi y) = c.psi (y - j) := fun y j => by
    rw [← L.psi_iter j (y - j), sub_add_cancel]
  -- the reduced point
  have red : ∀ y : ℂ, 0 ≤ (y - (⌊y.re⌋ : ℂ)).re ∧ (y - (⌊y.re⌋ : ℂ)).re < 1 ∧ (y - (⌊y.re⌋ : ℂ)).im = y.im := fun y => by
    have e : (y - (⌊y.re⌋ : ℂ)).re = y.re - (⌊y.re⌋ : ℝ) := by rw [sub_re, Complex.intCast_re]
    refine ⟨?_, ?_, by simp⟩
    · rw [e]; linarith [Int.floor_le y.re]
    · rw [e]; linarith [Int.lt_floor_add_one y.re]
  constructor
  · intro y hy j hj
    have hy0 : 0 < y.im := lt_of_le_of_lt (by positivity) hy
    obtain ⟨r1, r2, r3⟩ := red y
    set y' := y - (⌊y.re⌋ : ℂ) with hy'
    obtain ⟨l, -, h1, -⟩ := main y' (by rw [r3, abs_of_pos hy0]; exact hy) r1 r2
    obtain ⟨x, h2, h3, h4⟩ := h1 (by rw [r3]; exact hy0)
    obtain ⟨D', hD', hD1, hD2⟩ := L.other
    have h5 : c.psi (y' - l) ∈ D' := by rw [h2]; exact hD2 l h4 x h3
    rw [back] at hj
    -- a common image
    obtain ⟨a, b, hab⟩ : ∃ a b : ℕ, (y - j) - a = (y' - l) - b := by
      set d : ℤ := (l : ℤ) + ⌊y.re⌋ - j with hd
      refine ⟨d.toNat, (-d).toNat, ?_⟩
      have h6 : ((d.toNat : ℤ) : ℂ) - (((-d).toNat : ℤ) : ℂ) = (d : ℂ) := by
        rw [← Int.cast_sub]; congr 1; omega
      push_cast at h6
      rw [hd] at h6 ⊢
      push_cast at h6
      rw [hy']; linear_combination -h6
    have h7 := L.mapsD.iterate a hj
    have h8 := hD1.iterate b h5
    rw [back] at h7 h8
    rw [hab] at h7
    exact disjoint_left.1 hD' h7 h8
  · intro y hy
    have hy0 : y.im < 0 := hy.trans (by
      have : (0 : ℝ) < max (max 1 (L₀ : ℝ)) C₇ := lt_of_lt_of_le hC₇0 (le_max_right _ _)
      linarith)
    obtain ⟨r1, r2, r3⟩ := red y
    set y' := y - (⌊y.re⌋ : ℂ) with hy'
    have habs : max (max 1 (L₀ : ℝ)) C₇ < |y.im| := by rw [abs_of_neg hy0]; linarith
    obtain ⟨l, h0, -, h1⟩ := main y' (by rw [r3]; exact habs) r1 r2
    obtain ⟨h2, h3⟩ := h1 (by rw [r3]; exact hy0)
    rw [r3] at h0
    have hyp : 0 < |y.im| := abs_pos.2 hy0.ne
    -- the function `w + ϕ(Ψ(w))` is invariant
    have inv : ∀ (w : ℂ) (a : ℕ), c.psi w ∈ R.D 0 → c.psi (w - a) ∈ R.D 0 ∧ (w - a) + c.phi (c.psi (w - a))
        = w + c.phi (c.psi w) := fun w a hw => by
      have := L.mapsD.iterate a hw
      rw [back] at this
      refine ⟨this, ?_⟩
      rw [← back, L.phi_iter hw]; ring
    set d : ℤ := (l : ℤ) + ⌊y.re⌋ with hd
    constructor
    · refine ⟨d.toNat, ?_⟩
      rw [back]
      have h9 := (inv (y' - l) ((d.toNat : ℤ) - d).toNat h2).1
      have e : y' - l - (((d.toNat : ℤ) - d).toNat : ℂ) = y - (d.toNat : ℂ) := by
        have h6 : (((((d.toNat : ℤ) - d).toNat : ℤ)) : ℂ) = ((d.toNat : ℤ) : ℂ) - (d : ℂ) := by
          rw [← Int.cast_sub]; congr 1; omega
        push_cast at h6
        rw [h6, hd, hy']; push_cast; ring
      rwa [e] at h9
    · intro j hj
      rw [back] at hj ⊢
      obtain ⟨a, b, hab⟩ : ∃ a b : ℕ, (y - j) - a = (y' - l) - b := by
        refine ⟨(d - j).toNat, (-(d - j)).toNat, ?_⟩
        have h6 : (((d - j).toNat : ℤ) : ℂ) - (((-(d - j)).toNat : ℤ) : ℂ) = ((d - j : ℤ) : ℂ) := by
          rw [← Int.cast_sub]; congr 1; omega
        push_cast at h6
        rw [hd] at h6 ⊢
        push_cast at h6
        rw [hy']; linear_combination -h6
      have h4 := (inv _ a hj).2
      have h5 := (inv _ b h2).2
      rw [hab, h5] at h4
      have e : y + c.phi (c.psi (y - j)) - j = (y - j) + c.phi (c.psi (y - j)) := by ring
      rw [e, ← h4]
      have h6 : C₇ / l ≤ C₇ / |y.im| := by gcongr
      refine ⟨h3.trans h6, (h3.trans h6).trans ?_⟩
      rw [div_le_one hyp]; exact ((le_max_right _ _).trans_lt habs).le

/-- Lemma 2.4 as it is used in Lemma 18.5 (NEW): for `N ≥ N₀` the component attached to the component `i` at the
internal angle `1/N` has a center `c_N = ψ(e^v)`, with the coordinate `T = 2πi/v = N + τ` and `|τ| ≤ C₂₄`. At the
center the critical point has the period `N n`, so `u_N = F^N(0) = 0`. The constant `C₂₄` is absolute. -/
def Centers {ι : Type*} (S : ι → ℕ → Comp) (C₂₄ : ℝ) (N₀ : ℕ) : Prop :=
  ∀ i, ∀ N : ℕ, N₀ ≤ N → ∃ v τ : ℂ, 2 * π * I / v = N + τ ∧ ‖τ‖ ≤ C₂₄ ∧ (S i 0).u N v = 0

lemma iter_tendsto {G : ℂ → ℂ → ℂ} {l : Filter ℕ} {v p : ℕ → ℂ}
    (hG : ∀ z, ContinuousAt (fun q : ℂ × ℂ => G q.1 q.2) (0, z)) (hv : Tendsto v l (𝓝 0)) (m : ℕ) :
    ∀ {z : ℂ}, Tendsto p l (𝓝 z) → Tendsto (fun N => (G (v N))^[m] (p N)) l (𝓝 ((G 0)^[m] z)) := by
  induction m with
  | zero => intro z hp; exact hp
  | succ m ih =>
    intro z hp
    simp only [Function.iterate_succ_apply']
    exact (hG _).tendsto.comp (hv.prodMk_nhds (ih hp))

/-- **Lemma 18.5**: for large `k` there is `τ_*` with `Ψ(τ_*) = 0` and `|τ_*| ≤ C₂₄`, the constant of Lemma 2.4. -/
theorem lemma_18_5 {ι : Type*} {R : ι → Root} {S : ι → ℕ → Comp} {r : ℝ} (H : RootHyp R S r) {C₂₄ : ℝ} {N₀ : ℕ}
    (hN : Centers S C₂₄ N₀) : ∃ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k → ∃ τ : ℂ, ‖τ‖ ≤ C₂₄ ∧ (S i 0).psi τ = 0 := by
  obtain ⟨C, j₀, k₁, h1⟩ := H.loc
  obtain ⟨c₂, C', l₀, k₂, hc0, hc1, hC', h2⟩ := prop_16_9 H.passage
  obtain ⟨k₃, j₃, hj₃, h3⟩ := exists_est H.passage (δ := 1 / 400) (by norm_num)
  refine ⟨max k₁ (max k₂ k₃), fun i hi => ?_⟩
  simp only [max_le_iff] at hi
  have L := h1 i hi.1
  set p : {p : ι × ℕ // p.2 < (R p.1).n} := ⟨(i, 0), H.n_pos i⟩
  have h2 := h2 p (by rw [H.k_eq]; exact hi.2.1)
  have h3 := h3 p (by rw [H.k_eq]; exact hi.2.2)
  set c := S i 0 with hc
  change ∀ q j l : ℕ, _ at h2
  have hN := hN i
  choose! v τ a1 a2 a3 using hN
  have hC0 : 0 ≤ C₂₄ := (norm_nonneg _).trans (a2 N₀ le_rfl)
  have hr := H.passage.r_pos
  have hcw := cw_pos
  -- `v_N → 0`
  have hvn : ∀ N : ℕ, N₀ ≤ N → C₂₄ < N → ‖v N‖ ≤ 2 * π / (N - C₂₄) := by
    intro N hN hN2
    have e1 : (N : ℝ) - C₂₄ ≤ ‖(N : ℂ) + τ N‖ := by
      have := norm_sub_le ((N : ℂ) + τ N) (τ N)
      rw [add_sub_cancel_right, Complex.norm_natCast] at this
      linarith [a2 N hN]
    have e2 : v N ≠ 0 := by
      intro h0
      have := a1 N hN
      rw [h0, div_zero] at this
      rw [← this, norm_zero] at e1; linarith
    have e3 : ‖(N : ℂ) + τ N‖ * ‖v N‖ = 2 * π := by
      rw [← norm_mul, ← a1 N hN, div_mul_cancel₀ _ e2, norm_tpi]
    rw [le_div_iff₀ (by linarith)]
    have := mul_le_mul_of_nonneg_right e1 (norm_nonneg (v N))
    linarith
  have hv0 : Tendsto v atTop (𝓝 0) := by
    refine squeeze_zero_norm' (a := fun N : ℕ => 2 * π / ((N : ℝ) - C₂₄)) ?_ ?_
    · obtain ⟨M, hM⟩ := exists_nat_gt C₂₄
      filter_upwards [eventually_ge_atTop (max N₀ M)] with N hN
      simp only [max_le_iff] at hN
      exact hvn N hN.1 (hM.trans_le (by exact_mod_cast hN.2))
    · exact tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop)
  -- the turns
  obtain ⟨M₁, hM₁⟩ := exists_nat_gt (max (C₂₄ / c₂) (max (2000 * C₂₄) (2000 * C')))
  obtain ⟨lt, hlt, hbig⟩ := exists_big C j₀ (max (max l₀ j₃) M₁)
  have hlts : ∀ l, lt ≤ l → l₀ ≤ l ∧ j₃ ≤ l ∧ C₂₄ ≤ c₂ * l ∧ 2000 * C₂₄ < l ∧ 2000 * C' < l := by
    intro l hl
    have b0 := hlt.trans hl
    simp only [max_le_iff] at b0
    have b1 : (M₁ : ℝ) ≤ l := by exact_mod_cast b0.2
    have b2 := hM₁.trans_le b1
    simp only [max_lt_iff] at b2
    refine ⟨b0.1.1, b0.1.2, ?_, b2.2.1, b2.2.2⟩
    have := b2.1; rw [div_lt_iff₀ hc0] at this; linarith
  -- the passages
  have pass : ∀ l, lt ≤ l → ∀ᶠ N in atTop, ∃ y : ℂ, y ∈ closedBall (-1 / 2 : ℂ) (1 / 200) ∧
      c.u (N - l) (v N) = c.ch l (v N) y ∧ ‖c.bx l (v N) y - τ N‖ ≤ C' / l := by
    intro l hl
    obtain ⟨b1, b2, b3, b4, b5⟩ := hlts l hl
    have hl0 : (0 : ℝ) < l := by linarith
    have e1 : ∀ᶠ N in atTop, ‖(l : ℂ) * v N‖ ≤ 2 * cw := by
      have : Tendsto (fun N => ‖(l : ℂ) * v N‖) atTop (𝓝 0) := by
        have := (hv0.const_mul (l : ℂ)).norm; simpa using this
      exact (this.eventually (gt_mem_nhds (by positivity : 0 < 2 * cw))).mono fun _ h => h.le
    obtain ⟨M, hM⟩ := exists_nat_gt ((l : ℝ) / c₂)
    filter_upwards [e1, eventually_ge_atTop (max N₀ (max M (2 * l)))] with N e2 e3
    simp only [max_le_iff] at e3
    have e4 : (l : ℝ) ≤ c₂ * N := by
      have : (l : ℝ) / c₂ < N := hM.trans_le (by exact_mod_cast e3.2.1)
      rw [div_lt_iff₀ hc0] at this; linarith
    obtain ⟨x, ⟨⟨x1, x2⟩, ⟨y, y1, y2⟩, y3⟩, -⟩ := (h2 N l l b1 le_rfl e4 (v N) (τ N) (a1 N e3.1)
      ((a2 N e3.1).trans b3)).1 0 (by simp; positivity) (by rw [sub_zero]; exact (a2 N e3.1).trans b3)
    have hE := (h3 l b2 (v N) e2).2
    have x3 : x = 0 := hE.Ax_inj hl0 e2 (ball_subset_ball (by norm_num) x1) (mem_ball_self (by norm_num))
      (by rw [Est.Ax_zero]; exact x2)
    rw [x3, Est.ch_zero] at y2 y3
    have e5 : (c.F (v N))^[N - l - l] (c.u l (v N)) = c.u (N - l) (v N) := by
      rw [Comp.u, Comp.u, ← Function.iterate_add_apply, Nat.sub_add_cancel (by omega)]
    refine ⟨y, ball_subset_closedBall y1, by rw [← e5]; exact y2, ?_⟩
    rw [sub_zero] at y3
    have e6 : c.bx l (v N) y = c.b l (v N) ((c.F (v N))^[N - l - l] (c.u l (v N))) := by
      rw [Comp.bx]; exact congrArg _ y2.symm
    rw [e6]; exact y3
  have pick : ∀ l N : ℕ, ∃ y : ℂ, (∃ y : ℂ, y ∈ closedBall (-1 / 2 : ℂ) (1 / 200) ∧
      c.u (N - l) (v N) = c.ch l (v N) y ∧ ‖c.bx l (v N) y - τ N‖ ≤ C' / l) →
      y ∈ closedBall (-1 / 2 : ℂ) (1 / 200) ∧ c.u (N - l) (v N) = c.ch l (v N) y ∧ ‖c.bx l (v N) y - τ N‖ ≤ C' / l := by
    intro l N
    by_cases h : ∃ y : ℂ, y ∈ closedBall (-1 / 2 : ℂ) (1 / 200) ∧
      c.u (N - l) (v N) = c.ch l (v N) y ∧ ‖c.bx l (v N) y - τ N‖ ≤ C' / l
    · obtain ⟨y, hy⟩ := h; exact ⟨y, fun _ => hy⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose Y hY using pick
  -- all limits at once, along an ultrafilter
  set 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (𝒰 : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hvU : Tendsto v 𝒰 (𝓝 0) := hv0.mono_left hU
  have cpt : ∀ (K : Set ℂ) (q : ℕ → ℂ), IsCompact K → (∀ᶠ N in (𝒰 : Filter ℕ), q N ∈ K) → ∃ x ∈ K, Tendsto q 𝒰 (𝓝 x) := by
    intro K q hK hq
    exact hK.ultrafilter_le_nhds' (𝒰.map q) hq
  obtain ⟨τs, hτs, hτlim⟩ := cpt (closedBall 0 C₂₄) τ (isCompact_closedBall _ _)
    (hU (by filter_upwards [eventually_ge_atTop N₀] with N hN; simpa using a2 N hN))
  have hevY : ∀ l, lt ≤ l → ∀ᶠ N in (𝒰 : Filter ℕ), Y l N ∈ closedBall (-1 / 2 : ℂ) (1 / 200) ∧
      c.u (N - l) (v N) = c.ch l (v N) (Y l N) ∧ ‖c.bx l (v N) (Y l N) - τ N‖ ≤ C' / l := fun l hl =>
    hU ((pass l hl).mono fun N hN => hY l N hN)
  have limY : ∀ l, ∃ y : ℂ, lt ≤ l → y ∈ closedBall (-1 / 2 : ℂ) (1 / 200) ∧ Tendsto (Y l) 𝒰 (𝓝 y) := fun l => by
    by_cases hl : lt ≤ l
    · obtain ⟨y, h1, h2⟩ := cpt _ (Y l) (isCompact_closedBall _ _) ((hevY l hl).mono fun _ h => h.1)
      exact ⟨y, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨0, fun h => absurd h hl⟩
  choose y hy using limY
  have h0r : ‖(0 : ℂ)‖ < r := by simpa using hr
  -- the limit points
  have limu : ∀ l, lt ≤ l → Tendsto (fun N => c.u (N - l) (v N)) 𝒰 (𝓝 (c.ch l 0 (y l))) := fun l hl => by
    have h4 : ContinuousAt (fun q : ℂ × ℂ => c.ch l q.1 q.2) (0, y l) := (ch_joint H.passage p l h0r).continuousAt
    refine (h4.tendsto.comp (hvU.prodMk_nhds (hy l hl).2)).congr' ?_
    filter_upwards [hevY l hl] with N hN using hN.2.1.symm
  have hFc : ∀ z, ContinuousAt (fun q : ℂ × ℂ => c.F q.1 q.2) (0, z) := fun z =>
    (H.passage.analytic p (0, z) ⟨by simpa using hr, mem_univ _⟩).continuousAt
  have chain : ∀ l i, lt ≤ l → (c.F 0)^[i] (c.ch (l + i) 0 (y (l + i))) = c.ch l 0 (y l) := by
    intro l i hl
    have h4 := iter_tendsto hFc hvU i (limu (l + i) (by omega))
    refine tendsto_nhds_unique h4 ((limu l hl).congr' ?_)
    refine hU ?_
    filter_upwards [eventually_ge_atTop (l + i)] with N hN
    rw [Comp.u, Comp.u, ← Function.iterate_add_apply]; congr 2; omega
  have zero : ∀ l, lt ≤ l → (c.F 0)^[l] (c.ch l 0 (y l)) = 0 := by
    intro l hl
    have h4 := iter_tendsto hFc hvU l (limu l hl)
    refine tendsto_nhds_unique h4 (tendsto_const_nhds.congr' ?_)
    refine hU ?_
    filter_upwards [eventually_ge_atTop (max N₀ l)] with N hN
    simp only [max_le_iff] at hN
    rw [← a3 N hN.1, Comp.u, Comp.u, ← Function.iterate_add_apply]; congr 2; omega
  have coord : ∀ l, lt ≤ l → ‖c.bx l 0 (y l) - τs‖ ≤ C' / l := by
    intro l hl
    obtain ⟨n1, -⟩ := L.big_num (hbig.mono hl)
    have h5 : y l ∈ Nn := mem_half (by
      have := (hy l hl).1; rw [mem_closedBall, dist_eq_norm] at this; linarith)
    have h4 : ContinuousAt (fun q : ℂ × ℂ => c.bx l q.1 q.2) (0, y l) :=
      ((Ax_joint H.passage p h0r (L.est n1) h5).continuousAt.neg).sub continuousAt_const
    have h6 := ((h4.tendsto.comp (hvU.prodMk_nhds (hy l hl).2)).sub hτlim).norm
    exact le_of_tendsto h6 ((hevY l hl).mono fun N hN => hN.2.2)
  have hτn : ‖τs‖ ≤ C₂₄ := by simpa using hτs
  refine ⟨τs, hτn, ?_⟩
  -- the limit points are `P_l(t_l)`
  set t : ℕ → ℂ := fun l => c.bx l 0 (y l) with ht
  have hsm : ∀ l, lt ≤ l → C' / l ≤ 1 / 2000 := fun l hl => by
    obtain ⟨b1, b2, b3, b4, b5⟩ := hlts l hl
    rw [div_le_iff₀ (by linarith)]; linarith
  have tn : ∀ l, lt ≤ l → ‖t l‖ < l / 1000 := fun l hl => by
    obtain ⟨b1, b2, b3, b4, b5⟩ := hlts l hl
    obtain ⟨-, n2, -⟩ := L.big_num (hbig.mono hl)
    have h5 := norm_le_norm_add_norm_sub' (t l) τs
    have h6 := coord l hl
    have h7 := hsm l hl
    change ‖t l - τs‖ ≤ _ at h6
    linarith
  have hPt : ∀ l, lt ≤ l → c.ch l 0 (y l) = c.P l (t l) := fun l hl => by
    obtain ⟨n1, n2, -⟩ := L.big_num (hbig.mono hl)
    have h5 := (hy l hl).1
    have := (L.est n1).eq_xout (L.base.pos0 n1) (Loc.v0 l) (x := y l)
      (closedBall_subset_ball (by norm_num) h5) (by have := tn l hl; simp only [ht] at this; linarith)
    rw [Comp.P, ← this]
  have hτl : ∀ l, lt ≤ l → ‖τs‖ < l / 1000 := fun l hl => by
    obtain ⟨b1, b2, b3, b4, b5⟩ := hlts l hl
    linarith
  -- `P_l^* = Ψ(l + τ_*)`
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num hbig
  have b1 := (L.Bi_spec hbig (hτl lt le_rfl)).1
  have hcast : ∀ i : ℕ, (lt : ℝ) ≤ (lt + i : ℕ) := fun i => by push_cast; linarith [Nat.cast_nonneg (α := ℝ) i]
  have tn2 : ∀ i : ℕ, ‖t (lt + i)‖ < lt / 800 := fun i => by
    have h5 := norm_le_norm_add_norm_sub' (t (lt + i)) τs
    have h6 := coord (lt + i) (by omega)
    change ‖t (lt + i) - τs‖ ≤ _ at h6
    have h7 := hsm (lt + i) (by omega)
    have h8 := hτl lt le_rfl
    linarith
  have b2 : Tendsto (fun i => c.B lt i (t (lt + i)) - c.B lt i τs) atTop (𝓝 0) := by
    have t3 : Tendsto (fun i : ℕ => 2 * (C' / ((lt + i : ℕ) : ℝ))) atTop (𝓝 0) := by
      have : Tendsto (fun i : ℕ => ((lt + i : ℕ) : ℝ)) atTop atTop := by
        refine tendsto_natCast_atTop_atTop.comp ?_
        exact (tendsto_add_atTop_nat lt).congr fun i => add_comm i lt
      simpa using ((tendsto_const_nhds (x := C')).div_atTop this).const_mul 2
    refine squeeze_zero_norm (fun i => ?_) t3
    have h8 := hτl lt le_rfl
    exact (L.B_lip hbig i (tn2 i) (by linarith)).trans
      (mul_le_mul_of_nonneg_left (coord (lt + i) (by omega)) two_pos.le)
  have b3 : Tendsto (fun i => c.B lt i (t (lt + i))) atTop (𝓝 (c.Bi lt τs)) := by
    have := b2.add b1; rw [zero_add] at this; exact this.congr fun i => by ring
  have h3 : ‖c.Bi lt τs‖ < lt / 100 := by
    have h7 := (L.Bi_est hbig).2.1 _ (hτl lt le_rfl)
    have h4 := norm_le_norm_add_norm_sub' (c.Bi lt τs) τs
    have h5 := hτl lt le_rfl
    have : 4 * C / lt = 4 * (C / lt) := by ring
    linarith
  have b4 := (L.P_diffAt n1 h3).continuousAt.tendsto.comp b3
  have b5 : c.ch lt 0 (y lt) = c.P lt (c.Bi lt τs) := by
    refine tendsto_nhds_unique tendsto_const_nhds (b4.congr fun i => ?_)
    have hp : 0 ≤ 2 * C / (lt + i) := by positivity
    have e0 : 2 * C / lt = 2 * (C / lt) := by ring
    simp only [Function.comp]
    rw [← (L.B_spec hbig i (t (lt + i)) (by have := tn2 i; linarith)).1, ← hPt _ (by omega), chain lt i le_rfl]
  have b6 := L.psi_eq lt τs lt hbig le_rfl (hτl lt le_rfl)
  rw [Nat.sub_self, Function.iterate_zero, id, ← b5] at b6
  rw [← L.psi_iter lt τs, add_comm, b6, ← L.F_eq]
  exact zero lt le_rfl

lemma D_compl {R : Root} (hB : Basins R) (hn : 0 < R.n) {i : ℕ} (hi0 : 0 < i) (hin : i < R.n) {z : ℂ}
    (hz : (f R.c)^[i] z = 0) (m : ℕ) : R.F^[m + 1] z ∉ R.D 0 := by
  obtain ⟨hzi, hdis, hFD, -⟩ := lemma_18_1a hB hn
  have h1 : R.F z = R.z (R.n - i) := by
    rw [Root.F, Root.z, ← hz, ← Function.iterate_add_apply, Nat.sub_add_cancel hin.le]
  have h2 : MapsTo R.F (R.D (R.n - i)) (R.D (R.n - i)) := fun x hx => by
    have := mem_image_of_mem R.F hx; rwa [hFD _ (by omega)] at this
  have h3 : R.z (R.n - i) ∈ R.D (R.n - i) := mem_connectedComponentIn (hzi _)
  rw [Function.iterate_succ_apply, h1]
  exact fun h => disjoint_left.1 (hdis 0 hn (R.n - i) (by omega) (by omega)) h (h2.iterate m h3)

/-- **Proposition 18.8** for the family: with an absolute `CΩ`, for `a ≥ aΩ`, `m' + 1/2 ≤ 2 cΩ a` and every component `V`
of `F_*^{-L}(Ω_a(m' + 1/2))` (given by a point `p` in it), `V` is conformally a half-plane and
`V ∩ F_*^{-L}(K_a(m'))` has hyperbolic diameter at most `CΩ (m' + 1)` in `V`. -/
theorem prop_18_8 (C : ℝ) (j₀ : ℕ) : ∃ CΩ : ℝ, 0 < CΩ ∧ ∀ (R : Root) (c : Comp), Loc R c C j₀ → Basins R → 0 < R.n →
    ∀ a m' L : ℕ, 2 * j₀ ≤ a → 32000 * C ≤ a → (m' : ℝ) + 1 / 2 ≤ 2 * cOm * a →
    ∀ p, R.F^[L] p ∈ Om (R.D 0) c a (m' + 1 / 2) →
      (∃ φ, Conf φ (connectedComponentIn (R.F^[L] ⁻¹' Om (R.D 0) c a (m' + 1 / 2)) p)) ∧
      ∀ z ∈ connectedComponentIn (R.F^[L] ⁻¹' Om (R.D 0) c a (m' + 1 / 2)) p,
      ∀ w ∈ connectedComponentIn (R.F^[L] ⁻¹' Om (R.D 0) c a (m' + 1 / 2)) p,
        ‖c.phi (R.F^[L] z) - a‖ ≤ m' → ‖c.phi (R.F^[L] w) - a‖ ≤ m' →
          hypDist (connectedComponentIn (R.F^[L] ⁻¹' Om (R.D 0) c a (m' + 1 / 2)) p) z w ≤ CΩ * (m' + 1) := by
  obtain ⟨Cb, J, hCb, -, hball⟩ := ball_18_2 C j₀ (Real.log 4)
  obtain ⟨CB, hCB⟩ := exists_nat_gt Cb
  have hl7 : 0 < Real.log 7 := Real.log_pos (by norm_num)
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨COm CB, by unfold COm; positivity, fun R c Lo hB hn a m' L ha haC hma p hp => ?_⟩
  obtain ⟨Φ, hΦ, hI, hc⟩ := Lo.conj
  have hr : (0 : ℝ) < m' + 1 / 2 := by positivity
  obtain ⟨o1, o2, o3, o4, o5, -⟩ := Lo.lemma_18_3a ha haC hr hma
  have ha0 : (0 : ℝ) < a := by linarith [cOm_pos, show (0:ℝ) < a from Lo.base.pos0 (by omega : j₀ ≤ a)]
  set Ω := Om (R.D 0) c a (m' + 1 / 2) with hΩ
  -- the polynomial
  set P := itP R.c (R.n - 1) with hP
  set Q := P.comp (Polynomial.X + Polynomial.C R.c) with hQ
  have hQe : ∀ w, Q.eval w = (f R.c)^[R.n - 1] (w + R.c) := fun w => by
    rw [hQ, Polynomial.eval_comp, hP, itP_eval]; simp
  have hFQ : ∀ z, R.F z = Q.eval (z ^ 2) := fun z => by
    rw [hQe, Root.F]
    conv_lhs => rw [show R.n = (R.n - 1) + 1 by omega, Function.iterate_succ_apply]
    rfl
  have hQd : Q.natDegree ≠ 0 := by
    rw [hQ, Polynomial.natDegree_comp, hP, itP_natDegree, Polynomial.natDegree_X_add_C, mul_one]; positivity
  have hcrit : ∀ z, Q.derivative.eval (z ^ 2) = 0 → ∀ i, R.F^[i + 1] z ∉ R.D 0 := by
    intro z hz m
    have h1 : P.derivative.eval (z ^ 2 + R.c) = 0 := by
      rw [hQ, Polynomial.derivative_comp] at hz
      simpa using hz
    obtain ⟨i, hi, h2⟩ := itP_crit _ _ _ h1
    exact D_compl hB hn (i := i + 1) (by omega) (by omega) (by rw [Function.iterate_succ_apply]; exact h2) m
  have hΦ2 : Φ (2 * I) = R.F 0 := by
    rw [← hI, hc I I_mem, gm]; congr 1
    rw [one_div, Complex.inv_I]; ring
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := Lo.prop_18_2a
  have hma' : m' < a := by
    have := cOm_le
    have h1 : (m' : ℝ) < a := by nlinarith
    exact_mod_cast h1
  -- the Riemann map of `Ω`
  obtain ⟨g1, g2⟩ := inv_holo o1 (p3.mono o2) o4
  rw [o5] at g1 g2
  set g := Function.invFunOn c.phi Ω
  set r : ℝ := m' + 1 / 2 with hrd
  have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hm : ∀ x ∈ ball (0 : ℂ) 1, (a : ℂ) + r * x ∈ ball (a : ℂ) r := fun x hx => Chart.scale_mem hr hx
  have hψd : DifferentiableOn ℂ (fun x : ℂ => g (a + r * x)) (ball 0 1) := Chart.scale_diff hr g2
  have hgi : InjOn g (ball (a : ℂ) r) := fun x hx y hy h => by rw [← (g1 x hx).2, h, (g1 y hy).2]
  have hψi : InjOn (fun x : ℂ => g (a + r * x)) (ball 0 1) := Chart.scale_inj hr hgi
  have hψ := conf_of_disk hψd hψi
  have him : (fun x : ℂ => g (a + r * x)) '' ball 0 1 = Ω := by
    ext z; constructor
    · rintro ⟨x, hx, rfl⟩; exact (g1 _ (hm x hx)).1
    · intro hz
      have h1 : c.phi z ∈ ball (a : ℂ) r := o5 ▸ mem_image_of_mem _ hz
      refine ⟨(c.phi z - a) / r, ?_, ?_⟩
      · rw [mem_ball, dist_eq_norm] at h1
        rw [mem_ball_zero_iff, norm_div, Complex.norm_real, Real.norm_of_nonneg hr.le, div_lt_one hr]; exact h1
      · have e : (a : ℂ) + r * ((c.phi z - a) / r) = c.phi z := by field_simp; ring
        dsimp only
        rw [e]; exact o4 (g1 _ h1).1 hz (g1 _ h1).2
  rw [him] at hψ
  refine inverse_diameter Q hQd hFQ hΦ hI hΦ2 Lo.mapsD hcrit p4 p5 (CB := CB) (fun ζ hζ => ?_) hma' (Ω := Ω) ?_ ?_ hψ ?_ L hp
  · exact ((hball R c Lo Φ hΦ hI hc ζ hζ.le).2.2.2).trans_lt hCB
  · rw [hΩ, Om, Lo.u_eq]
  · intro j hj
    rw [← Lo.u_eq]
    refine Lo.lemma_18_3b ha haC hr hma ?_
    have e : (j : ℂ) - a = ((j - a : ℝ) : ℂ) := by push_cast; ring
    rwa [e, Complex.norm_real] at hj
  · intro w hw
    have := (g1 _ (hm _ (chi_mem hw))).2
    simp only [Function.comp]
    rw [this, hrd]; push_cast; ring

end MLC.Two
