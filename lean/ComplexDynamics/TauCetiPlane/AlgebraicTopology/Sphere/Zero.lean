/-
Copyright (c) 2026 The Tau Ceti contributors, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, David R. MacIver
-/
-- Adapted for Topology by Example. See the ComplexDynamics port notes.
module

public import TauCeti.AlgebraicTopology.Part02
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Finiteness of a unit sphere and finite dimension

The unit sphere spans the space. This also deals with the infinite-dimensional
case of the numerical dimension condition in Jordan–Brouwer separation. These
lemmas come from `TauCeti.Analysis.Normed.Module.FiniteDimension` and
`TauCeti.AlgebraicTopology.Sphere.Zero`, with the one-dimensional sphere
calculation supplied by the existing Hilbert–Smith library.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Module

namespace TauCeti

/-- A real normed space whose unit sphere is finite is finite-dimensional: the sphere spans the
space, since every nonzero vector is a multiple of a unit vector. -/
theorem finiteDimensional_of_finite_sphere {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (h : Finite (Metric.sphere (0 : V) 1)) : FiniteDimensional ℝ V := by
  have hspan : Submodule.span ℝ (Metric.sphere (0 : V) 1) = ⊤ := by
    refine eq_top_iff.2 fun x _ ↦ ?_
    by_cases hx : x = 0
    · simp [hx]
    have hx' : x = ‖x‖ • (‖x‖⁻¹ • x) := by
      rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 hx), one_smul]
    rw [hx']
    exact Submodule.smul_mem _ _ (Submodule.subset_span (by simp [norm_smul, hx]))
  exact Module.finite_def.2 (hspan ▸ Submodule.fg_span (Set.toFinite _))

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- If the unit sphere of a real normed space `E` injects into the unit sphere of a real normed
space of dimension `dim E + 1`, then `E` is finite-dimensional: otherwise the target has dimension
`1`, so its sphere is finite, while the sphere of an infinite-dimensional space is infinite. -/
theorem finiteDimensional_of_injective_sphere {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] {f : sphere (0 : E) 1 → sphere (0 : F) 1}
    (hEF : finrank ℝ F = finrank ℝ E + 1) (hf : Function.Injective f) : FiniteDimensional ℝ E := by
  by_contra hE
  rw [Module.finrank_of_not_finite hE, zero_add] at hEF
  have := finite_sphere_of_finrank_eq_one hEF
  exact hE (finiteDimensional_of_finite_sphere (.of_injective f hf))

end TauCeti
