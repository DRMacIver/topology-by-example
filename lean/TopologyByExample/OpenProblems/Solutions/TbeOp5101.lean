/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
public import TopologyByExample.Spaces.RealsContinuumPower

/-!
# TBE-OP-5101: not compact-open homeomorphism group, Hausdorff, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable`.
The witness is `RealsContinuumPower ⊕ ℚ`. It is Hausdorff, fails to be metrizable because its
left summand is not first-countable, and fails `CompactOpenHomeoGroup` by reflection to its
right summand `ℚ`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5101

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5101 holds, witnessed by `RealsContinuumPower ⊕ ℚ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable :=
  ⟨RealsContinuumPower ⊕ ℚ, inferInstance,
    not_compactOpenHomeoGroup_sum_right HomeoGroups.rat_not_compactOpenHomeoGroup,
    fun _ ↦ RealsContinuumPower.not_firstCountableTopology
      (Topology.IsEmbedding.inl (X := RealsContinuumPower) (Y := ℚ)).firstCountableTopology,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5101
