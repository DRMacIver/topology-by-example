/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticBackwardOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky

/-!
# Density of every Julia backward orbit

All the preimages of any one point of a quadratic Julia set
stay on that set and together they are dense in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {c y : ℂ}

/-- The backward orbit of each Julia point is dense in the Julia set.
This also covers the power map, whose exceptional point is interior. -/
theorem closure_backwardSaturation_eq_juliaSet (hy : y ∈ juliaSet c) :
    closure (backwardSaturation (quadraticMap c) {y}) = juliaSet c := by
  apply Subset.antisymm (closure_minimal (backwardSaturation_singleton_subset_juliaSet hy)
    (isCompact_juliaSet c).isClosed)
  apply frontier_subset_closure_backwardSaturation plane_schottky (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isClosed
  apply nontrivial_backwardSaturation_singleton_iff.mpr
  by_contra! h
  obtain ⟨rfl, rfl⟩ := h
  simp [juliaSet_zero] at hy

end TopologyByExample
