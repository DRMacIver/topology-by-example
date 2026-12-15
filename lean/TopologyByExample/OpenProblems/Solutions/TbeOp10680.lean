/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.LineWithStickyPoint

/-!
# A contractible space that is neither arc connected nor pseudocompact (TBE-OP-10680)

The real line with a sticky point (`TopologyByExample.LineWithStickyPoint`) is contractible, not
arc connected and not pseudocompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10680

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-10680: a contractible space that is neither arc connected nor pseudocompact. -/
theorem curated100Frontier10680 : Curated100Frontier10680 :=
  ⟨LineWithStickyPoint, inferInstance, LineWithStickyPoint.contractibleSpace,
    fun h ↦ LineWithStickyPoint.not_injectivelyPathConnectedSpace
      (haveI := h; inferInstance),
        LineWithStickyPoint.not_pseudocompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10680
