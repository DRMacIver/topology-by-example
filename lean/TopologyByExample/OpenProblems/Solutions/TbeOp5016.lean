/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5750

/-!
# TBE-OP-5016: a countably infinite, non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD`.
The witness is the library's sharp layered space `Spaces.SharpLayeredSpace.X`: it is $T_0$,
uniquely homogeneous, and its homeomorphism group is not abelian (library facts) and countable
(`TbeOp5750.proved`). The group is not finite: a space with finite homeomorphism group and finitely
many orbits (here one, by homogeneity) is finite, a finite homogeneous $T_0$ space is discrete,
and a discrete uniquely homogeneous space has abelian homeomorphism group (library theorems).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5016

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5016 holds, witnessed by the sharp layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD := by
  have : UniquelyHomogeneousSpace Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.unique
  have : T0Space Spaces.SharpLayeredSpace.X := Spaces.SharpLayeredSpace.t0Space
  have : HomogeneousSpace Spaces.SharpLayeredSpace.X := HomeoGroups.uniquelyHomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace Spaces.SharpLayeredSpace.X :=
    HomeoGroups.homogeneous_finitelyManyOrbits
  refine ⟨Spaces.SharpLayeredSpace.X, inferInstance, Spaces.SharpLayeredSpace.noncomm,
    TbeOp5750.proved, fun _ ↦ ?_, inferInstance⟩
  have : Finite Spaces.SharpLayeredSpace.X := HomeoGroups.finiteHomeo_finitelyManyOrbits_finite
  have : DiscreteTopology Spaces.SharpLayeredSpace.X := HomeoGroups.finite_t0_homogeneous_discrete
  exact Spaces.SharpLayeredSpace.noncomm HomeoGroups.discrete_uniquelyHomogeneous_abelian

end TopologyByExample.OpenProblems.Solutions.TbeOp5016
