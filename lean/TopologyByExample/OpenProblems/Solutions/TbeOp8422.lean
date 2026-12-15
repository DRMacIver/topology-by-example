/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.CantorBranchRefinement

/-!
# A hereditarily Lindelöf refinement of the Cantor topology of weight above `𝔠` (TBE-OP-8422)

The witness and its properties are in `TopologyByExample.Spaces.CantorBranchRefinement`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace
open TopologyByExample.CantorBranchRefinement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8422

/-- TBE-OP-8422: there is a hereditarily Lindelöf Hausdorff space whose weight exceeds `𝔠`. -/
theorem curated100Frontier8422 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8422 :=
  ⟨Node, inferInstance, inferInstance, inferInstance, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8422
