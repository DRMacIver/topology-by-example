/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.Analysis.SpecialFunctions.Pow.Integral

/-!
# A test measure with finite Newtonian energy

The inverse distance is integrable on a ball in three dimensions. For the restriction
of volume to the unit ball this gives a uniform bound on the potential there, by
translating the argument of the kernel into the ball of radius two.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open MeasureTheory Set Metric Filter
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]

/-- Compact capacity with the mass normalization of the question. -/
def compactCapacity (K : Set E) : ℝ≥0∞ :=
  ⨆ (μ : Measure E) (_ : μ Kᶜ = 0) (_ : ∫⁻ x, ∫⁻ y, (edist x y)⁻¹ ∂μ ∂μ ≤ 1), μ univ

/-- Inner capacity obtained by taking compact subsets. -/
def innerCapacity (A : Set E) : ℝ≥0∞ :=
  ⨆ (K : Set E) (_ : IsCompact K) (_ : K ⊆ A), compactCapacity K

/-- Outer capacity obtained by taking open supersets. -/
def outerCapacity (A : Set E) : ℝ≥0∞ :=
  ⨅ (U : Set E) (_ : IsOpen U) (_ : A ⊆ U), innerCapacity U

section Volume

variable [Nontrivial E]
  [Measure.IsAddHaarMeasure (volume : Measure E)]

private theorem integrable_kernel (hd : Module.finrank ℝ E = 3) :
    (∫⁻ x : E in ball 0 2, ‖x‖ₑ⁻¹) < ∞ := by
  have hi : IntegrableOn (fun x : E => ‖x‖⁻¹) (ball 0 2) volume := by
    refine integrableOn_ball_of_norm_le_rpow (C := 1) (α := 1) (by simp [hd]) (by norm_num [hd])
      (Eventually.of_forall fun x => ?_) (by fun_prop)
    simp [Real.rpow_neg_one]
  have hne : ∀ᵐ x : E ∂volume, x ≠ 0 := by simp [ae_iff]
  refine lt_of_eq_of_lt (lintegral_congr_ae ?_) hi.hasFiniteIntegral
  filter_upwards [ae_restrict_of_ae hne] with x hx
  change ‖x‖ₑ⁻¹ = ‖‖x‖⁻¹‖ₑ
  rw [← ofReal_norm, ← ofReal_norm, norm_inv, norm_norm,
    ENNReal.ofReal_inv_of_pos (norm_pos_iff.mpr hx)]

omit [Nontrivial E] in
private theorem unit_bound (x : E) (hx : x ∈ ball (0 : E) 1) :
    (∫⁻ y : E in ball 0 1, (edist x y)⁻¹) ≤ ∫⁻ z : E in ball 0 2, ‖z‖ₑ⁻¹ := by
  rw [← lintegral_indicator measurableSet_ball, ← lintegral_indicator measurableSet_ball,
    ← lintegral_sub_left_eq_self (μ := volume) ((ball (0 : E) 2).indicator fun z => ‖z‖ₑ⁻¹) x]
  refine lintegral_mono fun y => ?_
  by_cases h : y ∈ ball (0 : E) 1
  · have hh : x - y ∈ ball (0 : E) 2 := by
      rw [mem_ball, dist_zero_right]
      rw [mem_ball, dist_zero_right] at h hx
      exact (norm_sub_le _ _).trans_lt (by linarith)
    rw [indicator_of_mem h, indicator_of_mem hh, eDist_eq_eNorm_sub]
  · rw [indicator_of_notMem h]
    exact zero_le

/-- Some measure of positive finite mass in the closed unit ball has finite energy. -/
theorem exists_finite_energy (hd : Module.finrank ℝ E = 3) :
    ∃ μ : Measure E, μ (closedBall (0 : E) 1)ᶜ = 0 ∧ 0 < μ univ ∧ μ univ < ∞ ∧
      (∫⁻ x, ∫⁻ y, (edist x y)⁻¹ ∂μ ∂μ) < ∞ := by
  have hfin : volume (ball (0 : E) 1) < ∞ := measure_ball_lt_top
  refine ⟨volume.restrict (ball (0 : E) 1), ?_, ?_, ?_, ?_⟩
  · rw [Measure.restrict_apply isClosed_closedBall.measurableSet.compl,
      disjoint_iff_inter_eq_empty.mp (disjoint_compl_left.mono_right ball_subset_closedBall),
      measure_empty]
  · rw [Measure.restrict_apply_univ]
    exact measure_ball_pos _ _ one_pos
  · simpa only [Measure.restrict_apply_univ]
  · have h := ENNReal.mul_lt_top (integrable_kernel hd) hfin
    rw [← setLIntegral_const] at h
    exact lt_of_le_of_lt (lintegral_mono_ae
      ((ae_restrict_mem measurableSet_ball).mono fun x hx => unit_bound x hx)) h

end Volume

/-- Mutual energy, using the same extended-valued kernel as the capacity. -/
def energy (μ ν : Measure E) : ℝ≥0∞ := ∫⁻ x, ∫⁻ y, (edist x y)⁻¹ ∂ν ∂μ

theorem measurable_potential (ν : Measure E) [SFinite ν] :
    Measurable (fun x => ∫⁻ y, (edist x y)⁻¹ ∂ν) := by
  apply Measurable.lintegral_prod_right
  exact (measurable_fst.edist measurable_snd).inv

theorem energy_smul (μ ν : Measure E) [SFinite ν] (c d : ℝ≥0∞) :
    energy (c • μ) (d • ν) = c * d * energy μ ν := by
  simp only [energy, lintegral_smul_measure, smul_eq_mul]
  rw [lintegral_const_mul d (measurable_potential ν), mul_assoc]

theorem energy_map (μ ν : Measure E) [SFinite ν] {f : E → E} (hf : Measurable f) :
    energy (μ.map f) (ν.map f) = ∫⁻ x, ∫⁻ y, (edist (f x) (f y))⁻¹ ∂ν ∂μ := by
  rw [energy, lintegral_map (measurable_potential _) hf]
  refine lintegral_congr fun x => ?_
  exact lintegral_map (measurable_const.edist measurable_id).inv hf

theorem energy_scale (μ ν : Measure E) [SFinite ν] (a : E) {r : ℝ} (hr : 0 < r) :
    let f : E → E := fun x => a + r • x
    energy (μ.map f) (ν.map f) = (ENNReal.ofReal r)⁻¹ * energy μ ν := by
  dsimp
  rw [energy_map μ ν (by fun_prop)]
  have hk (x y : E) : (edist (a + r • x) (a + r • y))⁻¹ =
      (ENNReal.ofReal r)⁻¹ * (edist x y)⁻¹ := by
    rw [edist_dist, dist_add_left, dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs,
      abs_of_pos hr, ENNReal.ofReal_mul hr.le, ENNReal.mul_inv (Or.inl
        (ENNReal.ofReal_pos.mpr hr).ne') (Or.inl ENNReal.ofReal_ne_top),
      ← dist_eq_norm, ← edist_dist]
  simp_rw [hk]
  rw [energy, ← lintegral_const_mul _ (measurable_potential ν)]
  exact lintegral_congr fun x => lintegral_const_mul _ (measurable_const.edist measurable_id).inv

/-- The reference body for the given norm. -/
def body : Set E := closedBall (0 : E) 1

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem diameter_bound (μ : Measure E) (hμ : μ bodyᶜ = 0) :
    (2 : ℝ≥0∞)⁻¹ * μ univ * μ univ ≤ energy μ μ := by
  have h : ∀ᵐ x ∂μ, x ∈ body := ae_iff.mpr hμ
  calc
    _ = ∫⁻ _x, ∫⁻ _y, (2 : ℝ≥0∞)⁻¹ ∂μ ∂μ := by simp
    _ ≤ energy μ μ := by
      refine lintegral_mono_ae (h.mono fun x hx => lintegral_mono_ae (h.mono fun y hy => ?_))
      apply ENNReal.inv_le_inv.mpr
      have hd : dist x y ≤ 2 := by
        have hh := dist_triangle_right x y (0 : E)
        exact hh.trans (by linarith [mem_closedBall.mp hx, mem_closedBall.mp hy])
      rw [edist_dist]
      simpa using ENNReal.ofReal_le_ofReal hd

/-- Reference energy of a probability measure supported by the unit ball. -/
def admissible (μ : Measure E) : Prop := μ bodyᶜ = 0 ∧ μ univ = 1

/-- The greatest lower bound of probability energies on the unit ball. -/
def baseEnergy (E : Type) [NormedAddCommGroup E] [MeasureSpace E] : ℝ≥0∞ :=
  ⨅ (μ : Measure E) (_ : admissible μ), energy μ μ

theorem baseEnergy_lower (E : Type) [NormedAddCommGroup E] [MeasureSpace E] :
    (2 : ℝ≥0∞)⁻¹ ≤ baseEnergy E := by
  refine le_iInf fun μ => le_iInf fun h => ?_
  simpa only [h.2, mul_one] using diameter_bound μ h.1

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem normalize (μ : Measure E) (hs : μ bodyᶜ = 0) (hp : μ univ ≠ 0) (ht : μ univ ≠ ∞) :
    admissible ((μ univ)⁻¹ • μ) := by
  constructor
  · rw [smul_apply, hs, smul_zero]
  · rw [smul_apply, smul_eq_mul, ENNReal.inv_mul_cancel hp ht]

theorem baseEnergy_lt_top [Nontrivial E]
    [Measure.IsAddHaarMeasure (volume : Measure E)] (hd : Module.finrank ℝ E = 3) :
    baseEnergy E < ∞ := by
  obtain ⟨μ, hs, hp, ht, he⟩ := exists_finite_energy hd
  have : IsFiniteMeasure μ := ⟨ht⟩
  refine lt_of_le_of_lt (iInf₂_le _ (normalize μ hs hp.ne' ht.ne)) ?_
  rw [energy_smul]
  have hi : (μ univ)⁻¹ < ∞ := lt_top_iff_ne_top.mpr (ENNReal.inv_ne_top.mpr hp.ne')
  exact ENNReal.mul_lt_top (ENNReal.mul_lt_top hi hi) he

theorem body_lower (μ : Measure E) [IsFiniteMeasure μ] (hs : μ bodyᶜ = 0) :
    μ univ * μ univ * baseEnergy E ≤ energy μ μ := by
  by_cases hp : μ univ = 0
  · simp [hp]
  have ht := measure_ne_top μ univ
  have h : baseEnergy E ≤ energy ((μ univ)⁻¹ • μ) ((μ univ)⁻¹ • μ) :=
    iInf₂_le _ (normalize μ hs hp ht)
  rw [energy_smul] at h
  refine (mul_le_mul_right h _).trans_eq ?_
  rw [← mul_assoc, mul_mul_mul_comm, ENNReal.mul_inv_cancel hp ht, one_mul, one_mul]

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem exists_near (t : ℝ≥0∞) (ht : baseEnergy E < t) :
    ∃ μ : Measure E, admissible μ ∧ energy μ μ < t := by
  rw [baseEnergy, iInf_lt_iff] at ht
  obtain ⟨μ, hμ⟩ := ht
  obtain ⟨h, he⟩ := iInf_lt_iff.mp hμ
  exact ⟨μ, h, he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
