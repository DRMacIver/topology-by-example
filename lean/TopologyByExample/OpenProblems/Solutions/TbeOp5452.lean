/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5452: connected, not totally path-disconnected, not contractible, rigid Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x101ConnectedAndNotTotallyPathDisconnectedAndNotContraH544DD8`
using `Sweep30F2Witnesses.RigidRP2`, the rigid dendrite attachment over `RealProjectivePlane` along
a dense injective sequence. It is Polish, connected (via the fixed-point property), rigid, not
contractible (retracting onto `ℝP²`), and not totally path-disconnected (containing `ℝP²`).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5452

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5452: `RigidRP2` is a connected, non-contractible, rigid, not totally path-disconnected
Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x101ConnectedAndNotTotallyPathDisconnectedAndNotContraH544DD8 :=
  ⟨RigidRP2, inferInstance, RigidRP2.isCompletelyMetrizableSpace, RigidRP2.preconnectedSpace,
    RigidRP2.not_contractibleSpace, RigidRP2.rigidSpace, RigidRP2.separableSpace,
    RigidRP2.not_totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5452
