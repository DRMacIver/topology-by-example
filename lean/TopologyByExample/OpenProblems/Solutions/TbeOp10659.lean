/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BranchTree
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# A hereditarily Lindelöf space of cardinality `𝔠` and weight greater than `𝔠` (TBE-OP-10659)

The witness is `TopologyByExample.BranchTree.Node`: binary strings of length below the least
cardinal `κ` with `𝔠 < 2 ^ κ`, topologised by path complements and Cantor-set code cylinders.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10659

open TopologyByExample.BranchTree

/-- TBE-OP-10659 has a positive answer: the branch tree has cardinality `𝔠`, is
hereditarily Lindelöf, and does not have weight at most `𝔠`. -/
theorem curated100Frontier10659 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10659 :=
  ⟨Node, inferInstance, le_antisymm mk_node_le continuum_le_mk_node, hereditarilyLindelofSpace,
    not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10659
