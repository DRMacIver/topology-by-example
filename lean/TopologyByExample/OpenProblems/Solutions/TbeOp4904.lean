/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.BranchingTree.FixedPoint
public import TopologyByExample.OpenProblems.Solutions.BranchingTree.Noncompact

/-!
# A non-σ-compact Polish space with the fixed-point property

The complete tree with infinite branching at rational positions is nowhere
locally compact and nonempty, so the Baire category theorem rules out
σ-compactness. Its geometrically decreasing edge lengths force every
continuous self-map to have a fixed point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4904

/-- The complete branching tree realizes the required Polish example. -/
theorem proved : FrontierMined.PolishFrontierFppNotSigmaCompact :=
  ⟨BranchingTree.Space, inferInstance, inferInstance, inferInstance,
    BranchingTree.fixedPointProperty, BranchingTree.not_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4904
