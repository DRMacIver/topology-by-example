/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BackwardCircles
public import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardDensity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticMisiurewicz
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion

/-!
# A dichotomy for small circles in arbitrary quadratic Julia sets

Schottky's theorem gives dense backward orbits. The preimage
theorem for finite open maps then implies that the existence of
arbitrarily small circles at any one point forces such circles at
every point, without any local connectedness hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {c : ℂ}

/-- A quadratic Julia set with arbitrarily small circles at one
point has arbitrarily small circles everywhere. -/
theorem circleAccumulation_juliaSet_eq_univ (h : (circleAccumulation (juliaSet c)).Nonempty) :
    circleAccumulation (juliaSet c) = univ :=
  circleAccumulation_eq_univ_of_backwardSaturation (continuous_quadraticMap c)
    (isOpenMap_quadraticMap c) (fun y ↦ finite_preimage_quadraticMap c (finite_singleton y))
    (isCompact_juliaSet c) (Set.ext fun _ ↦ quadraticMap_mem_juliaSet_iff)
    (fun _ hy ↦ (closure_backwardSaturation_eq_juliaSet hy).ge) h

/-- All or none of the points have arbitrarily small circles. -/
theorem circleAccumulation_juliaSet_dichotomy (c : ℂ) :
    circleAccumulation (juliaSet c) = ∅ ∨ circleAccumulation (juliaSet c) = univ :=
  (circleAccumulation (juliaSet c)).eq_empty_or_nonempty.imp_right
    circleAccumulation_juliaSet_eq_univ

/-- Failure of semilocal simple connectivity forces small circles at
every Julia point, whether or not the Julia set is locally connected. -/
theorem small_circles_juliaSet_of_not_semiSimple (h : ¬ LocalHomotopy.SemiSimple (juliaSet c))
    (x : juliaSet c) : ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U :=
  (show x ∈ circleAccumulation (juliaSet c) by
    rw [circleAccumulation_juliaSet_eq_univ (circleAccumulation_nonempty_of_not_semiSimple h)]
    exact mem_univ _)

end TopologyByExample
