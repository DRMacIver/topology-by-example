/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms

/-!
# TBE-OP-5714: the countable power of the real line is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchRealPowerHasStrongly2Homogeneous`: the product `ℝ^ℕ` is
strongly 2-homogeneous. It is a locally convex Hausdorff real topological vector space, so its
continuous linear functionals separate points; hence, given distinct points `x₁, x₂` and distinct
points `y₁, y₂`, there is a continuous linear automorphism `A` with `A (x₂ - x₁) = y₂ - y₁`
(a shear `z ↦ z + f z • (w - v)` for a suitable functional `f`), and the affine map
`z ↦ y₁ + A (z - x₁)` is a homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. A standard argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5714

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5714 holds: the countable power of the real line is strongly 2-homogeneous, by affine
maps. -/
theorem proved : FrontierMined.PartialMatchRealPowerHasStrongly2Homogeneous :=
  Solutions.LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual (ℕ → ℝ)

end TopologyByExample.OpenProblems.Solutions.TbeOp5714
