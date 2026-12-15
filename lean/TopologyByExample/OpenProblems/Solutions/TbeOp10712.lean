/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.DSpaceNoConvergentSequence

/-!
# No `T₀` space without injective convergent sequences fails to be a $d$-space (TBE-OP-10712)

Every `T₀` space without a nontrivial convergent sequence is a $d$-space
(`TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10712

/-- `Curated100Frontier10712` is false: every `T₀` space without a nontrivial convergent
sequence is a $d$-space. -/
theorem not_curated100Frontier10712 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10712 := by
  rintro ⟨X, _, _, hD, hS⟩
  exact hD (dSpace_of_not_hasNontrivialConvergentSequence hS)

end TopologyByExample.OpenProblems.Solutions.TbeOp10712
