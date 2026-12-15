/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.CountableClosureRefinement

/-!
# A countable dense homogeneous, hereditarily separable, non-paracompact space (TBE-OP-8465)

The witness is the refined real line `RefinedReal`: the real line with the topology whose basic
neighbourhoods of `x` are the intervals around `x` minus a set not containing `x` with countable
closure. It is hereditarily separable. Every homeomorphism of the real line preserves the sets
with countable closure, hence is a homeomorphism of `RefinedReal`; a dense subset of
`RefinedReal` is dense in the real line; so `RefinedReal` inherits countable dense homogeneity from
the real line. It is Hausdorff but not normal: the closed set `{1 / (n + 1)}` and the point `0`
cannot be separated, because two intervals that meet still meet after deleting countably many
points. A paracompact Hausdorff space is normal, so `RefinedReal` is not paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8465

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-8465 has a positive answer: the refined real line. -/
theorem curated100Frontier8465 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8465 :=
  ⟨RefinedReal, inferInstance, RefinedReal.countableDenseHomogeneousSpace,
    Refined.hereditarilySeparableSpace Function.injective_id fun _ ↦ by simp,
    RefinedReal.notParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8465
