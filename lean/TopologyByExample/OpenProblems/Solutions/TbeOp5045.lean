/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.LinearHomeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
public import TopologyByExample.Spaces.RealsContinuumPower

/-!
# TBE-OP-5045: strongly 2-homogeneous, Hausdorff, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable`.
The witness is the continuum power `RealsContinuumPower := unitInterval → ℝ`. It is a Hausdorff
real topological vector space whose coordinate projections separate points, so it is strongly
2-homogeneous via `LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual`, and it
fails first countability and hence is not metrizable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5045

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

private theorem separatingDual_realsContinuumPower : SeparatingDual ℝ RealsContinuumPower := by
  refine ⟨fun x hx ↦ ?_⟩
  by_contra h
  push Not at h
  exact hx (funext fun i ↦ h (ContinuousLinearMap.proj (R := ℝ) i))

/-- TBE-OP-5045 holds, witnessed by `RealsContinuumPower`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable := by
  have _ : SeparatingDual ℝ RealsContinuumPower := separatingDual_realsContinuumPower
  exact ⟨RealsContinuumPower, inferInstance,
    not_metrizableSpace_of_not_firstCountable RealsContinuumPower.not_firstCountableTopology,
    LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual RealsContinuumPower,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5045
