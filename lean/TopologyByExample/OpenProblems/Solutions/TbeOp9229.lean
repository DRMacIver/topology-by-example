/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BranchTree
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05

/-!
# A biconnected hereditarily Lindelöf space of weight greater than `𝔠` (TBE-OP-9229)

The witness is the closed extension of the branch tree `TopologyByExample.BranchTree.Node`:
a new point is added to every nonempty open set. The tree is totally separated, so its closed
extension has a dispersion point and is biconnected. A subset of the closed extension is the new
point (perhaps) together with a copy of a subset of the tree, so hereditary Lindelöfness passes to
the closed extension, and the weight of the closed extension is that of the tree, greater than `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9229

open TopologyByExample.BranchTree

/-- TBE-OP-9229 has a positive answer: the closed extension of the branch tree is biconnected and
hereditarily Lindelöf, and does not have weight at most `𝔠`. -/
theorem curated100Frontier9229 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9229 := by
  have := totallySeparatedSpace
  have := hereditarilyLindelofSpace
  have : HasDispersionPoint (ClosedExtension Node) :=
    ClosedExtension.hasDispersionPoint_iff.2 inferInstance
  exact ⟨ClosedExtension Node, inferInstance, inferInstance,
    ClosedExtension.lindelof_transfer.2 inferInstance,
    fun h ↦ not_weightAtMostContinuum (GapTransfers.weightAtMostContinuum_closedExtension_iff.1 h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9229
