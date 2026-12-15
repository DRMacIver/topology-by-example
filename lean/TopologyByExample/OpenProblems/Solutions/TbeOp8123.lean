/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.RadialPSpace

/-!
# A radial space without nontrivial convergent sequences is a P-space (TBE-OP-8123)

Radial spaces without nontrivial convergent sequences are P-spaces
(`TopologyByExample.pSpace_of_radial_of_not_hasNontrivialConvergentSequence`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8123

/-- TBE-OP-8123 is false: a radial space with no nontrivial convergent sequence is a P-space. -/
theorem not_curated100Frontier8123 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8123 := by
  rintro ⟨X, _, _, h₁, h₂⟩
  exact h₂ (pSpace_of_radial_of_not_hasNontrivialConvergentSequence h₁)

end TopologyByExample.OpenProblems.Solutions.TbeOp8123
