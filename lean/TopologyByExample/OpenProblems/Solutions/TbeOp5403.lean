/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5403: a rigid attachment over the countable metric hedgehog times the unit interval

We prove `PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid` (in `FrontierMined`).
The witness is `RigidHedgehogI`, the rigid dendrite-attachment space over `Hedgehog × I`. It is
Polish, rigid, σ-compact (as a countable union of compact base subsets and attached dendrite
subtrees), and not locally compact (it contains the non-locally-compact closed subspace
`Hedgehog × I`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5403

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5403 holds: a rigid attachment over the countable metric hedgehog times the unit
interval realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid :=
  ⟨Sweep30F1Witnesses.RigidHedgehogI,
    inferInstance,
    Sweep30F1Witnesses.rigidHedgehogI_completelyMetrizable,
    Sweep30F1Witnesses.rigidHedgehogI_not_locallyCompact,
    Sweep30F1Witnesses.rigidHedgehogI_rigid,
    Sweep30F1Witnesses.rigidHedgehogI_separable,
    Sweep30F1Witnesses.rigidHedgehogI_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5403
