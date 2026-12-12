/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5474: locally connected, contractible, dim ≤ 1, not rigid, not embeddable in `ℝ`

We prove
`FrontierMined.PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F`
using `Sweep30F2Witnesses.Triod`, the compact T-shaped subspace of `ℝ × ℝ`. It is Polish,
contractible, locally connected, has covering dimension at most one, is not rigid (via vertical
reflection), and does not embed in `ℝ` by the intermediate value theorem on its three arms.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5474

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5474: `Triod` is a contractible, locally connected, one-dimensional, non-rigid Polish
space that does not embed in `ℝ`. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F :=
  ⟨Triod, inferInstance, Triod.isCompletelyMetrizableSpace, Triod.contractibleSpace,
    Triod.dimAtMostOneSpace, Triod.not_embeddableInRealLine, Triod.locallyConnectedSpace,
    Triod.not_rigidSpace, Triod.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5474
