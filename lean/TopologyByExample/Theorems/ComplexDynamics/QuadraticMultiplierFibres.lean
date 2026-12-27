/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPolynomials
public import TopologyByExample.Theorems.ComplexDynamics.ParabolicBasins
import TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterBounds
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.AlgebraicCard

/-!
# Finiteness and algebraicity of multiplier fibres

For a fixed return time only finitely many parameters realise a
prescribed multiplier. Above an arbitrary coefficient ring in
the complex numbers containing the multiplier, each parameter is
algebraic. In particular all parabolic parameters are algebraic
over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Polynomial Set

namespace TopologyByExample

variable {p : ℕ} {c z : ℂ}

/-- There is one parameter at which a prescribed multiplier is
avoided for all periods simultaneously. -/
theorem exists_parameter_avoiding_multiplier (μ : ℂ) :
    ∃ c : ℂ, ∀ p : ℕ, 0 < p → ∀ z, IsPeriodicPt (quadraticMap c) p z →
      deriv ((quadraticMap c)^[p]) z ≠ μ := by
  obtain ⟨a, ha⟩ := NormedField.exists_lt_norm ℂ (max 8 (2 * (max 1 ‖μ‖) ^ 2))
  refine ⟨a, fun p hp z hz hd ↦ ?_⟩
  have h := lt_norm_deriv_of_large_parameter (le_max_left _ _) ha
    (mem_filledJuliaSet_of_periodic hp hz) hp
  exact h.not_ge (hd ▸ le_max_right _ _)

variable {R : Type*} [CommRing R] [Nontrivial R] [Algebra R ℂ]

/-- The polynomial detecting a given multiplier is nonzero. -/
theorem quadraticMultiplierPoly_ne_zero (hp : 0 < p) (μ : R) :
    quadraticMultiplierPoly p μ ≠ 0 := by
  obtain ⟨a, ha⟩ := exists_parameter_avoiding_multiplier (algebraMap R ℂ μ)
  intro h
  obtain ⟨z, hz, he⟩ := (aeval_quadraticMultiplierPoly_eq_zero_iff hp μ a).mp
    (by rw [h, map_zero])
  exact ha p hp z hz he

/-- Every prescribed multiplier has finite fibre at a given period. -/
theorem finite_parameters_of_multiplier (hp : 0 < p) (μ : ℂ) :
    {c | ∃ z, IsPeriodicPt (quadraticMap c) p z ∧ deriv ((quadraticMap c)^[p]) z = μ}.Finite := by
  refine (finite_setOfPred_isRoot (quadraticMultiplierPoly_ne_zero hp μ)).subset ?_
  intro c hc
  exact (aeval_quadraticMultiplierPoly_eq_zero_iff hp μ c).mpr hc

/-- Algebraicity over a coefficient ring containing the multiplier. -/
theorem isAlgebraic_of_quadratic_multiplier (hp : 0 < p) (μ : R)
    (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : deriv ((quadraticMap c)^[p]) z = algebraMap R ℂ μ) :
    IsAlgebraic R c :=
  ⟨quadraticMultiplierPoly p μ, quadraticMultiplierPoly_ne_zero hp μ,
    (aeval_quadraticMultiplierPoly_eq_zero_iff hp μ c).mpr ⟨z, hz, hd⟩⟩

/-- Parabolic parameters are algebraic numbers. -/
theorem isAlgebraic_of_parabolic (hc : c ∈ quadraticParabolicSet) :
    IsAlgebraic ℚ c := by
  obtain ⟨p, hp, z, hz, hd⟩ := exists_tangent_return_of_parabolic hc
  exact isAlgebraic_of_quadratic_multiplier hp (1 : ℚ) hz (by rw [map_one, hd.deriv])

/-- The parabolic locus is countable. -/
theorem countable_quadraticParabolicSet : quadraticParabolicSet.Countable :=
  (Algebraic.countable ℚ ℂ).mono fun _ hc ↦ isAlgebraic_of_parabolic hc

end TopologyByExample
