/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift

/-!
# Continuous one-parameter groups in Banach algebras

A continuous one-parameter group in a real Banach algebra is differentiable. To see this
without a prior smoothness theorem, average on a short interval. The average is invertible
and the translates of the average are differentiable by the fundamental theorem of calculus.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open intervalIntegral NormedSpace

variable {D : Type*} [NormedRing D] [NormedAlgebra ℝ D] [CompleteSpace D]

private theorem has_generator (f : ℝ → D) (hc : Continuous f) (h₀ : f 0 = 1)
    (h : ∀ s t, f (s + t) = f s * f t) :
    ∃ B : D, ∀ t : ℝ, HasDerivAt f (f t * B) t := by
  let F := fun t : ℝ => ∫ x in (0 : ℝ)..t, f x
  have hd (t : ℝ) : HasDerivAt F (f t) t :=
    integral_hasDerivAt_right (hc.intervalIntegrable 0 t)
      (hc.stronglyMeasurableAtFilter _ _) hc.continuousAt
  have ht : Tendsto (fun a => a⁻¹ • F a) (𝓝[≠] (0 : ℝ)) (𝓝 1) := by
    simpa [F, h₀] using (hd 0).tendsto_slope_zero
  obtain ⟨a, ha⟩ := (ht.eventually (Units.isOpen.eventually_mem isUnit_one)).exists
  obtain ⟨u, hu⟩ : IsUnit (a⁻¹ • F a) := ha
  refine ⟨(a⁻¹ • (f a - 1)) * ↑u⁻¹, fun t => ?_⟩
  have he (s : ℝ) : a⁻¹ • (F (s + a) - F s) = f s * ↑u := by
    rw [hu, mul_smul_comm]
    congr 1
    unfold F
    rw [integral_interval_sub_left (hc.intervalIntegrable 0 (s + a))
      (hc.intervalIntegrable 0 s)]
    have hL : ∫ x in (0 : ℝ)..a, f s * f x = f s * ∫ x in (0 : ℝ)..a, f x :=
      (ContinuousLinearMap.mul ℝ D (f s)).intervalIntegral_comp_comm (hc.intervalIntegrable 0 a)
    rw [← hL]
    simp_rw [← h, integral_comp_add_left, add_zero]
  have hd' := (((hd (t + a)).comp_add_const t a).sub (hd t)).const_smul a⁻¹
  have hd'' : HasDerivAt (fun s => f s * ↑u) (f t * (a⁻¹ • (f a - 1))) t := by
    simp only [Pi.smul_def, Pi.sub_def, he, h, mul_smul_comm, mul_sub, mul_one] at hd' ⊢
    exact hd'
  simpa [mul_assoc] using hd''.mul_const (↑u⁻¹ : D)

/-- Every continuous one-parameter subgroup of a real Banach algebra is exponential. -/
theorem one_parameter_exp (f : ℝ → D) (hc : Continuous f) (h₀ : f 0 = 1)
    (h : ∀ s t, f (s + t) = f s * f t) :
    ∃ B : D, ∀ t : ℝ, f t = exp (t • B) := by
  obtain ⟨B, hd⟩ := has_generator f hc h₀ h
  let H := fun t : ℝ => f t * exp (t • (-B))
  have hH (t : ℝ) : HasDerivAt H 0 t := by
    have he := (hd t).mul (hasDerivAt_exp_smul_const' (-B) t)
    simpa [H, Pi.mul_def, mul_assoc] using he
  refine ⟨B, fun t => ?_⟩
  have he := is_const_of_deriv_eq_zero (fun t => (hH t).differentiableAt)
    (fun t => (hH t).deriv) t 0
  have hu : f t * exp (-(t • B)) = 1 := by simpa [H, h₀] using he
  let : NormedAlgebra ℚ D := NormedAlgebra.restrictScalars ℚ ℝ D
  have hi := congrArg (· * exp (t • B)) hu
  rwa [mul_assoc, ← exp_add_of_commute (Commute.refl _).neg_left, neg_add_cancel,
    exp_zero, mul_one, one_mul] at hi

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
