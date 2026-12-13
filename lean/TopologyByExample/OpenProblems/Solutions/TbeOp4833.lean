/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

/-!
# A completely normal sequentially compact space that is not weakly locally compact

Problem TBE-OP-4833 asks for a completely normal, sequentially compact space that is not weakly
locally compact. Such a space exists in ZFC, and can be taken Hausdorff: the subspace of the
ordinals `α ≤ ω₁ · ω` of countable cofinality, that is, `ω₁ · ω + 1` with the points `ω₁ · (n + 1)`
deleted. It is completely normal as a subspace of a linearly ordered space. It is sequentially
compact (hence countably compact), because a strictly increasing sequence of ordinals converges to
its supremum, which has countable cofinality, and a nonincreasing one is eventually constant. The
point `ω₁ · ω` has no compact neighbourhood: a compact set is closed in the ordinals, and every
neighbourhood of `ω₁ · ω` contains successor ordinals accumulating at a deleted point. See
`TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4833

open TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

/-- **TBE-OP-4833** holds: the ordinals `α ≤ ω₁ · ω` of countable cofinality form a completely
normal (indeed Hausdorff) sequentially compact space that is not weakly locally
compact. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier03T5AndSeqCompactAndNotWlc :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4833
