/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5428: a rigid attachment over the two-torus

We prove `PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid` (in
`FrontierMined`). The witness is `RigidTorus`, the rigid dendrite-attachment space over the
two-torus `S¹ × S¹`. It is compact metrizable (hence Polish), rigid, path connected, not
contractible (the torus is a retract of `RigidTorus` and `S¹` is not contractible), and not
biconnected (it contains the nondegenerate continuum `S¹ × S¹` without a dispersion point). A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5428

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5428 holds: a rigid attachment over the two-torus realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid :=
  ⟨Sweep30F1Witnesses.RigidTorus,
    inferInstance,
    Sweep30F1Witnesses.rigidTorus_not_biconnected,
    Sweep30F1Witnesses.rigidTorus_completelyMetrizable,
    Sweep30F1Witnesses.rigidTorus_not_contractible,
    Sweep30F1Witnesses.rigidTorus_pathPreconnected,
    Sweep30F1Witnesses.rigidTorus_rigid,
    Sweep30F1Witnesses.rigidTorus_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5428
