/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5365: a rigid nowhere locally compact Polish space

We prove `PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid` (in
`FrontierMined`). The witness is `Spaces.RigidNowhereLocallyCompactPolish.Space`, the punctured
product of Baire space with the rigid dendrite. It is Polish, rigid, nowhere locally compact
(hence not locally compact), disconnected (hence neither contractible nor having the fixed-point
property), not locally connected (each connected component lies inside a vertical fiber with empty
interior), and weakly infinite-dimensional (it embeds in `(ℕ → ℕ) × RigidDendrite`, which is
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5365

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5365 holds: a rigid nowhere locally compact Polish space realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid :=
  ⟨Spaces.RigidNowhereLocallyCompactPolish.Space,
    inferInstance,
    Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.rnlcp_not_fpp,
    Sweep30F1Witnesses.rnlcp_not_locallyConnected,
    Spaces.RigidNowhereLocallyCompactPolish.rigidSpace,
    Spaces.RigidNowhereLocallyCompactPolish.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5365
