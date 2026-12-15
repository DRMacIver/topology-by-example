/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BoundedHedgehog

/-!
# A locally arc connected submetrizable space without countable tightness (TBE-OP-10703)

The hedgehog `TopologyByExample.BoundedHedgehog.Space` is locally arc connected and submetrizable
but not countably tight.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10703

/-- TBE-OP-10703 has a positive answer. -/
theorem curated100Frontier10703 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10703 :=
  ⟨BoundedHedgehog.Space, inferInstance, BoundedHedgehog.locallyArcConnectedSpace,
    BoundedHedgehog.submetrizableSpace, BoundedHedgehog.notCountablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10703
