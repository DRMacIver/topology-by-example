/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms

/-!
# TBE-OP-5695: the Euclidean plane is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchPlaneHasStrongly2Homogeneous`: the plane `ℝ × ℝ` is strongly
2-homogeneous. Given distinct points `x₁, x₂` and distinct points `y₁, y₂`, a linear automorphism
`A` of the plane sends `x₂ - x₁` to `y₂ - y₁`, and the affine map `z ↦ y₁ + A (z - x₁)` is a
homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. A standard argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5695

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5695 holds: the Euclidean plane is strongly 2-homogeneous, by affine maps. -/
theorem proved : FrontierMined.PartialMatchPlaneHasStrongly2Homogeneous :=
  Solutions.LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual (ℝ × ℝ)

end TopologyByExample.OpenProblems.Solutions.TbeOp5695
