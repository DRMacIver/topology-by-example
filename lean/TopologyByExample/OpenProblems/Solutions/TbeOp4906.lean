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
# A nowhere locally compact Polish space with the fixed-point property

Each open ball contains infinitely many uniformly separated points, since
each rational position along each finite edge supports infinitely many children.
Geometrically decreasing edge lengths give the fixed-point property.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4906

/-- The complete branching tree realizes the required Polish example. -/
theorem proved : FrontierMined.PolishFrontierFppNowhereLocallyCompact :=
  ⟨BranchingTree.Space, inferInstance, inferInstance, inferInstance,
    BranchingTree.fixedPointProperty, BranchingTree.nowhereLocallyCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4906
