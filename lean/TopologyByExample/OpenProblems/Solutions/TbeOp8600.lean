/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.RemovableRefinement

/-!
# A countable dense homogeneous, hereditarily separable, non-paracompact space (TBE-OP-8600)

The real line refined by removable sets, `TopologyByExample.RemovableRefinement.Refined`,
is countable dense homogeneous and hereditarily separable but not regular, hence not
hereditarily paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8600

/-- `TBE-OP-8600`: a countable dense homogeneous, hereditarily separable space that is not
hereditarily paracompact. -/
theorem curated100Frontier8600 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8600 :=
  ⟨RemovableRefinement.Refined, inferInstance,
    RemovableRefinement.countableDenseHomogeneousSpace,
    RemovableRefinement.hereditarilySeparableSpace,
    RemovableRefinement.notHereditarilyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8600
