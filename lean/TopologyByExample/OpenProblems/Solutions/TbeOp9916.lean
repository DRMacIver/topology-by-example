/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CountableClosureRefinement

/-!
# A hereditarily separable sequentially discrete space of size `𝔠` (TBE-OP-9916)

The witness is the real line with the topology whose basic neighbourhoods of `x` are the intervals
around `x` minus a set not containing `x` with countable closure. It is hereditarily separable and
sequentially discrete (see `TopologyByExample.CountableClosureRefinement.Refined`), and has
cardinality `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9916

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-9916 has a positive answer: the refined real line. -/
theorem curated100Frontier9916 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9916 :=
  ⟨RefinedReal, inferInstance,
    Refined.hereditarilySeparableSpace Function.injective_id fun _ ↦ by simp,
    Refined.sequentiallyDiscreteSpace Function.injective_id,
    fun h ↦ (lt_irrefl _) (Cardinal.mk_real ▸ h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9916
