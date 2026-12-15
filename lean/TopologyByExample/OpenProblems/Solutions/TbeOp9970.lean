/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CountableClosureLine
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

/-!
# A hereditarily separable sequentially discrete space of size continuum (TBE-OP-9970)

The witness is `TopologyByExample.CountableClosureLine.RefinedLine`: the real line refined so that
every set with countable closure may be deleted from a neighbourhood of a point outside it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9970

open TopologyByExample.CountableClosureLine

/-- TBE-OP-9970 has a positive answer: the refined line has cardinality `𝔠`, is hereditarily
separable and is sequentially discrete. -/
theorem curated100Frontier9970 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9970 :=
  ⟨RefinedLine, inferInstance, RefinedLine.mk_eq, RefinedLine.hereditarilySeparableSpace,
    RefinedLine.sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9970
