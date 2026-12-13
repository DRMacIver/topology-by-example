/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5360: the complete Q-branching metric tree

We prove `PolishSpacesRowMUA3x005NotPunctiformAndHasCountableDispersionSetAndNowherHA347E9` (in
`FrontierMined`). The witness is `OpenProblemFrontierSpaces.CompleteQBranchingTree`, the complete
`ℚ`-branching metric tree. It is Polish, nowhere locally compact, not punctiform (it contains the
root edge `[0, 1]`), and has a countable dispersion set (removing all rational points along all
finite edges leaves a zero-dimensional space). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5360

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5360 holds: the complete Q-branching metric tree realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x005NotPunctiformAndHasCountableDispersionSetAndNowherHA347E9 :=
  ⟨OpenProblemFrontierSpaces.CompleteQBranchingTree,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.qTree_hasCountableDispersionSet,
    OpenProblemFrontierSpaces.completeQBranchingTree_nowhereLocallyCompact,
    Sweep30F1Witnesses.qTree_not_punctiform,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5360
