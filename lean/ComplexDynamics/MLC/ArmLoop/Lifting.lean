/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Caps

@[expose] public section

/-! # ArmLoop, Lifting

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartR

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

/-- an injective holomorphic map is open -/
lemma open_of_inj {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g (ball 0 1)) (hi : InjOn g (ball 0 1)) {s : Set ℂ} (hs : s ⊆ ball 0 1) (hso : IsOpen s) :
    IsOpen (g '' s) := by
  rcases (hg.analyticOnNhd isOpen_ball).is_constant_or_isOpen (convex_ball 0 1).isPreconnected with ⟨w, h⟩ | h
  · have h1 := hi (show (0 : ℂ) ∈ ball (0 : ℂ) 1 by simp) (show (1 / 2 : ℂ) ∈ ball (0 : ℂ) 1 by rw [mem_ball_zero_iff]; norm_num)
      (by rw [h _ (by simp), h _ (by rw [mem_ball_zero_iff]; norm_num)])
    norm_num at h1
  · exact h s hs hso

/-- comparison of two holomorphic coordinates at a point -/
lemma exists_kappa {β g : ℂ → ℂ} (hβ : DifferentiableOn ℂ β (ball 0 1)) (hβi : InjOn β (ball 0 1)) (hg : DifferentiableOn ℂ g (ball 0 1))
    (hgi : InjOn g (ball 0 1)) (h0 : g 0 = β 0) : ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1 ∧ ∃ Λ : ℂ → ℂ, ContinuousOn Λ (ball 0 ρ) ∧
      ∀ ζ ∈ ball (0 : ℂ) ρ, ‖ζ * exp (Λ ζ)‖ < 1 ∧ β (ζ * exp (Λ ζ)) = g ζ := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := by simp
  have hO := open_of_inj hβ hβi subset_rfl isOpen_ball
  obtain ⟨ρ₀, hρ₀, hsub⟩ := Metric.mem_nhds_iff.1 ((hg.continuousOn.continuousAt (isOpen_ball.mem_nhds h00)).preimage_mem_nhds
    (hO.mem_nhds ⟨0, h00, h0.symm⟩))
  set ρ := min ρ₀ 1 with hρ
  have hρ0 : 0 < ρ := lt_min hρ₀ one_pos
  have hρ1 : ρ ≤ 1 := min_le_right _ _
  have hρc : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ0.ne'
  set T := Function.invFunOn β (ball 0 1) with hT
  have hTm : MapsTo T (β '' ball 0 1) (ball 0 1) := fun x hx => Function.invFunOn_mem hx
  have hTe : ∀ x ∈ β '' ball 0 1, β (T x) = x := fun x hx => Function.invFunOn_eq hx
  have hTd := differentiableOn_of_rightInverse isOpen_ball hβ hβi hO hTm hTe
  have hsc : MapsTo (fun z : ℂ => (ρ : ℂ) * z) (ball 0 1) (ball 0 ρ) := fun z hz => by
    rw [mem_ball_zero_iff] at hz ⊢
    rw [norm_mul, norm_real, Real.norm_of_nonneg hρ0.le]; nlinarith
  have hb1 : ball (0 : ℂ) ρ ⊆ ball 0 1 := ball_subset_ball hρ1
  have hgO : MapsTo g (ball 0 ρ) (β '' ball 0 1) := fun z hz => hsub (ball_subset_ball (min_le_left _ _) hz)
  set κ : ℂ → ℂ := fun z => T (g (ρ * z)) with hκ
  have hκd : DifferentiableOn ℂ κ (ball 0 1) := hTd.comp (hg.comp (by fun_prop) fun z hz => hb1 (hsc hz)) fun z hz => hgO (hsc hz)
  have hκe : ∀ z ∈ ball (0 : ℂ) 1, β (κ z) = g (ρ * z) := fun z hz => hTe _ (hgO (hsc hz))
  have hκm : ∀ z ∈ ball (0 : ℂ) 1, κ z ∈ ball (0 : ℂ) 1 := fun z hz => hTm (hgO (hsc hz))
  have hκi : InjOn κ (ball 0 1) := fun x hx y hy h => by
    have h1 : g (ρ * x) = g (ρ * y) := by rw [← hκe x hx, ← hκe y hy, h]
    exact mul_left_cancel₀ hρc (hgi (hb1 (hsc hx)) (hb1 (hsc hy)) h1)
  have hκ0 : κ 0 = 0 := hβi (hκm 0 h00) h00 (by rw [hκe 0 h00, mul_zero, h0])
  set q := dslope κ 0 with hq
  have hqd : DifferentiableOn ℂ q (ball 0 1) := (Complex.differentiableOn_dslope (isOpen_ball.mem_nhds h00)).2 hκd
  have hqz : ∀ z : ℂ, z * q z = κ z := fun z => by
    have := sub_smul_dslope κ 0 z
    rw [sub_zero, hκ0, sub_zero, smul_eq_mul] at this; exact this
  have hq0 : ∀ z ∈ ball (0 : ℂ) 1, q z ≠ 0 := fun z hz h => by
    rcases eq_or_ne z 0 with rfl | hz0
    · rw [hq, dslope_same] at h; exact Koebe.deriv_ne_zero_of_injOn isOpen_ball hκd hκi h00 h
    · have h1 := hqz z
      rw [h, mul_zero] at h1
      exact hz0 (hκi hz h00 (by rw [← h1, hκ0]))
  obtain ⟨l, -, hl, hle⟩ := Koebe.exists_log hqd hq0
  have hdiv : MapsTo (fun ζ : ℂ => ζ / ρ) (ball 0 ρ) (ball 0 1) := fun ζ hζ => by
    rw [mem_ball_zero_iff] at hζ ⊢
    rwa [norm_div, norm_real, Real.norm_of_nonneg hρ0.le, div_lt_one hρ0]
  refine ⟨ρ, hρ0, hρ1, fun ζ => l (ζ / ρ) + Complex.log (q 0 / ρ), ?_, fun ζ hζ => ?_⟩
  · have hlc : ContinuousOn l (ball 0 1) := fun z hz => (hl z hz).continuousAt.continuousWithinAt
    exact (hlc.comp (by fun_prop) hdiv).add continuousOn_const
  · have e : ζ * exp (l (ζ / ρ) + Complex.log (q 0 / ρ)) = κ (ζ / ρ) := by
      rw [exp_add, hle _ (hdiv hζ), Complex.exp_log (div_ne_zero (hq0 0 h00) hρc), ← hqz]
      have := hq0 0 h00
      field_simp
    rw [e]
    exact ⟨mem_ball_zero_iff.1 (hκm _ (hdiv hζ)), by rw [hκe _ (hdiv hζ), mul_div_cancel₀ _ hρc]⟩

lemma norm_exp_neg (y : ℂ) : ‖exp (-y)‖ = Real.exp (-y.re) := by rw [norm_exp, neg_re]

namespace Rays
variable {C p : ℝ} {G : Rays C p}

/-- **the lift of `g (e^{-y})` by `F^l`**: the piece `P_l` in the logarithmic coordinate. In the disk `D₁` the map `F^l` is `b ↦ b^{2^l}`, so
near `w₁` the lift is `b₁ = e^{-y/2^l} e^{Λ/2^l}`. -/
lemma exists_lift (hU : Uniformization) {g : ℂ → ℂ} (hg : ContinuousOn g (closedBall 0 1)) (hgi : InjOn g (closedBall 0 1))
    (hgd : DifferentiableOn ℂ g (ball 0 1)) (hg0 : g 0 = G.w 1) (hgW : ∀ ζ : ℂ, ‖ζ‖ ≤ 1 → ζ ≠ 0 → g ζ ∈ G.Wᶜ) (l : ℕ) :
    ∃ H : ℂ → ℂ, ContinuousOn H Hr ∧ (∀ y ∈ Hr, (f G.c)^[l * G.n] (H y) = g (exp (-y))) ∧ (∀ y ∈ Hr, H y ∈ (G.Wm (l * G.n))ᶜ) ∧
      (∀ y ∈ Hr, ∀ y' ∈ Hr, H y = H y' ↔ exp (-y / 2 ^ l) = exp (-y' / 2 ^ l)) ∧
      ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1 ∧ ∃ Λ : ℂ → ℂ, ContinuousOn Λ (ball 0 ρ) ∧ ∀ y ∈ Hr, exp (-y) ∈ ball (0 : ℂ) ρ →
        ‖exp ((-y + Λ (exp (-y))) / 2 ^ l)‖ < 1 ∧ H y = G.β 1 (exp ((-y + Λ (exp (-y))) / 2 ^ l)) := by
  obtain ⟨ρ, hρ0, hρ1, Λ, hΛ, hκ⟩ := exists_kappa (G.β_diff 1) ((G.β_inj 1).mono ball_subset_closedBall) hgd (hgi.mono ball_subset_closedBall)
    (by rw [hg0, G.β_zero])
  have hM : (2 : ℂ) ^ l ≠ 0 := pow_ne_zero _ two_ne_zero
  -- the explicit lift
  set E : ℂ → ℂ := fun y => exp ((-y + Λ (exp (-y))) / 2 ^ l) with hE
  have hEp : ∀ y, E y ^ 2 ^ l = exp (-y) * exp (Λ (exp (-y))) := fun y => by
    rw [hE]; simp only
    rw [← exp_natCast_mul, ← exp_add]; congr 1; push_cast; field_simp
  have hE1 : ∀ y, exp (-y) ∈ ball (0 : ℂ) ρ → ‖E y‖ < 1 := fun y hy => by
    have h1 := (hκ _ hy).1
    rw [← hEp, norm_pow] at h1
    exact (pow_lt_one_iff_of_nonneg (norm_nonneg _) (by positivity)).1 h1
  have hEF : ∀ y, exp (-y) ∈ ball (0 : ℂ) ρ → (f G.c)^[l * G.n] (G.β 1 (E y)) = g (exp (-y)) := fun y hy => by
    rw [G.F_iter l 1 (hE1 y hy).le, hEp, (hκ _ hy).2]
  have hEY : ∀ y, exp (-y) ∈ ball (0 : ℂ) ρ → G.β 1 (E y) ∈ (G.Wm (l * G.n))ᶜ := fun y hy hm => by
    rw [Dyn.Wm, mem_ofPred_eq, G.F_iter l 1 (hE1 y hy).le] at hm
    exact G.β_w 1 _ (by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (hE1 y hy).le) (pow_ne_zero _ (exp_ne_zero _)) hm
  -- the lift
  obtain ⟨P, hP⟩ := G.exists_Y hU (l * G.n)
  have hgm : ∀ y ∈ Hr, g (exp (-y)) ∈ G.Wᶜ := fun y hy => hgW _ (exp_Hr hy) (exp_ne_zero _)
  set r := max 0 (-Real.log ρ) + 1 with hr
  have hr0 : 0 < r := by rw [hr]; positivity
  have hrb : ∀ y : ℂ, r ≤ y.re → exp (-y) ∈ ball (0 : ℂ) ρ := fun y hy => by
    rw [mem_ball_zero_iff, norm_exp_neg, ← Real.lt_log_iff_exp_lt hρ0]
    linarith [le_max_right 0 (-Real.log ρ)]
  have hbr : ∀ y : ℂ, exp (-y) ∈ ball (0 : ℂ) ρ → -Real.log ρ < y.re := fun y hy => by
    rw [mem_ball_zero_iff, norm_exp_neg, ← Real.lt_log_iff_exp_lt hρ0] at hy; linarith
  have hrH : (r : ℂ) ∈ Hr := real_Hr hr0.le
  obtain ⟨a, ha, hPa⟩ := G.Y_surj _ hP _ (hEY r (hrb r (by simp)))
  obtain ⟨B, b1, b2, b3, b4⟩ := (G.univ_Q _ hP).lift_convex G.X_open Hr_convex (g := fun y => g (exp (-y)))
    (hg.comp (by fun_prop) fun y hy => mem_closedBall_zero_iff.2 (exp_Hr hy)) hgm hrH ha (by rw [G.Q_eval, hPa]; exact hEF r (hrb r (by simp)))
  set H : ℂ → ℂ := fun y => P (B y) with hH
  have hHc : ContinuousOn H Hr := hP.diff.continuousOn.comp b1 fun y hy => mem_ball1.2 (b2 y hy)
  have hHF : ∀ y ∈ Hr, (f G.c)^[l * G.n] (H y) = g (exp (-y)) := fun y hy => by rw [← G.Q_eval]; exact b3 y hy
  have hHY : ∀ y ∈ Hr, H y ∈ (G.Wm (l * G.n))ᶜ := fun y hy => hP.maps (mem_ball1.2 (b2 y hy))
  have hloc : ∀ y ∈ Hr, ∃ V, IsOpen V ∧ H y ∈ V ∧ InjOn (f G.c)^[l * G.n] V := fun y hy => G.iter_inj_near _ hP (hHY y hy)
  have hSm : MapsTo (fun y : ℂ => exp (-y)) {y : ℂ | y ∈ Hr ∧ exp (-y) ∈ ball (0 : ℂ) ρ} (ball 0 ρ) := fun y hy => hy.2
  -- the two lifts agree
  have hS : IsPreconnected {y : ℂ | y ∈ Hr ∧ exp (-y) ∈ ball (0 : ℂ) ρ} := by
    have e : {y : ℂ | y ∈ Hr ∧ exp (-y) ∈ ball (0 : ℂ) ρ} = {y : ℂ | 0 ≤ y.re} ∩ {y : ℂ | -Real.log ρ < y.re} := by
      ext y; refine and_congr_right fun _ => ⟨hbr y, fun h => ?_⟩
      rw [mem_ball_zero_iff, norm_exp_neg, ← Real.lt_log_iff_exp_lt hρ0]
      have : -Real.log ρ < y.re := h
      linarith
    rw [e]; exact ((convex_halfSpace_re_ge 0).inter (convex_halfSpace_re_gt _)).isPreconnected
  have hagree := lift_eq hS (q := (f G.c)^[l * G.n]) (f := H) (g := fun y => G.β 1 (E y)) (hHc.mono fun y hy => hy.1)
    ((G.β_cont 1).comp ((((continuous_neg.continuousOn).add (hΛ.comp (by fun_prop) hSm)).div_const _).cexp)
      fun y hy => mem_closedBall_zero_iff.2 (hE1 y hy.2).le) (fun y hy => hloc y hy.1)
    (fun y hy => by rw [hHF y hy.1, hEF y hy.2]) (t₀ := (r : ℂ)) ⟨hrH, hrb r (by simp)⟩ (by simp only [hH, b4, hPa])
  -- translations
  have hshift : ∀ (m : ℤ), ∀ y ∈ Hr, y + m * (2 * π * I) ∈ Hr := fun m y hy => by
    have : (y + m * (2 * π * I)).re = y.re := by
      rw [show (m * (2 * π * I) : ℂ) = ((m * (2 * π) : ℝ) : ℂ) * I by push_cast; ring, add_re, mul_I_re, ofReal_im]; ring
    rw [Hr, mem_ofPred_eq, this]; exact hy
  have hesh : ∀ (m : ℤ) (y : ℂ), exp (-(y + m * (2 * π * I))) = exp (-y) := fun m y => by
    rw [neg_add, exp_add, ← neg_mul, ← Int.cast_neg, exp_int_mul_two_pi_mul_I, mul_one]
  have htrans : ∀ (m : ℤ) (y₀ : ℂ), y₀ ∈ Hr → H (y₀ + m * (2 * π * I)) = H y₀ → ∀ y ∈ Hr, H (y + m * (2 * π * I)) = H y := fun m y₀ hy₀ h0 =>
    lift_eq Hr_convex.isPreconnected (q := (f G.c)^[l * G.n]) (hHc.comp (by fun_prop) (hshift m)) hHc (fun y hy => hloc _ (hshift m y hy))
      (fun y hy => by rw [hHF _ (hshift m y hy), hHF y hy, hesh]) hy₀ h0
  have hEsh : ∀ (m : ℤ) (y : ℂ), E (y + m * (2 * π * I)) = E y * exp (-(m * (2 * π * I)) / 2 ^ l) := fun m y => by
    rw [hE]; simp only; rw [hesh, ← exp_add]; congr 1; ring
  have hexm : ∀ (m : ℤ) (y : ℂ), exp (-(y + m * (2 * π * I)) / 2 ^ l) = exp (-y / 2 ^ l) * exp (-(m * (2 * π * I)) / 2 ^ l) := fun m y => by
    rw [← exp_add]; congr 1; ring
  have hrr := hrb r (by simp)
  have hrrm : ∀ m : ℤ, exp (-((r : ℂ) + m * (2 * π * I))) ∈ ball (0 : ℂ) ρ := fun m => by rw [hesh]; exact hrr
  refine ⟨H, hHc, hHF, hHY, fun y hy y' hy' => ⟨fun h => ?_, fun h => ?_⟩, ρ, hρ0, hρ1, Λ, hΛ, fun y hy hyρ => ⟨hE1 y hyρ, hagree y ⟨hy, hyρ⟩⟩⟩
  · have h1 : exp (-y) = exp (-y') := hgi (mem_closedBall_zero_iff.2 (exp_Hr hy)) (mem_closedBall_zero_iff.2 (exp_Hr hy'))
      (by rw [← hHF y hy, ← hHF y' hy', h])
    obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.1 h1
    have h2 : y' = y + m * (2 * π * I) := by linear_combination hm
    have h3 := htrans m y hy (by rw [← h2, h]) r hrH
    rw [hagree _ ⟨hrH, hrr⟩, hagree _ ⟨hshift m r hrH, hrrm m⟩] at h3
    have h4 := (G.β_inj 1) (mem_closedBall_zero_iff.2 (hE1 _ (hrrm m)).le) (mem_closedBall_zero_iff.2 (hE1 _ hrr).le) h3
    rw [hEsh] at h4
    have h5 : exp (-(m * (2 * π * I)) / 2 ^ l) = 1 := mul_eq_left₀ (exp_ne_zero _) |>.1 h4
    rw [h2, hexm, h5, mul_one]
  · have h1 : exp (-y) = exp (-y') := by
      have e : ∀ y : ℂ, exp (-y) = exp (-y / 2 ^ l) ^ 2 ^ l := fun y => by rw [← exp_natCast_mul]; congr 1; push_cast; field_simp
      rw [e, e, h]
    obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.1 h1
    have h2 : y' = y + m * (2 * π * I) := by linear_combination hm
    rw [h2, hexm] at h
    have h5 : exp (-(m * (2 * π * I)) / 2 ^ l) = 1 := mul_eq_left₀ (exp_ne_zero _) |>.1 h.symm
    rw [h2]
    refine (htrans m r hrH ?_ y hy).symm
    rw [hagree _ ⟨hrH, hrr⟩, hagree _ ⟨hshift m r hrH, hrrm m⟩, hEsh, h5, mul_one]

end Rays
end MLC.ArmLoop

end PartR
