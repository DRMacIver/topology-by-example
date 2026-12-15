/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.SeqReal

/-!
# A hereditarily separable, sequentially discrete uncountable space (TBE-OP-9081)

The real line refined by deleting sets with countable closure (`TopologyByExample.SeqReal`) is
hereditarily separable, sequentially discrete and uncountable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9081

/-- TBE-OP-9081 holds: a hereditarily separable, sequentially discrete uncountable space. -/
theorem curated100Frontier9081 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9081 :=
  ⟨SeqReal, inferInstance, SeqReal.hereditarilySeparableSpace,
    SeqReal.sequentiallyDiscreteSpace, SeqReal.not_countable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9081
