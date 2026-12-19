/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Smoothing word weights by translation

Smoothing a bounded weight by a continuous function turns a bound on its first
differences into uniform control of the variation of those differences. This is
the estimate used in the finite trapping argument of Gleason and Yamabe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open MeasureTheory MeasureTheory.Measure Set Filter
open scoped Pointwise

noncomputable section

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [IsHaarMeasure μ]

/-- The convolution with the reflected weight. -/
@[expose] public def average (η : C(G, ℝ)) (ψ : G → ℝ) (a : G) : ℝ :=
  ∫ y, η (a * y) * ψ y ∂μ

omit [IsTopologicalGroup G] in
private theorem integrable_indicator {K : Set G} (hc : IsCompact K) (r : ℝ) :
    Integrable (K.indicator fun _ ↦ r) μ :=
  (integrableOn_const hc.measure_lt_top.ne).integrable_indicator hc.measurableSet

private theorem integrable_weight {K : Set G} (hc : IsCompact K)
    {η : C(G, ℝ)} (hη : ∀ x, η x ∈ Icc (0 : ℝ) 1)
    {ψ : G → ℝ} {N : ℝ} (hm : Measurable ψ) (hb : ∀ y, ψ y ∈ Icc 0 N)
    (hs : ∀ y ∉ K, ψ y = 0) (a : G) : Integrable (fun y ↦ η (a * y) * ψ y) μ := by
  have hmc : Measurable fun y ↦ η (a * y) :=
    (η.continuous.comp (continuous_const.mul continuous_id)).measurable
  refine (integrable_indicator μ hc N).mono' (hmc.mul hm).aestronglyMeasurable
    (Eventually.of_forall fun y ↦ ?_)
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hη _).1 (hb _).1)]
  by_cases hy : y ∈ K
  · rw [indicator_of_mem hy]
    exact (mul_le_of_le_one_left (hb _).1 (hη _).2).trans (hb y).2
  rw [indicator_of_notMem hy, hs y hy, mul_zero]

/-- Bounds on the integral from a plateau on an open set and a compact support. -/
public theorem average_bounds {B K : Set G} (hc : IsCompact K) (hB : B ⊆ K)
    {η : C(G, ℝ)} (hη : ∀ x, η x ∈ Icc (0 : ℝ) 1) (he : EqOn η 1 B)
    {ψ : G → ℝ} {N : ℝ} (hm : Measurable ψ) (hb : ∀ y, ψ y ∈ Icc 0 N)
    (hs : ∀ y ∉ K, ψ y = 0) (hp : ∀ y ∈ interior B, ψ y = N) :
    μ.real (interior B) * N ≤ average μ η ψ 1 ∧
      ∀ a, |average μ η ψ a| ≤ μ.real K * N := by
  constructor
  · rw [← smul_eq_mul, ← integral_indicator_const N isOpen_interior.measurableSet]
    refine integral_mono
      ((integrableOn_const (measure_mono (interior_subset.trans hB) |>.trans_lt
        hc.measure_lt_top).ne).integrable_indicator isOpen_interior.measurableSet)
      (integrable_weight μ hc hη hm hb hs 1) (fun y ↦ ?_)
    by_cases hy : y ∈ interior B
    · rw [indicator_of_mem hy, one_mul, hp y hy, he (interior_subset hy), Pi.one_apply, one_mul]
    rw [indicator_of_notMem hy]
    exact mul_nonneg (hη _).1 (hb _).1
  intro a
  rw [← smul_eq_mul, ← integral_indicator_const N hc.measurableSet, ← Real.norm_eq_abs]
  refine norm_integral_le_of_norm_le (integrable_indicator μ hc N)
    (Eventually.of_forall fun y ↦ ?_)
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hη _).1 (hb _).1)]
  by_cases hy : y ∈ K
  · rw [indicator_of_mem hy]
    exact (mul_le_of_le_one_left (hb _).1 (hη _).2).trans (hb y).2
  rw [indicator_of_notMem hy, hs y hy, mul_zero]

/-- Shifting the weight gives uniform control of differences of the smoothed function. -/
public theorem average_increment {K L : Set G} (hc : IsCompact K) (hl : IsCompact L)
    (hkl : K ⊆ L) {q : G} (hq : ∀ y ∈ K, q * y ∈ L)
    {η : C(G, ℝ)} (hη : ∀ x, η x ∈ Icc (0 : ℝ) 1)
    {ψ : G → ℝ} {N : ℝ} (hm : Measurable ψ) (hb : ∀ y, ψ y ∈ Icc 0 N)
    (hs : ∀ y ∉ K, ψ y = 0) (hd : ∀ y, |ψ (q⁻¹ * y) - ψ y| ≤ 1)
    {a b : G} {ε : ℝ} (he : ∀ y ∈ L, |η (a * y) - η (b * y)| ≤ ε) :
    |(average μ η ψ (a * q) - average μ η ψ a) -
      (average μ η ψ (b * q) - average μ η ψ b)| ≤ μ.real L * ε := by
  let D (z y : G) := η (z * y) * ψ (q⁻¹ * y) - η (z * y) * ψ y
  have hz (y : G) (hy : y ∉ L) : ψ (q⁻¹ * y) = 0 := by
    exact hs _ fun h ↦ hy (mul_inv_cancel_left q y ▸ hq _ h)
  have hi (z : G) : Integrable (fun y ↦ η (z * y) * ψ (q⁻¹ * y)) μ :=
    integrable_weight μ hl hη (hm.comp (continuous_const.mul continuous_id).measurable)
      (fun y ↦ hb (q⁻¹ * y)) hz z
  have hD (z : G) : Integrable (D z) μ := (hi z).sub (integrable_weight μ hc hη hm hb hs z)
  have hdiff (z : G) : average μ η ψ (z * q) - average μ η ψ z = ∫ y, D z y ∂μ := by
    unfold D
    rw [integral_sub (hi z) (integrable_weight μ hc hη hm hb hs z),
      ← integral_mul_left_eq_self (μ := μ) (fun y ↦ η (z * y) * ψ (q⁻¹ * y)) q]
    simp only [average, mul_assoc, inv_mul_cancel_left]
  rw [hdiff a, hdiff b, ← integral_sub (hD a) (hD b), ← smul_eq_mul,
    ← integral_indicator_const ε hl.measurableSet, ← Real.norm_eq_abs]
  refine norm_integral_le_of_norm_le (integrable_indicator μ hl ε)
    (Eventually.of_forall fun y ↦ ?_)
  rw [Real.norm_eq_abs]
  by_cases hy : y ∈ L
  · rw [indicator_of_mem hy]
    have heq : D a y - D b y = (η (a * y) - η (b * y)) * (ψ (q⁻¹ * y) - ψ y) := by
      unfold D
      ring
    rw [heq, abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (hd y)).trans (he y hy)
  have hky : y ∉ K := mt (@hkl y) hy
  simp only [D, hz y hy, hs y hky, mul_zero, sub_zero, abs_zero, indicator_of_notMem hy, le_refl]

end TopologyByExample.LocalGroup
