/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CountableClosureRefinement

/-!
# An anticompact hereditarily separable space that is not hereditarily Lindelöf (TBE-OP-9550)

Choose distinct reals `f α` indexed by the countable ordinals `α < ω₁`. The witness is `ω₁` with the
topology whose basic neighbourhoods of `α` are the sets of `β ≤ α` with `f β` close to `f α` and
outside a set not containing `f α` with countable closure (see
`TopologyByExample.CountableClosureRefinement.Refined`). It is anticompact and, since initial
segments of `ω₁` are countable, hereditarily separable. The closed initial segments `[0, α]` are
open and no countably many of them cover `ω₁`, so the space is not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9550

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-9550 has a positive answer: the refined `ω₁`. -/
theorem curated100Frontier9550 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9550 :=
  ⟨RefinedOmegaOne, inferInstance, Refined.anticompactSpace omegaOneEmbedding.injective,
    Refined.hereditarilySeparableSpace omegaOneEmbedding.injective fun d ↦
      (OmegaOne.countable_Iio d).mono fun _ hx ↦ not_le.1 hx,
    fun _ ↦ refinedOmegaOneNotLindelof inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9550
