/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.LocallyConvex.SeparatingDual
public import TopologyByExample.Spaces.RealDirectSum
import Mathlib.Tactic.TypeStar

/-!
# Affine homeomorphisms of real topological vector spaces

A real topological vector space whose continuous linear functionals separate points is strongly
2-homogeneous: given distinct points `x₁, x₂` and distinct points `y₁, y₂`, a continuous linear
automorphism `A` with `A (x₂ - x₁) = y₂ - y₁` exists, and `z ↦ y₁ + A (z - x₁)` is the required
homeomorphism. We also record the structure of a real topological vector space with separating
dual on `RealDirectSum`, whose coordinate functionals are continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms

open TopologyByExample

/-- A real topological vector space with separating dual is strongly 2-homogeneous: the affine
map `z ↦ y₁ + A (z - x₁)`, with `A` a continuous linear automorphism sending `x₂ - x₁` to
`y₂ - y₁`, is a homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. -/
theorem stronglyTwoHomogeneousSpace_of_separatingDual (E : Type*) [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [SeparatingDual ℝ E] :
    StronglyTwoHomogeneousSpace E := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨A, hA⟩ := SeparatingDual.exists_continuousLinearEquiv_apply_eq (R := ℝ)
    (sub_ne_zero.mpr hx.symm) (sub_ne_zero.mpr hy.symm)
  refine ⟨((Homeomorph.subRight x₁).trans A.toHomeomorph).trans (Homeomorph.addLeft y₁), ?_, ?_⟩
  · simp
  · simp [hA]

namespace RealDirectSum

/-- Scalar multiplication on `RealDirectSum` is jointly continuous. -/
instance instContinuousSMul : ContinuousSMul ℝ RealDirectSum :=
  ⟨TopologyByExample.RealDirectSum.continuous_smul⟩

/-- The `k`-th coordinate functional on `RealDirectSum`, as a continuous linear map. -/
noncomputable def evalCLM (k : ℕ) : RealDirectSum →L[ℝ] ℝ where
  toFun x := x k
  map_add' x y := TopologyByExample.RealDirectSum.add_apply x y k
  map_smul' c x := TopologyByExample.RealDirectSum.smul_apply c x k
  cont := TopologyByExample.RealDirectSum.continuous_eval k

/-- The coordinate functionals separate the points of `RealDirectSum`. -/
instance instSeparatingDual : SeparatingDual ℝ RealDirectSum := by
  refine ⟨fun x hx ↦ ?_⟩
  by_contra h
  push Not at h
  exact hx (TopologyByExample.RealDirectSum.ext fun k ↦ by
    rw [TopologyByExample.RealDirectSum.zero_apply]; exact h (evalCLM k))

end RealDirectSum

end TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms
