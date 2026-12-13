/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Spaces.LexOmegaOneIntTop

/-!
# TBE-OP-4855: a hereditarily paracompact linearly ordered space need not be first countable

We disprove `SharpnessLinearlyOrderableHparFirstCountable`. The counterexample is the linear
order `ω₁ ×ₗ ℤ` (lexicographic) with a top element `⊤` adjoined, carrying its order topology.

* Every point `(α, n)` other than `⊤` has an immediate predecessor `(α, n - 1)` and an immediate
  successor `(α, n + 1)`, so it is the open interval between them and hence isolated.
* A space with at most one non-isolated point is paracompact: keep one member of the cover
  containing that point and refine the rest of the space into singletons. Every subspace again
  has at most one non-isolated point, so the space is hereditarily paracompact.
* The neighbourhoods `(x, ⊤]` form a base at `⊤`. A countable base would yield countably many
  `x < ⊤`, all bounded by some `y < ⊤` because every countable set of countable ordinals is
  bounded, and then `(y, ⊤]` would contain no member of the base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4855

/-- **TBE-OP-4855** is false: `ω₁ ×ₗ ℤ` with a top point adjoined is a linearly ordered,
hereditarily paracompact space that is not first countable. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessLinearlyOrderableHparFirstCountable :=
  fun h ↦ not_firstCountableTopology
    (h Space ⟨inferInstance, inferInstance⟩ hereditarilyParacompactSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4855
