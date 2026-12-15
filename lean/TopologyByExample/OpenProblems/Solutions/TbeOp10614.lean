/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire

/-!
# Completely regular pseudocompact spaces are Baire spaces (TBE-OP-10614)

A completely regular pseudocompact space is a Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10614

/-- `TBE-OP-10614` has a negative answer: every completely regular pseudocompact space is a Baire
space. -/
theorem not_curated100Frontier10614 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10614 := by
  rintro ⟨X, _, hcr, hp, hb⟩
  exact hb PseudocompactSpace.baireSpace_of_completelyRegular

end TopologyByExample.OpenProblems.Solutions.TbeOp10614
