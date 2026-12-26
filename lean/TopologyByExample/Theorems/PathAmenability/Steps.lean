/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Weight
public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Tactic.Linarith

/-!
# Small random increments on a compact group

Normalize Haar measure on the whole group. A radial tent function supported near the
identity, normalized in square integral, supplies the square root of the step density.
Conjugation invariance of the metric makes its change under two-sided translation
depend only on the distance between the two translates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology MeasureTheory TopologicalSpace

namespace TopologyByExample.PathAmenability

noncomputable section

variable {K : Type} [MetricSpace K] [Group K] [IsTopologicalGroup K]
  [CompactSpace K] [MeasurableSpace K] [BorelSpace K]

/-- Normalized Haar probability, invariant on both sides. -/
theorem exists_haar (K : Type) [MetricSpace K] [Group K] [IsTopologicalGroup K]
    [CompactSpace K] [MeasurableSpace K] [BorelSpace K] :
    ∃ μ : Measure K, IsProbabilityMeasure μ ∧ μ.IsOpenPosMeasure ∧
      μ.IsMulLeftInvariant ∧ μ.IsMulRightInvariant := by
  let C : PositiveCompacts K := ⟨⟨univ, isCompact_univ⟩, by simp⟩
  let μ := Measure.haarMeasure C
  have hp : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self⟩
  refine ⟨μ, hp, inferInstance, inferInstance, ⟨fun a ↦ ?_⟩⟩
  exact Measure.isHaarMeasure_eq_of_isProbabilityMeasure _ _

/-- Step density with short increments and a uniform bound under two-sided translations. -/
structure StepLaw {K : Type} [MetricSpace K] [Group K] [MeasurableSpace K]
    (μ : Measure K) (r : ℝ) where
  /-- Square root of the density. -/
  w : Weight μ
  /-- Increments in the support are small. -/
  small : ∀ x, w.root x ≠ 0 → dist x 1 < r
  /-- Constant for the variation of the square root. -/
  C : ℝ
  /-- The constant is nonnegative. -/
  nonneg : 0 ≤ C
  /-- Variation does not involve the size of the conjugator. -/
  move : ∀ a b x, |w.root x - w.root (a * x * b⁻¹)| ≤ C * dist a b

variable [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

omit [IsTopologicalGroup K] [CompactSpace K] [MeasurableSpace K] [BorelSpace K] in
theorem radial_change (a b x : K) :
    |dist x 1 - dist (a * x * b⁻¹) 1| ≤ dist a b := by
  rw [← dist_mul_left a x 1, mul_one, ← dist_mul_right _ (1 : K) b, inv_mul_cancel_right,
    one_mul, dist_comm _ a, dist_comm _ b]
  exact abs_dist_sub_le _ _ _

omit [IsTopologicalGroup K] in
/-- A step law exists at every positive scale. -/
theorem exists_steps (μ : Measure K) [IsProbabilityMeasure μ] [μ.IsOpenPosMeasure]
    {r : ℝ} (hr : 0 < r) : Nonempty (StepLaw μ r) := by
  let q (x : K) := max 0 (r - dist x 1)
  have hq : Continuous q := continuous_const.max
    (continuous_const.sub (continuous_id.dist continuous_const))
  have hq0 (x : K) : 0 ≤ q x := le_max_left _ _
  let Z := ∫ x, q x ^ 2 ∂μ
  have hZ : 0 < Z :=
    integral_pos_of_integrable_nonneg_ne_zero (hq.pow 2) (integrable_cont (hq.pow 2))
      (fun x ↦ sq_nonneg _) (x := 1) (by simp [q, hr])
  let c := (Real.sqrt Z)⁻¹
  have hc : 0 < c := inv_pos.mpr (Real.sqrt_pos.mpr hZ)
  let w : Weight μ := {
    root x := c * q x
    cont := continuous_const.mul hq
    nonneg := fun x ↦ mul_nonneg hc.le (hq0 x)
    mass := by
      simp_rw [mul_pow]
      rw [integral_const_mul, show c ^ 2 = Z⁻¹ by simp only [c, inv_pow, Real.sq_sqrt hZ.le]]
      exact inv_mul_cancel₀ hZ.ne' }
  refine ⟨w, ?_, c, hc.le, ?_⟩
  · intro x hx
    by_contra! h
    exact hx (show c * q x = 0 by simp [q, max_eq_left (sub_nonpos.mpr h)])
  intro a b x
  change |c * q x - c * q (a * x * b⁻¹)| ≤ c * dist a b
  rw [← mul_sub, abs_mul, abs_of_pos hc]
  apply mul_le_mul_of_nonneg_left _ hc.le
  have h := radial_change a b x
  unfold q
  rw [abs_le] at h ⊢
  constructor <;> simp only [max_def] <;> split_ifs <;> linarith

end

end TopologyByExample.PathAmenability
