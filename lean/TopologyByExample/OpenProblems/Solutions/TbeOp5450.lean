/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5450: Polish space that is not contractible, has the fixed-point property, and is rigid

We prove
`FrontierMined.PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid` using
`Sweep30F2Witnesses.RigidRP2`, the rigid dendrite attachment over `RealProjectivePlane` along a
dense injective sequence. It is compact Polish and inherits the fixed-point property from `ℝP²`,
is rigid because punctured `ℝP²` is connected, and retracts onto the non-contractible space `ℝP²`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5450

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5450: `RigidRP2` is a non-contractible rigid Polish space with the fixed-point
property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid :=
  ⟨RigidRP2, inferInstance, RigidRP2.isCompletelyMetrizableSpace, RigidRP2.not_contractibleSpace,
    RigidRP2.fixedPointProperty, RigidRP2.rigidSpace, RigidRP2.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5450
