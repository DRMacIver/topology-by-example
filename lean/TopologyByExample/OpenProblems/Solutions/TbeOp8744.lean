/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BranchTree
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04

/-!
# A hereditarily Lindelöf totally separated space of weight greater than `𝔠` (TBE-OP-8744)

The witness is `TopologyByExample.BranchTree.Node`: binary strings of length below the least
cardinal `κ` with `𝔠 < 2 ^ κ`, topologised by path complements and Cantor-set code cylinders.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8744

open TopologyByExample.BranchTree

/-- TBE-OP-8744 has a positive answer: the branch tree is hereditarily Lindelöf and
totally separated, and does not have weight at most `𝔠`. -/
theorem curated100Frontier8744 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8744 :=
  ⟨Node, inferInstance, hereditarilyLindelofSpace, totallySeparatedSpace, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8744
