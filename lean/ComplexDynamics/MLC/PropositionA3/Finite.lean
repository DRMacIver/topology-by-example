/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Area

@[expose] public section

/-! # PropositionA3, Finite

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

open Bornology

section finite
open MeasureTheory

lemma Ed_eq (θ s q : ℂ) : Ed θ s q = ‖s‖ - (θ * s * (conj q / ‖q‖)).re := by
  rw [Ed, ← mul_div_assoc, Complex.div_ofReal_re]

/-- the circle averages of `s x^{-m}` do not depend on the radius, and vanish for `m < 0` -/
lemma average_const {s : ℂ → ℂ} (hs : Differentiable ℂ s) (m : ℤ) : ∃ γ : ℂ, (m < 0 → γ = 0) ∧
    ∀ t : ℝ, 0 < t → Real.circleAverage (fun x => s x * x ^ (-m)) 0 t = γ := by
  have hd : ∀ x : ℂ, x ≠ 0 → DifferentiableAt ℂ (fun x => s x * x ^ (-m)) x := fun x hx =>
    (hs x).mul (differentiableAt_zpow.2 (Or.inl hx))
  have h1 : ∀ r R : ℝ, 0 < r → r ≤ R → Real.circleAverage (fun x => s x * x ^ (-m)) 0 R = Real.circleAverage (fun x => s x * x ^ (-m)) 0 r := by
    intro r R hr hrR
    rw [Real.circleAverage_eq_circleIntegral (hr.trans_le hrR).ne', Real.circleAverage_eq_circleIntegral hr.ne']
    have h := circleIntegral_sub_center_inv_smul_eq_of_differentiable_on_annulus_off_countable (c := 0)
      (f := fun x => s x * x ^ (-m)) hr hrR countable_empty
      (fun z hz => (hd z fun h0 => hz.2 (by rw [h0]; exact mem_ball_self hr)).continuousAt.continuousWithinAt)
      (fun z hz => hd z fun h0 => hz.1.2 (by rw [h0]; exact mem_closedBall_self hr.le))
    rw [h]
  refine ⟨Real.circleAverage (fun x => s x * x ^ (-m)) 0 1, fun hm => ?_, fun t ht => ?_⟩
  · obtain ⟨k, hk⟩ : ∃ k : ℕ, -m = ((k + 1 : ℕ) : ℤ) := ⟨(-m - 1).toNat, by omega⟩
    rw [hk]; simp only [zpow_natCast]
    have : DiffContOnCl ℂ (fun x => s x * x ^ (k + 1)) (ball 0 |1|) := (hs.mul (differentiable_id.pow _)).diffContOnCl
    rw [this.circleAverage]; simp
  · rcases le_total 1 t with h | h
    · exact h1 1 t one_pos h
    · exact (h1 t 1 ht h).symm

/-- **The estimate of the means of `|S|` at infinity**, integrated over an annulus. -/
lemma end_bound {s Q : ℂ → ℂ} (hs : Differentiable ℂ s) {m : ℤ} {c : ℂ} (hc : c ≠ 0)
    (hQ : Tendsto (fun x => Q x / x ^ m) (cobounded ℂ) (𝓝 c)) {θ : ℂ} (hθ : ‖θ‖ = 1) {C : ℝ}
    (hE : ∀ r : ℝ, 0 ≤ r → IntegrableOn (fun x => Ed θ (s x) (Q x)) (ball 0 r) ∧ ∫ x in ball 0 r, Ed θ (s x) (Q x) ≤ C) :
    ∃ K ρ₀ : ℝ, 0 ≤ K ∧ 0 < ρ₀ ∧ ∀ z : ℂ, ρ₀ ≤ ‖z‖ → ‖s z‖ ≤ K * (1 / ‖z‖ ^ 2 + if m < 0 then 0 else ‖z‖ ^ m) := by
  obtain ⟨γ, hγ0, hγ⟩ := average_const hs m
  set c' : ℂ := conj c / ‖c‖
  have hc'1 : ‖c'‖ = 1 := by simp only [c']; rw [norm_div, RCLike.norm_conj, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hc)]
  -- the phase
  have hph : ∀ᶠ x in cobounded ℂ, 1 / 2 * ‖s x‖ ≤ Ed θ (s x) (Q x) + (θ * c' * ((‖x‖ ^ m : ℝ) * (s x * x ^ (-m)))).re := by
    have h1 : Tendsto (fun x => conj (Q x / x ^ m) / ‖Q x / x ^ m‖) (cobounded ℂ) (𝓝 c') :=
      ((Complex.continuous_conj.tendsto _).comp hQ).div ((Complex.continuous_ofReal.tendsto _).comp hQ.norm)
        (Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hc))
    filter_upwards [Metric.tendsto_nhds.1 h1 (1 / 2) (by norm_num), hQ.eventually_ne hc, eventually_ne_cobounded (0 : ℂ)] with x a1 a2 a3
    have a4 : x ^ m ≠ 0 := zpow_ne_zero m a3
    have a5 : Q x ≠ 0 := fun h => a2 (by rw [h, zero_div])
    set y := Q x / x ^ m
    have hQy : Q x = y * x ^ m := by simp only [y]; field_simp
    have hnm : ‖x ^ m‖ = ‖x‖ ^ m := norm_zpow x m
    have hnp : 0 < ‖x‖ ^ m := zpow_pos (norm_pos_iff.2 a3) m
    have e1 : conj (Q x) / ‖Q x‖ = conj y / ‖y‖ * ((‖x‖ ^ m : ℝ) * x ^ (-m)) := by
      have e2 : conj (x ^ m) * x ^ m = ((‖x‖ ^ m : ℝ) : ℂ) ^ 2 := by
        rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hnm]; push_cast; ring
      rw [hQy, map_mul, norm_mul, hnm, zpow_neg]
      have h3 : ((‖x‖ ^ m : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hnp.ne'
      have h4 : (‖y‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 a2)
      rw [Complex.ofReal_mul]
      field_simp
      linear_combination (conj y) * e2
    rw [Ed_eq, e1]
    rw [dist_eq_norm] at a1
    have e3 : ‖((‖x‖ ^ m : ℝ) : ℂ) * x ^ (-m)‖ = 1 := by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hnp.le, zpow_neg, norm_inv, hnm, mul_inv_cancel₀ hnp.ne']
    have e4 : (θ * s x * (conj y / ‖y‖ * ((‖x‖ ^ m : ℝ) * x ^ (-m)))).re - (θ * c' * ((‖x‖ ^ m : ℝ) * (s x * x ^ (-m)))).re ≤ 1 / 2 * ‖s x‖ := by
      rw [← Complex.sub_re]
      have : θ * s x * (conj y / ‖y‖ * ((‖x‖ ^ m : ℝ) * x ^ (-m))) - θ * c' * ((‖x‖ ^ m : ℝ) * (s x * x ^ (-m))) =
          θ * s x * (conj y / ‖y‖ - c') * ((‖x‖ ^ m : ℝ) * x ^ (-m)) := by ring
      rw [this]
      refine (re_le_norm _).trans ?_
      rw [norm_mul, norm_mul, norm_mul, e3, hθ, one_mul, mul_one, mul_comm]
      gcongr
    linarith
  obtain ⟨ρ₁, -, hρ₁⟩ := (hasBasis_cobounded_norm (E := ℂ)).eventually_iff.1 hph
  set ρ₀ := 2 * max ρ₁ 1
  have hρ₀ : 0 < ρ₀ := by have := le_max_right ρ₁ 1; positivity
  have hC : 0 ≤ C := by
    have := (hE 0 le_rfl).2; rw [ball_zero, setIntegral_empty] at this; exact this
  set Km : ℝ := (1 / 2 : ℝ) ^ m + (3 / 2 : ℝ) ^ m
  have hKm : 0 < Km := by positivity
  refine ⟨8 * C + 24 * Km * ‖γ‖, ρ₀, by positivity, hρ₀, fun z hz => ?_⟩
  set ρ := ‖z‖
  have hρ : 0 < ρ := hρ₀.trans_le hz
  have hρ1 : max ρ₁ 1 ≤ ρ / 2 := by linarith
  set A : Set ℂ := {x | ρ / 2 < ‖x - 0‖ ∧ ‖x - 0‖ < 3 / 2 * ρ}
  have hcn : Continuous fun z : ℂ => ‖z - 0‖ := by fun_prop
  have hAo : IsOpen A := (isOpen_lt continuous_const hcn).inter (isOpen_lt hcn continuous_const)
  have hAb : A ⊆ ball 0 (3 / 2 * ρ) := fun x hx => by rw [mem_ball_zero_iff, ← sub_zero x]; exact hx.2
  have hAc : closure A ⊆ closedBall 0 (3 / 2 * ρ) := closure_minimal (hAb.trans ball_subset_closedBall) isClosed_closedBall
  have hsA : IntegrableOn s A := (hs.continuous.continuousOn.integrableOn_compact (isCompact_closedBall _ _)).mono_set
    (hAb.trans ball_subset_closedBall)
  set F : ℂ → ℂ := fun x => ((‖x‖ ^ m : ℝ) : ℂ) * (s x * x ^ (-m))
  have hFc : ContinuousOn F {x | ρ / 2 ≤ ‖x - 0‖ ∧ ‖x - 0‖ ≤ 3 / 2 * ρ} := by
    have hne : ∀ x ∈ {x : ℂ | ρ / 2 ≤ ‖x - 0‖ ∧ ‖x - 0‖ ≤ 3 / 2 * ρ}, x ≠ 0 := by
      rintro x hx rfl
      have := hx.1
      rw [sub_zero, norm_zero] at this; linarith
    refine ContinuousOn.mul ?_ (hs.continuous.continuousOn.mul (continuousOn_id.zpow₀ _ fun x hx => Or.inl (hne x hx)))
    exact Complex.continuous_ofReal.comp_continuousOn (continuous_norm.continuousOn.zpow₀ _ fun x hx => Or.inl (norm_ne_zero_iff.2 (hne x hx)))
  have hcomp : IsCompact {x : ℂ | ρ / 2 ≤ ‖x - 0‖ ∧ ‖x - 0‖ ≤ 3 / 2 * ρ} :=
    (isCompact_closedBall (0 : ℂ) (3 / 2 * ρ)).of_isClosed_subset ((isClosed_le continuous_const hcn).inter (isClosed_le hcn continuous_const))
      fun x hx => by rw [mem_closedBall_zero_iff, ← sub_zero x]; exact hx.2
  have hFi : IntegrableOn F A := (hFc.integrableOn_compact hcomp).mono_set fun x hx => ⟨hx.1.le, hx.2.le⟩
  -- the main term
  have hF : ‖∫ x in A, F x‖ ≤ 3 * π * ρ ^ 2 * (Km * ρ ^ m) * ‖γ‖ := by
    rw [integral_annulus (by positivity) hFc]
    have hav : ∀ t ∈ Ioo (ρ / 2) (3 / 2 * ρ), Real.circleAverage F 0 t = ((t ^ m : ℝ) : ℂ) * γ := fun t ht => by
      have ht0 : 0 < t := by linarith [ht.1]
      have : EqOn F (fun x => ((t ^ m : ℝ) : ℂ) • (s x * x ^ (-m))) (sphere 0 |t|) := fun x hx => by
        have : ‖x‖ = t := by rw [mem_sphere_zero_iff_norm] at hx; rw [hx, abs_of_pos ht0]
        simp only [F, this, smul_eq_mul]
      rw [Real.circleAverage_congr_sphere this, Real.circleAverage_fun_smul, hγ t ht0, smul_eq_mul]
    have hbd : ∀ t ∈ Ioo (ρ / 2) (3 / 2 * ρ), ‖(2 * π * t) • Real.circleAverage F 0 t‖ ≤ 3 * π * ρ * (Km * ρ ^ m) * ‖γ‖ := fun t ht => by
      have ht0 : 0 < t := by linarith [ht.1]
      rw [hav t ht, norm_smul, Real.norm_of_nonneg (by positivity : 0 ≤ 2 * π * t), norm_mul, Complex.norm_real,
        Real.norm_of_nonneg (by positivity : 0 ≤ t ^ m), ← mul_assoc]
      have h1 : t ^ m ≤ Km * ρ ^ m := by
        rw [show t = t / ρ * ρ by field_simp, mul_zpow]
        have h2 : 1 / 2 ≤ t / ρ := by rw [le_div_iff₀ hρ]; linarith [ht.1]
        have h3 : t / ρ ≤ 3 / 2 := by rw [div_le_iff₀ hρ]; linarith [ht.2]
        have h4 : (t / ρ) ^ m ≤ Km := by
          have p1 : (0 : ℝ) < (1 / 2) ^ m := by positivity
          have p2 : (0 : ℝ) < (3 / 2) ^ m := by positivity
          rcases le_total 0 m with hm | hm
          · have := zpow_le_zpow_left₀ hm (by positivity) h3; simp only [Km]; linarith
          · have p3 : (t / ρ) ^ m = (1 / 2) ^ m * (2 * (t / ρ)) ^ m := by rw [← mul_zpow]; congr 1; ring
            have p4 := zpow_le_one_of_nonpos₀ (by linarith : 1 ≤ 2 * (t / ρ)) hm
            have p5 : (1 / 2 : ℝ) ^ m * (2 * (t / ρ)) ^ m ≤ (1 / 2) ^ m := mul_le_of_le_one_right p1.le p4
            rw [p3]; simp only [Km]; linarith
        gcongr
      have h2 : 2 * π * t ≤ 3 * π * ρ := by nlinarith [Real.pi_pos, ht.2]
      gcongr
    refine (norm_setIntegral_le_of_norm_le_const measure_Ioo_lt_top hbd).trans (le_of_eq ?_)
    rw [Real.volume_real_Ioo_of_le (by linarith)]; ring
  have hEb := hE (3 / 2 * ρ) (by positivity)
  have hEA : ∫ x in A, Ed θ (s x) (Q x) ≤ C := by
    refine le_trans (setIntegral_mono_set hEb.1 ?_ (Eventually.of_forall hAb)) hEb.2
    exact Eventually.of_forall fun x => Ed_nonneg hθ _ _
  have hEAi : IntegrableOn (fun x => Ed θ (s x) (Q x)) A := hEb.1.mono_set hAb
  have h1 : 1 / 2 * ∫ x in A, ‖s x‖ ≤ C + 3 * π * ρ ^ 2 * (Km * ρ ^ m) * ‖γ‖ := by
    have hri : IntegrableOn (fun x => (θ * c' * F x).re) A := (hFi.const_mul (θ * c')).re
    calc 1 / 2 * ∫ x in A, ‖s x‖ = ∫ x in A, 1 / 2 * ‖s x‖ := (integral_const_mul _ _).symm
      _ ≤ ∫ x in A, (Ed θ (s x) (Q x) + (θ * c' * F x).re) := by
          refine setIntegral_mono_on (hsA.norm.const_mul _) (hEAi.add hri) hAo.measurableSet fun x hx => hρ₁ ?_
          have h2 : ρ / 2 < ‖x - 0‖ := hx.1
          rw [sub_zero] at h2
          exact ((le_max_left _ _).trans hρ1).trans h2.le
      _ = (∫ x in A, Ed θ (s x) (Q x)) + ∫ x in A, (θ * c' * F x).re := integral_add hEAi hri
      _ ≤ _ := by
          refine _root_.add_le_add hEA ?_
          have h3 : ∫ x in A, (θ * c' * F x).re = (∫ x in A, θ * c' * F x).re := integral_re (hFi.const_mul (θ * c'))
          rw [h3, integral_const_mul]
          refine (re_le_norm _).trans ?_
          rw [norm_mul, norm_mul, hθ, hc'1, one_mul, one_mul]; exact hF
  have hball : ball z (ρ / 2) ⊆ A := fun x hx => by
    rw [mem_ball, dist_eq_norm] at hx
    have h2 := norm_sub_norm_le x z
    have h3 := norm_sub_norm_le z x
    rw [norm_sub_rev z x] at h3
    show ρ / 2 < ‖x - 0‖ ∧ ‖x - 0‖ < 3 / 2 * ρ
    rw [sub_zero]; constructor <;> linarith
  have h2 : π * (ρ / 2) ^ 2 * ‖s z‖ ≤ ∫ x in A, ‖s x‖ := by
    have h3 := area_mean (g := s) (x := z) (r := ρ / 2) (R := ρ) (by positivity) (by linarith) hs.differentiableOn
    calc π * (ρ / 2) ^ 2 * ‖s z‖ = ‖∫ x in ball z (ρ / 2), s x‖ := by
          rw [h3, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      _ ≤ ∫ x in ball z (ρ / 2), ‖s x‖ := norm_integral_le_integral_norm _
      _ ≤ _ := setIntegral_mono_set hsA.norm (Eventually.of_forall fun _ => norm_nonneg _) (Eventually.of_forall hball)
  have hpi := Real.pi_gt_three
  have hρ2 : 0 < ρ ^ 2 := by positivity
  have hρm : 0 < ρ ^ m := by positivity
  have h3 : ‖s z‖ ≤ 8 * C * (1 / ρ ^ 2) + 24 * Km * ‖γ‖ * ρ ^ m := by
    have h4 : π * ρ ^ 2 * ‖s z‖ ≤ π * ρ ^ 2 * (8 * C * (1 / ρ ^ 2) + 24 * Km * ‖γ‖ * ρ ^ m) := by
      have e : π * ρ ^ 2 * (8 * C * (1 / ρ ^ 2) + 24 * Km * ‖γ‖ * ρ ^ m) = 8 * (π * C) + 8 * (3 * π * ρ ^ 2 * (Km * ρ ^ m) * ‖γ‖) := by
        field_simp; ring
      rw [e]
      nlinarith
    exact le_of_mul_le_mul_left h4 (by positivity)
  refine h3.trans ?_
  split_ifs with hm
  · rw [hγ0 hm]; simp
  · have p1 : 0 ≤ 8 * C * ρ ^ m := by positivity
    have p2 : 0 ≤ 24 * Km * ‖γ‖ * (1 / ρ ^ 2) := by positivity
    linarith

end finite

end MLC.Ident
