/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Square roots of probability densities

Use nonnegative continuous functions of squared integral one on compact probability
spaces. The squared distance of two roots is expressed in terms of their affinity, which
behaves multiplicatively for independent coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology MeasureTheory

namespace TopologyByExample.PathAmenability

noncomputable section

variable {Ω : Type} [TopologicalSpace Ω] [MeasurableSpace Ω] [BorelSpace Ω]
  [CompactSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

/-- A nonnegative continuous square root of a probability density. -/
structure Weight {Ω : Type} [TopologicalSpace Ω] [MeasurableSpace Ω] (μ : Measure Ω) where
  /-- Square root of the density. -/
  root : Ω → ℝ
  /-- Continuity of the square root. -/
  cont : Continuous root
  /-- The square root is nonnegative. -/
  nonneg : ∀ x, 0 ≤ root x
  /-- Normalization of the density. -/
  mass : (∫ x, root x ^ 2 ∂μ) = 1

/-- Integrability of continuous real functions on compact probability spaces. -/
theorem integrable_cont {f : Ω → ℝ} (hf : Continuous f) : Integrable f μ :=
  hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

omit [TopologicalSpace Ω] [BorelSpace Ω] [CompactSpace Ω] [IsProbabilityMeasure μ] in
/-- Measure preservation gives a change of variables for every measurable integrand. -/
theorem integral_preserving {σ : Ω → Ω} (hσ : MeasurePreserving σ μ μ)
    {F : Ω → ℝ} (hF : Measurable F) :
    (∫ x, F (σ x) ∂μ) = ∫ x, F x ∂μ := by
  rw [← integral_map hσ.measurable.aemeasurable hF.aestronglyMeasurable, hσ.map_eq]

namespace Weight

/-- The original, unweighted law. -/
def uniform (μ : Measure Ω) [IsProbabilityMeasure μ] : Weight μ where
  root _ := 1
  cont := continuous_const
  nonneg _ := zero_le_one
  mass := by simp

variable (u v : Weight μ)

/-- Change of variables in a density. -/
def shift {σ : Ω → Ω} (hc : Continuous σ) (hσ : MeasurePreserving σ μ μ) : Weight μ where
  root x := u.root (σ x)
  cont := u.cont.comp hc
  nonneg _ := u.nonneg _
  mass := (integral_preserving hσ (u.cont.pow 2).measurable).trans u.mass

/-- Integral of the geometric mean of the two densities. -/
def affinity : ℝ := ∫ x, u.root x * v.root x ∂μ

omit [BorelSpace Ω] [CompactSpace Ω] [IsProbabilityMeasure μ] in
theorem affinity_nonneg : 0 ≤ u.affinity v :=
  integral_nonneg fun _ ↦ mul_nonneg (u.nonneg _) (v.nonneg _)

/-- The squared Hellinger distance without the conventional factor of one half. -/
theorem square_diff :
    (∫ x, (u.root x - v.root x) ^ 2 ∂μ) = 2 * (1 - u.affinity v) := by
  have hu : Integrable (fun x ↦ u.root x ^ 2) μ := integrable_cont (u.cont.pow _)
  have hv : Integrable (fun x ↦ v.root x ^ 2) μ := integrable_cont (v.cont.pow _)
  have hm : Integrable (fun x ↦ 2 * (u.root x * v.root x)) μ :=
    integrable_cont (continuous_const.mul (u.cont.mul v.cont))
  have he (x : Ω) : (u.root x - v.root x) ^ 2 =
      u.root x ^ 2 + v.root x ^ 2 - 2 * (u.root x * v.root x) := by ring
  simp_rw [he]
  have hs : Integrable (fun x ↦ u.root x ^ 2 + v.root x ^ 2) μ := hu.add hv
  rw [integral_sub hs hm, integral_add hu hv, u.mass, v.mass, integral_const_mul, affinity]
  ring

theorem affinity_le_one : u.affinity v ≤ 1 := by
  have h : 0 ≤ ∫ x, (u.root x - v.root x) ^ 2 ∂μ := integral_nonneg fun _ ↦ sq_nonneg _
  rw [u.square_diff] at h
  linarith

theorem affinity_gap {d : ℝ} (hd : ∀ x, |u.root x - v.root x| ≤ d) :
    2 * (1 - u.affinity v) ≤ d ^ 2 := by
  rw [← square_diff]
  refine (integral_mono (integrable_cont ((u.cont.sub v.cont).pow 2))
    (integrable_const (d ^ 2)) fun x ↦ ?_).trans_eq (by simp)
  exact sq_le_sq.mpr ((hd x).trans (le_abs_self d))

end Weight

end

end TopologyByExample.PathAmenability
