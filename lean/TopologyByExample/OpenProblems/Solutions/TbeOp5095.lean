/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5749

/-!
# TBE-OP-5095: a homogeneous space that is neither bihomogeneous nor strongly locally homogeneous

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82`.
The witness is the library's sharp layered space `Spaces.SharpLayeredSpace.X`: it is $T_0$ and
uniquely homogeneous (hence homogeneous), its homeomorphism group is not abelian (library facts),
and it is not bihomogeneous (`TbeOp5749.disproved`). It is not strongly locally homogeneous: a
strongly locally homogeneous, uniquely homogeneous $T_0$ space is discrete, and a discrete uniquely
homogeneous space has abelian homeomorphism group (library theorems).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5095

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5095 holds, witnessed by the sharp layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82 := by
  have : UniquelyHomogeneousSpace Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.unique
  have : T0Space Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.t0Space
  refine ⟨Spaces.SharpLayeredSpace.X, inferInstance, Spaces.SharpLayeredSpace.noncomm,
    TbeOp5749.disproved, HomeoGroups.uniquelyHomogeneous_homogeneous, fun _ ↦ ?_, inferInstance⟩
  have : DiscreteTopology Spaces.SharpLayeredSpace.X :=
    HomeoGroups.slh_uniquelyHomogeneous_t0_discrete
  exact Spaces.SharpLayeredSpace.noncomm HomeoGroups.discrete_uniquelyHomogeneous_abelian

end TopologyByExample.OpenProblems.Solutions.TbeOp5095
