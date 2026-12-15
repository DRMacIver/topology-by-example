/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.EventuallyConstantOmegaOneENat
public import TopologyByExample.Theorems.KCSquare

/-!
# A countably compact space with a KC square that is not a Baire space (TBE-OP-8565)

There is a countably compact space with a KC square that is not a Baire space: the eventually
constant functions `ω₁ → ℕ∞`, with the pointwise topology refined by the open sets of functions
whose eventual value is a natural number at least `n`. It is sequentially compact and Hausdorff,
so its square is Hausdorff and compact subsets of the square are closed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8565

open TopologyByExample.EventuallyConstantOmegaOneENat

/-- TBE-OP-8565: there is a countably compact space with a KC square that is not a Baire
space. -/
theorem curated100Frontier8565 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8565 := by
  have := seqCompactSpace
  have := t25Space
  exact ⟨Pt, inferInstance, inferInstance, kcSquare_of_t2Space, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8565
