/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5466: locally connected, contractible, countable dispersion set, not rigid, not orderable

We prove
`FrontierMined.PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C`
using `Sweep30F2Witnesses.Triod`, the compact T-shaped subspace of `ℝ × ℝ`. It is Polish,
contractible, locally connected, has the rational points as a countable dispersion set, is not
rigid (via vertical reflection), and is not linearly orderable (it does not embed in `ℝ`).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5466

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5466: `Triod` is a contractible, locally connected, non-rigid, non-linearly-orderable
Polish space with a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C :=
  ⟨Triod, inferInstance, Triod.isCompletelyMetrizableSpace, Triod.contractibleSpace,
    Triod.hasCountableDispersionSet, Triod.not_linearlyOrderable, Triod.locallyConnectedSpace,
    Triod.not_rigidSpace, Triod.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5466
