/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.SecondStep

@[expose] public section

/-! # PropositionA3, Polar

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section polar
open MeasureTheory

/-- integration in polar coordinates over an annulus (or a punctured disk) -/
lemma integral_annulus {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {f : ℂ → E} {x : ℂ} {a b : ℝ}
    (ha : 0 ≤ a) (hf : ContinuousOn f {z | a ≤ ‖z - x‖ ∧ ‖z - x‖ ≤ b}) :
    ∫ z in {z | a < ‖z - x‖ ∧ ‖z - x‖ < b}, f z = ∫ s in Ioo a b, (2 * π * s) • Real.circleAverage f x s := by
  set D : Set ℂ := {z | a < ‖z - x‖ ∧ ‖z - x‖ < b}
  have hcn : Continuous fun z : ℂ => ‖z - x‖ := by fun_prop
  have hD : MeasurableSet D := ((isOpen_lt continuous_const hcn).inter (isOpen_lt hcn continuous_const)).measurableSet
  have e1 : ∫ z in D, f z = ∫ w, D.indicator f (x + w) := by
    rw [← integral_indicator hD, ← integral_add_left_eq_self (D.indicator f) x]
  have e2 := Complex.integral_comp_polarCoord_symm fun w => D.indicator f (x + w)
  have hsymm : ∀ p : ℝ × ℝ, x + Complex.polarCoord.symm p = circleMap x p.1 p.2 := fun p => by
    rw [Complex.polarCoord_symm_apply, circleMap, Complex.exp_mul_I]; push_cast; ring
  rw [e1, ← e2]
  have hT : Complex.polarCoord.target = Ioi (0 : ℝ) ×ˢ Ioo (-π) π := rfl
  have e3 : ∫ p in polarCoord.target, p.1 • D.indicator f (x + Complex.polarCoord.symm p) =
      ∫ p in Ioo a b ×ˢ Ioo (-π) π, p.1 • f (circleMap x p.1 p.2) := by
    have hsub : Ioo a b ×ˢ Ioo (-π) π ⊆ polarCoord.target := fun p hp => ⟨ha.trans_lt hp.1.1, hp.2⟩
    have e4 := setIntegral_eq_of_subset_of_forall_sdiff_eq_zero (μ := volume)
      (f := fun p : ℝ × ℝ => p.1 • D.indicator f (x + Complex.polarCoord.symm p))
      (polarCoord.open_target.measurableSet) hsub (by
        rintro p ⟨hp, hp'⟩
        have hp0 : 0 < p.1 := hp.1
        have : circleMap x p.1 p.2 ∉ D := fun h => hp' ⟨by
          have h : a < ‖_ - x‖ ∧ ‖_ - x‖ < b := h
          rwa [circleMap_sub_center, norm_circleMap_zero, abs_of_pos hp0] at h, hp.2⟩
        show p.1 • D.indicator f (x + Complex.polarCoord.symm p) = 0
        rw [hsymm, indicator_of_notMem this, smul_zero])
    rw [e4]
    refine setIntegral_congr_fun (measurableSet_Ioo.prod measurableSet_Ioo) fun p hp => ?_
    have hp0 : 0 < p.1 := ha.trans_lt hp.1.1
    have : circleMap x p.1 p.2 ∈ D := by
      show a < ‖_ - x‖ ∧ ‖_ - x‖ < b
      rw [circleMap_sub_center, norm_circleMap_zero, abs_of_pos hp0]; exact hp.1
    show p.1 • D.indicator f (x + Complex.polarCoord.symm p) = _
    rw [hsymm, indicator_of_mem this]
  rw [e3]
  have hcont : ContinuousOn (fun p : ℝ × ℝ => p.1 • f (circleMap x p.1 p.2)) (Icc a b ×ˢ Icc (-π) π) := by
    refine continuousOn_fst.smul (hf.comp ?_ ?_)
    · have : Continuous fun p : ℝ × ℝ => circleMap x p.1 p.2 := by unfold circleMap; fun_prop
      exact this.continuousOn
    · rintro p ⟨hp, -⟩
      show a ≤ ‖_ - x‖ ∧ ‖_ - x‖ ≤ b
      rw [circleMap_sub_center, norm_circleMap_zero, abs_of_nonneg (ha.trans hp.1)]; exact hp
  have hint : IntegrableOn (fun p : ℝ × ℝ => p.1 • f (circleMap x p.1 p.2)) (Ioo a b ×ˢ Ioo (-π) π) :=
    (hcont.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self)
  rw [Measure.volume_eq_prod] at hint ⊢
  rw [setIntegral_prod _ hint]
  refine setIntegral_congr_fun measurableSet_Ioo fun s hs => ?_
  simp only []
  rw [integral_smul, Real.circleAverage_eq_integral_add (-π)]
  have : ∫ θ in (0 : ℝ)..2 * π, f (circleMap x s (θ + -π)) = ∫ θ in Ioo (-π) π, f (circleMap x s θ) := by
    rw [intervalIntegral.integral_comp_add_right (fun θ => f (circleMap x s θ)) (-π),
      intervalIntegral.integral_of_le (by linarith [Real.pi_pos]), integral_Ioc_eq_integral_Ioo]
    congr 2; ring_nf
  rw [this, smul_smul]
  congr 1
  field_simp

/-- **Mean value property over disks.** -/
lemma area_mean {g : ℂ → ℂ} {x : ℂ} {r R : ℝ} (hr : 0 < r) (hrR : r < R) (hg : DifferentiableOn ℂ g (ball x R)) :
    ∫ z in ball x r, g z = ((π * r ^ 2 : ℝ) : ℂ) * g x := by
  have hsub : closedBall x r ⊆ ball x R := closedBall_subset_ball hrR
  have e : ball x r =ᵐ[volume] {z | 0 < ‖z - x‖ ∧ ‖z - x‖ < r} := by
    have h1 : {z | 0 < ‖z - x‖ ∧ ‖z - x‖ < r} = ball x r \ {x} := by
      ext z; simp [dist_eq_norm, sub_eq_zero, and_comm]
    rw [h1]
    exact (sdiff_null_ae_eq_self (measure_singleton x)).symm
  rw [setIntegral_congr_set e, integral_annulus le_rfl]
  · have h2 : ∫ s in Ioo 0 r, (2 * π * s) • Real.circleAverage g x s = ∫ s in Ioo 0 r, ((2 * π * s : ℝ) : ℂ) * g x := by
      refine setIntegral_congr_fun measurableSet_Ioo fun s hs => ?_
      show (2 * π * s) • Real.circleAverage g x s = _
      rw [DiffContOnCl.circleAverage, Complex.real_smul]
      rw [abs_of_pos hs.1]
      exact (hg.mono ((closedBall_subset_closedBall hs.2.le).trans hsub)).diffContOnCl_ball subset_rfl
    rw [h2, integral_mul_const, integral_complex_ofReal, ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hr.le,
      intervalIntegral.integral_const_mul, integral_id]
    congr 2; ring
  · refine hg.continuousOn.mono fun z hz => hsub ?_
    rw [mem_closedBall, dist_eq_norm]; exact hz.2

lemma volume_real_ball (x : ℂ) {r : ℝ} (hr : 0 ≤ r) : volume.real (ball x r) = π * r ^ 2 := by
  rw [measureReal_def, Complex.volume_ball]
  simp [hr]; ring

/-- **Harnack's inequality for a holomorphic function with values near `[0, ∞)`**, in the mean. -/
lemma harnack {g : ℂ → ℂ} {x : ℂ} {s t : ℝ} (hs : 0 < s) (hg : DifferentiableOn ℂ g (ball x (3 * s)))
    (hg1 : ∀ z ∈ ball x (2 * s), ‖g z‖ ≤ 1 / 4) {G : ℂ → ℝ} (hG : IntegrableOn G (ball x (2 * s)))
    (ht : 0 ≤ t) (hGt : ∫ z in ball x (2 * s), G z ≤ t)
    (hgG : ∀ z ∈ ball x (2 * s), ‖g z‖ - (g z).re - ‖g z‖ ^ 2 ≤ G z) :
    ∀ y ∈ ball x s, ‖g y‖ ≤ 6 * ‖g x‖ + t / s ^ 2 := by
  intro y hy
  rw [mem_ball, dist_eq_norm] at hy
  have hsub : closedBall x (2 * s) ⊆ ball x (3 * s) := closedBall_subset_ball (by linarith)
  have hgi : IntegrableOn g (ball x (2 * s)) :=
    ((hg.continuousOn.mono hsub).integrableOn_compact (isCompact_closedBall _ _)).mono_set ball_subset_closedBall
  have hre : IntegrableOn (fun z => (g z).re) (ball x (2 * s)) := hgi.re
  have h1 := area_mean (by linarith : 0 < 2 * s) (by linarith) hg
  have h2 : ∫ z in ball x (2 * s), (g z).re = π * (2 * s) ^ 2 * (g x).re := by
    have := congrArg Complex.re h1
    rw [Complex.re_ofReal_mul] at this
    rw [← this]
    exact integral_re hgi
  have h3 : ∫ z in ball x (2 * s), ‖g z‖ ≤ 4 / 3 * (π * (2 * s) ^ 2 * ‖g x‖ + t) := by
    have h4 : ∫ z in ball x (2 * s), 3 / 4 * ‖g z‖ ≤ ∫ z in ball x (2 * s), ((g z).re + G z) := by
      refine setIntegral_mono_on (hgi.norm.const_mul _) (hre.add hG) measurableSet_ball fun z hz => ?_
      have h5 := hgG z hz; have h6 := hg1 z hz
      have : ‖g z‖ ^ 2 ≤ 1 / 4 * ‖g z‖ := by nlinarith [norm_nonneg (g z)]
      linarith
    rw [integral_const_mul, integral_add hre hG, h2] at h4
    have h5 : π * (2 * s) ^ 2 * (g x).re ≤ π * (2 * s) ^ 2 * ‖g x‖ := by
      gcongr; exact re_le_norm _
    linarith
  have hsub2 : ball y s ⊆ ball x (2 * s) := fun z hz => by
    rw [mem_ball, dist_eq_norm] at hz ⊢
    have := norm_sub_le_norm_sub_add_norm_sub z y x; linarith
  have h6 : π * s ^ 2 * ‖g y‖ ≤ ∫ z in ball x (2 * s), ‖g z‖ := by
    have h7 := area_mean (g := g) (x := y) (r := s) (R := 2 * s) hs (by linarith) (hg.mono fun z hz => by
      rw [mem_ball, dist_eq_norm] at hz ⊢
      have := norm_sub_le_norm_sub_add_norm_sub z y x; linarith)
    calc π * s ^ 2 * ‖g y‖ = ‖∫ z in ball y s, g z‖ := by
          rw [h7, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      _ ≤ ∫ z in ball y s, ‖g z‖ := norm_integral_le_integral_norm _
      _ ≤ _ := setIntegral_mono_set hgi.norm (Eventually.of_forall fun _ => norm_nonneg _) (Eventually.of_forall hsub2)
  have hG0 : 0 ≤ t + π * (2 * s) ^ 2 * ‖g x‖ := by
    have : 0 ≤ ∫ z in ball x (2 * s), ‖g z‖ := integral_nonneg fun _ => norm_nonneg _
    linarith
  have hpi := Real.pi_gt_three
  have h8 : π * s ^ 2 * ‖g y‖ ≤ π * s ^ 2 * (6 * ‖g x‖ + t / s ^ 2) := by
    have e : π * s ^ 2 * (6 * ‖g x‖ + t / s ^ 2) = 6 * (π * s ^ 2 * ‖g x‖) + π * t := by field_simp
    rw [e]
    have h9 : 0 ≤ π * s ^ 2 * ‖g x‖ := by positivity
    have h10 : π * (2 * s) ^ 2 * ‖g x‖ = 4 * (π * s ^ 2 * ‖g x‖) := by ring
    rw [h10] at h3 hG0
    set m := π * s ^ 2 * ‖g x‖
    nlinarith
  exact le_of_mul_le_mul_left h8 (by positivity)

end polar

end MLC.Ident
