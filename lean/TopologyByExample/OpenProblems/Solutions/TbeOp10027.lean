/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.SeqReal

/-!
# A hereditarily separable, sequentially discrete space that is not σ-compact (TBE-OP-10027)

The real line refined by deleting sets with countable closure (`TopologyByExample.SeqReal`) is
hereditarily separable and sequentially discrete, and it is not σ-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10027

/-- TBE-OP-10027 holds: a hereditarily separable, sequentially discrete space that is not
σ-compact. -/
theorem curated100Frontier10027 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10027 :=
  ⟨SeqReal, inferInstance, SeqReal.hereditarilySeparableSpace,
    SeqReal.sequentiallyDiscreteSpace, SeqReal.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10027
