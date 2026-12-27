/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Root

@[expose] public section

/-! # TwoCoords, Orbit

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two
open MLC.Passage

/-! ## The orbit of `g(ζ) = ζ - 1/ζ` -/

/-- `g(ζ) = ζ - 1/ζ`. -/
noncomputable def gm (ζ : ℂ) : ℂ := ζ - 1 / ζ

lemma gm_im (ζ : ℂ) : (gm ζ).im = ζ.im * (1 + 1 / normSq ζ) := by
  rw [gm, sub_im, one_div, inv_im]; ring

lemma ne_zero_of_Hp {ζ : ℂ} (h : ζ ∈ Hp) : ζ ≠ 0 := by
  rintro rfl; simp [Hp] at h

lemma gm_mem {ζ : ℂ} (h : ζ ∈ Hp) : gm ζ ∈ Hp ∧ ζ.im ≤ (gm ζ).im := by
  have h0 : 0 < ζ.im := h
  have h1 : 0 < normSq ζ := normSq_pos.2 (ne_zero_of_Hp h)
  have h2 : 0 < 1 / normSq ζ := by positivity
  have h3 : ζ.im ≤ (gm ζ).im := by rw [gm_im]; nlinarith
  exact ⟨h0.trans_le h3, h3⟩

/-- The estimate of the orbits of `g` in the proof of Proposition 18.2(a): the orbit of a point within the hyperbolic
distance `b` of `i` satisfies `|ζ_j - i y_j| ≤ W/y_j` with `i y_j = g^j(i)` and `y_j² ≥ 1 + 2j`. -/
theorem g_orbit (b : ℝ) : ∃ W : ℝ, 0 < W ∧ ∀ ζ : ℍ, dist ζ UpperHalfPlane.I ≤ b → ∀ j : ℕ,
    gm^[j] ζ ∈ Hp ∧ ∃ y : ℝ, 0 < y ∧ gm^[j] I = y * I ∧ 1 + 2 * (j : ℝ) ≤ y ^ 2 ∧ ‖gm^[j] ζ - y * I‖ ≤ W / y := by
  set m := Real.exp (-b) with hm
  have hm0 : 0 < m := Real.exp_pos _
  have l2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  set K := 1 / m ^ 2 / Real.log 2 with hK
  have hK0 : 0 < K := by positivity
  set M := (Real.exp b + 1) * (Real.exp b + 2) with hM
  have hM0 : 0 < M := by positivity
  set Cb := M + K * (|b| + Real.log 2) with hCb
  have hCb0 : 0 < Cb := by positivity
  set κ := min (m ^ 2 / (2 * (Cb + 1))) (1 / 2) with hκ
  have hκ0 : 0 < κ := by positivity
  set D := 1 / κ with hD
  have hD0 : 0 < D := by positivity
  refine ⟨M * Real.exp (2 * D), by positivity, fun ζ hζ => ?_⟩
  set s : ℕ → ℂ := fun j => gm^[j] ζ with hs
  have ssucc : ∀ j, s (j + 1) = gm (s j) := fun j => Function.iterate_succ_apply' _ _ _
  -- the start
  have i0 : m ≤ (ζ : ℂ).im := by
    have h1 := UpperHalfPlane.im_div_exp_dist_le UpperHalfPlane.I ζ
    rw [dist_comm, UpperHalfPlane.I_im, one_div, ← Real.exp_neg] at h1
    exact (Real.exp_le_exp.2 (by linarith)).trans h1
  have hd : ‖(ζ : ℂ) - I‖ ≤ Real.exp b + 1 := by
    have h1 := UpperHalfPlane.dist_coe_le ζ UpperHalfPlane.I
    rw [UpperHalfPlane.I_im, one_mul, UpperHalfPlane.coe_I, dist_eq_norm] at h1
    have := Real.exp_le_exp.2 hζ; linarith
  have hw0 : ‖(ζ : ℂ) ^ 2 + 1‖ ≤ M := by
    have e : (ζ : ℂ) ^ 2 + 1 = (ζ - I) * ((ζ - I) + 2 * I) := by linear_combination I_sq
    rw [e, norm_mul]
    refine mul_le_mul hd ((norm_add_le _ _).trans ?_) (norm_nonneg _) (by positivity)
    have h1 := UpperHalfPlane.dist_coe_le ζ UpperHalfPlane.I
    rw [UpperHalfPlane.I_im, one_mul, UpperHalfPlane.coe_I, dist_eq_norm] at h1
    have h2 := Real.exp_le_exp.2 hζ
    have : ‖(2 * I : ℂ)‖ = 2 := by simp
    rw [this]; linarith
  -- the imaginary parts
  have him : ∀ j, s j ∈ Hp ∧ m ≤ (s j).im := fun j => by
    induction j with
    | zero => exact ⟨coe_mem ζ, i0⟩
    | succ j ih => rw [ssucc]; exact ⟨(gm_mem ih.1).1, ih.2.trans (gm_mem ih.1).2⟩
  have hsq : ∀ j, m ^ 2 ≤ ‖s j ^ 2‖ := fun j => by
    rw [norm_pow]
    exact pow_le_pow_left₀ hm0.le ((him j).2.trans ((le_abs_self _).trans (abs_im_le_norm _))) 2
  have hsq' : ∀ j, s (j + 1) ^ 2 = s j ^ 2 - 2 + 1 / s j ^ 2 := fun j => by
    have := ne_zero_of_Hp (him j).1
    rw [ssucc, gm]; field_simp; ring
  -- `-Re s_j` grows
  set N : ℕ → ℝ := fun j => min (Real.log (s j).im) (Real.log 2) with hN
  have grow : ∀ j, -(s j ^ 2).re + K * N j + 1 ≤ -(s (j + 1) ^ 2).re + K * N (j + 1) := fun j => by
    have h0 := ne_zero_of_Hp (him j).1
    have hpos : 0 < (s j).im := (him j).1
    have hnorm : 0 < ‖s j ^ 2‖ := by rw [norm_pow]; positivity
    have h1 : -(s (j + 1) ^ 2).re = -(s j ^ 2).re + 2 - (1 / s j ^ 2).re := by
      rw [hsq']; simp; ring
    have h2 : (1 / s j ^ 2).re ≤ 1 / ‖s j ^ 2‖ := by
      refine (re_le_norm _).trans (le_of_eq ?_); rw [norm_div, norm_one]
    have him' := (gm_mem (him j).1).2
    rw [← ssucc] at him'
    have hNm : N j ≤ N (j + 1) := min_le_min_right _ (Real.log_le_log hpos him')
    rw [h1]
    by_cases h3 : 1 ≤ ‖s j‖
    · have h4 : 1 / ‖s j ^ 2‖ ≤ 1 := by
        rw [div_le_one hnorm, norm_pow]; exact one_le_pow₀ h3
      have h5 := mul_le_mul_of_nonneg_left hNm hK0.le
      linarith
    · push Not at h3
      have h4 : 1 / ‖s j ^ 2‖ ≤ 1 / m ^ 2 := one_div_le_one_div_of_le (by positivity) (hsq j)
      have h5 : (s j).im < 1 := ((le_abs_self _).trans (abs_im_le_norm _)).trans_lt h3
      have h6 : 2 * (s j).im ≤ (s (j + 1)).im := by
        rw [ssucc, gm_im]
        have h7 : normSq (s j) ≤ 1 := by rw [normSq_eq_norm_sq]; exact pow_le_one₀ (norm_nonneg _) h3.le
        have h8 : 1 ≤ 1 / normSq (s j) := by
          rw [le_div_iff₀ (normSq_pos.2 h0)]; linarith
        nlinarith
      have h7 : N j + Real.log 2 ≤ N (j + 1) := by
        have h8 : N j = Real.log (s j).im :=
          min_eq_left (Real.log_le_log hpos (by linarith))
        rw [h8]
        refine le_min ?_ ?_
        · rw [← Real.log_mul hpos.ne' two_ne_zero]
          exact Real.log_le_log (by positivity) (by linarith)
        · have := Real.log_nonpos hpos.le h5.le; linarith
      have h8 : K * Real.log 2 = 1 / m ^ 2 := by rw [hK]; field_simp
      have h9 := mul_le_mul_of_nonneg_left h7 hK0.le
      rw [mul_add] at h9
      linarith
  have low : ∀ j : ℕ, (j : ℝ) - Cb ≤ ‖s j ^ 2‖ := fun j => by
    have h1 : ∀ j : ℕ, -(s 0 ^ 2).re + K * N 0 + j ≤ -(s j ^ 2).re + K * N j := fun j => by
      induction j with
      | zero => simp
      | succ j ih => have := grow j; push_cast; linarith
    have h2 : N j ≤ Real.log 2 := min_le_right _ _
    have h3 : -|b| ≤ N 0 := by
      refine le_min ?_ (by linarith [abs_nonneg b])
      have h4 := Real.log_le_log hm0 i0
      rw [hm, Real.log_exp] at h4
      exact (neg_le_neg (le_abs_self b)).trans h4
    have h4 : -(s j ^ 2).re ≤ ‖s j ^ 2‖ := by
      have := abs_re_le_norm (s j ^ 2); have := neg_abs_le (s j ^ 2).re; linarith
    have h5 : (s 0 ^ 2).re ≤ M := by
      have h6 : (s 0 ^ 2).re = ((ζ : ℂ) ^ 2 + 1).re - 1 := by simp [hs]
      rw [h6]; have := (re_le_norm ((ζ : ℂ) ^ 2 + 1)); linarith
    have h6 := h1 j
    have h7 := mul_le_mul_of_nonneg_left h2 hK0.le
    have h8 := mul_le_mul_of_nonneg_left h3 hK0.le
    have h9 : Cb = M + K * |b| + K * Real.log 2 := by rw [hCb]; ring
    rw [h9]; linarith
  have low' : ∀ j : ℕ, κ * (j + 1) ≤ ‖s j ^ 2‖ := fun j => by
    have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    rcases le_total ((j : ℝ) + 1) (2 * (Cb + 1)) with h | h
    · refine le_trans ?_ (hsq j)
      calc κ * (j + 1) ≤ m ^ 2 / (2 * (Cb + 1)) * (2 * (Cb + 1)) :=
            mul_le_mul (min_le_left _ _) h (by positivity) (by positivity)
        _ = _ := by field_simp
    · refine le_trans ?_ (low j)
      have : κ * (j + 1) ≤ 1 / 2 * (j + 1) := mul_le_mul_of_nonneg_right (min_le_right _ _) (by positivity)
      linarith
  -- the orbit of `i`, and the comparison
  have main : ∀ j : ℕ, ∃ y : ℝ, 0 < y ∧ gm^[j] I = y * I ∧ 1 + 2 * (j : ℝ) ≤ y ^ 2 ∧
      ‖s j ^ 2 + y ^ 2‖ ≤ M * Real.exp (2 * D - 2 * D / (j + 1)) := by
    intro j
    induction j with
    | zero => refine ⟨1, one_pos, by simp, by simp, ?_⟩
              simpa [hs] using hw0
    | succ j ih =>
      obtain ⟨y, h1, h2, h3, h4⟩ := ih
      have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
      have hy : (y : ℂ) ≠ 0 := by exact_mod_cast h1.ne'
      have hsj := ne_zero_of_Hp (him j).1
      have h5 : (y + 1 / y) ^ 2 = y ^ 2 + 2 + 1 / y ^ 2 := by field_simp; ring
      refine ⟨y + 1 / y, by positivity, ?_, ?_, ?_⟩
      · rw [Function.iterate_succ_apply', h2, gm]
        push_cast; field_simp; ring_nf; simp; ring
      · rw [h5]; push_cast; have : 0 < 1 / y ^ 2 := by positivity
        linarith
      · have e : s (j + 1) ^ 2 + ((y + 1 / y : ℝ) : ℂ) ^ 2 = (s j ^ 2 + y ^ 2) * (1 + 1 / (s j ^ 2 * y ^ 2)) := by
          rw [hsq']; push_cast; field_simp; ring
        have h6 : ‖(1 + 1 / (s j ^ 2 * y ^ 2) : ℂ)‖ ≤ 1 + D / ((j : ℝ) + 1) ^ 2 := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_one, norm_div, norm_one, norm_mul]
          have h7 : ‖((y : ℂ)) ^ 2‖ = y ^ 2 := by rw [norm_pow, Complex.norm_real, Real.norm_of_nonneg h1.le]
          rw [h7]
          have h8 : κ * ((j : ℝ) + 1) ^ 2 ≤ ‖s j ^ 2‖ * y ^ 2 := by
            calc κ * ((j : ℝ) + 1) ^ 2 = (κ * (j + 1)) * (j + 1) := by ring
              _ ≤ _ := mul_le_mul (low' j) (by linarith) (by positivity) (norm_nonneg _)
          have h9 : D / ((j : ℝ) + 1) ^ 2 = 1 / (κ * ((j : ℝ) + 1) ^ 2) := by rw [hD]; field_simp
          rw [h9]
          have := one_div_le_one_div_of_le (by positivity) h8
          linarith
        rw [e, norm_mul]
        have h7 : 1 + D / ((j : ℝ) + 1) ^ 2 ≤ Real.exp (2 * D / (j + 1) - 2 * D / ((j + 1 : ℕ) + 1)) := by
          refine le_trans ?_ (Real.exp_le_exp.2 (?_ : D / ((j : ℝ) + 1) ^ 2 ≤ _))
          · have := Real.add_one_le_exp (D / ((j : ℝ) + 1) ^ 2); linarith
          · have e2 : 2 * D / ((j : ℝ) + 1) - 2 * D / ((j + 1 : ℕ) + 1) = 2 * D / ((j + 1) * (j + 2)) := by
              push_cast; field_simp; ring
            rw [e2, div_le_div_iff₀ (by positivity) (by positivity)]
            have : ((j : ℝ) + 1) * (j + 2) ≤ 2 * (j + 1) ^ 2 := by nlinarith
            nlinarith
        calc _ ≤ (M * Real.exp (2 * D - 2 * D / (j + 1))) *
              Real.exp (2 * D / (j + 1) - 2 * D / ((j + 1 : ℕ) + 1)) :=
              mul_le_mul h4 (h6.trans h7) (norm_nonneg _) (by positivity)
          _ = _ := by rw [mul_assoc, ← Real.exp_add]; congr 2; ring
  intro j
  obtain ⟨y, h1, h2, h3, h4⟩ := main j
  refine ⟨(him j).1, y, h1, h2, h3, ?_⟩
  have e : s j ^ 2 + (y : ℂ) ^ 2 = (s j - y * I) * (s j + y * I) := by
    linear_combination (y : ℂ) ^ 2 * I_sq
  have h5 : y ≤ ‖s j + y * I‖ := by
    have h6 : (s j + y * I).im = (s j).im + y := by simp
    have h7 := (le_abs_self _).trans (abs_im_le_norm (s j + y * I))
    rw [h6] at h7
    have : 0 < (s j).im := (him j).1
    linarith
  rw [le_div_iff₀ h1]
  calc _ ≤ ‖s j - y * I‖ * ‖s j + y * I‖ := mul_le_mul_of_nonneg_left h5 (norm_nonneg _)
    _ = ‖s j ^ 2 + (y : ℂ) ^ 2‖ := by rw [e, norm_mul]
    _ ≤ _ := h4.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by
        have : 0 ≤ 2 * D / ((j : ℝ) + 1) := by positivity
        linarith)) hM0.le)

/-- Koebe's quarter and growth theorems on the disk of radius `ρ`. -/
lemma koebe_disk {f : ℂ → ℂ} {a : ℂ} {ρ : ℝ} (hρ : 0 < ρ) (hd : DifferentiableOn ℂ f (ball a ρ))
    (hi : InjOn f (ball a ρ)) : ball (f a) (ρ * ‖deriv f a‖ / 4) ⊆ f '' ball a ρ ∧
      ∀ t : ℝ, t < 1 → ∀ w, ‖w - a‖ ≤ t * ρ → ‖f w - f a‖ ≤ ρ * ‖deriv f a‖ * t / (1 - t) ^ 2 := by
  refine ⟨koebe.quarter hρ hd hi, fun t ht w hw => ?_⟩
  have hρc : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
  set q : ℂ → ℂ := fun z => f (a + ρ * z) with hq
  have h1 : DifferentiableOn ℂ q (ball 0 1) := Chart.scale_diff hρ hd
  have h2 : InjOn q (ball 0 1) := Chart.scale_inj hρ hi
  have h3 : deriv q 0 = ρ * deriv f a := by
    have := Chart.scale_deriv hρ hd (mem_ball_self (x := (0 : ℂ)) one_pos)
    simpa using this
  set z := (w - a) / ρ with hz
  have hzn : ‖z‖ ≤ t := by
    rw [hz, norm_div, Complex.norm_real, Real.norm_of_nonneg hρ.le, div_le_iff₀ hρ]; exact hw
  have h6 := Koebe.growth h1 h2 (hzn.trans_lt ht)
  have e1 : q z = f w := by simp only [hq, hz]; congr 1; field_simp; ring
  have e2 : q 0 = f a := by simp [hq]
  rw [e1, e2, h3, norm_mul, Complex.norm_real, Real.norm_of_nonneg hρ.le] at h6
  refine h6.trans ?_
  have h7 : 0 < 1 - t := by linarith
  have h8 : 1 - t ≤ 1 - ‖z‖ := by linarith
  have h9 : 0 ≤ t := (norm_nonneg z).trans hzn
  gcongr

/-- A sequence with steps `C/j²` converges with the error `2C/j`. -/
lemma tail_sum {a : ℕ → ℂ} {C : ℝ} {J : ℕ} (hJ : 1 ≤ J) (hC : 0 ≤ C) (h : ∀ j, J ≤ j → ‖a (j + 1) - a j‖ ≤ C / j ^ 2) :
    (∀ j, J ≤ j → ∀ m, ‖a (j + m) - a j‖ ≤ 2 * C / j) ∧
    ∃ L, Tendsto a atTop (𝓝 L) ∧ ∀ j, J ≤ j → ‖L - a j‖ ≤ 2 * C / j := by
  have key : ∀ j, J ≤ j → ∀ m : ℕ, ‖a (j + m) - a j‖ ≤ 2 * C / j - 2 * C / (j + m) := by
    intro j hj m
    have hj0 : (1 : ℝ) ≤ j := by exact_mod_cast hJ.trans hj
    induction m with
    | zero => simp
    | succ m ih =>
      have h1 := h (j + m) (by omega)
      have hx : (1 : ℝ) ≤ j + m := by have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
                                      linarith
      have e : a (j + (m + 1)) - a j = (a (j + m + 1) - a (j + m)) + (a (j + m) - a j) := by
        rw [← add_assoc]; ring
      rw [e]
      refine (norm_add_le _ _).trans ((add_le_add h1 ih).trans ?_)
      push_cast
      rw [← add_assoc]
      set x : ℝ := j + m
      have h2 : C / x ^ 2 ≤ 2 * C / x - 2 * C / (x + 1) := by
        have e2 : 2 * C / x - 2 * C / (x + 1) = C * (2 / (x * (x + 1))) := by field_simp; ring
        rw [e2, div_eq_mul_inv]
        refine mul_le_mul_of_nonneg_left ?_ hC
        rw [← one_div, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
      linarith
  have key' : ∀ j, J ≤ j → ∀ m : ℕ, ‖a (j + m) - a j‖ ≤ 2 * C / j := fun j hj m =>
    (key j hj m).trans (sub_le_self _ (by positivity))
  refine ⟨key', ?_⟩
  have hcs : CauchySeq a := by
    refine Metric.cauchySeq_iff'.2 fun ε hε => ?_
    obtain ⟨N, hN⟩ := exists_nat_gt (2 * C / ε)
    refine ⟨max J N, fun m hm => ?_⟩
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
    have h0 : (0 : ℝ) < (max J N : ℕ) := by exact_mod_cast (le_max_left J N).trans' hJ
    rw [dist_eq_norm]
    refine (key' _ (le_max_left _ _) d).trans_lt ?_
    have h1 : (N : ℝ) ≤ (max J N : ℕ) := by exact_mod_cast le_max_right _ _
    rw [div_lt_iff₀ h0]; rw [div_lt_iff₀ hε] at hN; nlinarith
  obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete hcs
  refine ⟨L, hL, fun j hj => ?_⟩
  have h2 : Tendsto (fun m => a (j + m) - a j) atTop (𝓝 (L - a j)) := by
    have := (tendsto_add_atTop_iff_nat j).2 hL
    exact (this.congr fun m => by rw [add_comm]).sub_const _
  exact le_of_tendsto h2.norm (Eventually.of_forall (key' j hj))

/-- The facts on one component that the rest of the section uses: the chart in phase 0 (`c`), the constants of `Base`,
and the results of Lemma 18.1. `OC` is a second basin (`D_{n-h}`). -/
structure Loc (R : Root) (c : Comp) (C : ℝ) (j₀ : ℕ) : Prop where
  base : Base c C j₀
  one : 1 ≤ j₀
  F_eq : c.F 0 = R.F
  u_eq : ∀ j, c.u j 0 = R.F^[j] 0
  open_D : IsOpen (R.D 0)
  surj : R.F '' R.D 0 = R.D 0
  zero_mem : (0 : ℂ) ∈ R.D 0
  disk : ∀ j, j₀ ≤ j → ∀ x : ℂ, ‖x‖ < 1 / 100 → c.ch j 0 x ∈ R.D 0
  other : ∃ D' : Set ℂ, Disjoint (R.D 0) D' ∧ MapsTo R.F D' D' ∧
    ∀ j, j₀ ≤ j → ∀ x : ℂ, ‖x + 1‖ < 1 / 200 → c.ch j 0 x ∈ D'
  conj : ∃ Φ, Conf Φ (R.D 0) ∧ Φ I = 0 ∧ ∀ ζ ∈ Hp, R.F (Φ ζ) = Φ (gm ζ)
  vertex : ∃ α : ℂ, TendstoLocallyUniformlyOn (fun j => R.F^[j]) (fun _ => α) atTop (R.D 0) ∧ R.F α = α ∧
    Tendsto (fun j => c.u j 0) atTop (𝓝 α) ∧ Tendsto (fun j => c.e j 0) atTop (𝓝 0)

theorem RootHyp.loc {ι : Type*} {R : ι → Root} {S : ι → ℕ → Comp} {r : ℝ} (H : RootHyp R S r) :
    ∃ C : ℝ, ∃ j₀ k₀ : ℕ, ∀ i, k₀ ≤ (R i).k → Loc (R i) (S i 0) C j₀ := by
  obtain ⟨C, j₁, k₁, hC, h2, h1⟩ := H.base
  obtain ⟨k₂, j₂, h3⟩ := H.lemma_18_1bc
  refine ⟨C, max 1 (max j₁ j₂), max k₁ k₂, fun i hi => ?_⟩
  simp only [max_le_iff] at hi
  have hB := h1 i hi.1 0 (H.n_pos i)
  have h3 := h3 i hi.2
  have hh := H.h_pos i
  have hhn := H.h_lt i
  obtain ⟨hz, hdis, hFD, α, hα⟩ := lemma_18_1a (H.basins i) (H.n_pos i)
  have hz0 : (0 : ℂ) = (R i).z 0 := rfl
  have h0D : (0 : ℂ) ∈ (R i).D 0 := mem_connectedComponentIn (hz 0)
  have hm : (R i).n - (R i).h < (R i).n := by omega
  have hle : ∀ j, max 1 (max j₁ j₂) ≤ j → j₁ ≤ j ∧ j₂ ≤ j := fun j hj => by
    simp only [max_le_iff] at hj; exact ⟨hj.2.1, hj.2.2⟩
  have hu : ∀ j, (S i 0).u j 0 = (R i).F^[j] 0 := fun j => by rw [Comp.u, H.F_root, H.z0_root]; rfl
  refine ⟨⟨hC, h2.trans (by exact_mod_cast (le_max_left _ _).trans (le_max_right _ _)), fun j hj => hB.est j (hle j hj).1,
    fun j hj => hB.inn j (hle j hj).1, fun j hj => hB.out j (hle j hj).1, fun j hj => hB.shift j (hle j hj).1,
    fun j hj => hB.contr j (hle j hj).1⟩, le_max_left _ _, H.F_root i 0, hu, isOpen_interior.connectedComponentIn,
    hFD 0 (H.n_pos i), h0D, fun j hj x hx => ((h3 j (hle j hj).2).1 0 (H.n_pos i) x).1 hx,
    ⟨(R i).D ((R i).n - (R i).h), hdis 0 (H.n_pos i) _ hm (by omega),
      fun x hx => (hFD _ hm) ▸ mem_image_of_mem _ hx, fun j hj => (h3 j (hle j hj).2).2⟩, H.lemma_10_2b i,
    ⟨α 0, (hα 0 (H.n_pos i)).1, (hα 0 (H.n_pos i)).2.1, ?_, ?_⟩⟩
  · exact ((hα 0 (H.n_pos i)).1.tendsto_at h0D).congr fun j => (hu j).symm
  · have t1 := (hα 0 (H.n_pos i)).1.tendsto_at h0D
    have t2 := ((it_cont (R i).c (R i).h).tendsto _).comp t1
    rw [(hα 0 (H.n_pos i)).2.2] at t2
    have t3 := t2.sub t1
    rw [sub_self] at t3
    refine t3.congr fun j => ?_
    rw [Comp.e, H.u_eq, H.uh_eq, zero_add, Nat.mod_eq_of_lt hhn]
    have : (R i).F^[j] 0 = (R i).z (j * (R i).n + 0) := by rw [← Root.F_z]; rfl
    simp only [Function.comp, this]
    congr 1
    rw [Root.z, ← Function.iterate_add_apply, Root.z]; congr 1; ring

end MLC.Two
