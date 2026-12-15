/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire

/-!
# Pseudocompact topological groups are Baire spaces (TBE-OP-9546)

Every topological group is uniformizable by its right uniformity, hence completely regular, with
no separation axiom (`TopologyByExample.completelyRegularSpace_of_admitsGroup`), and a
completely regular pseudocompact space is a Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9546

/-- `TBE-OP-9546` has a negative answer: every pseudocompact topological group is a Baire
space. -/
theorem not_curated100Frontier9546 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9546 := by
  rintro ⟨X, _, hG, hP, hB⟩
  have := completelyRegularSpace_of_admitsGroup (X := X)
  exact hB PseudocompactSpace.baireSpace_of_completelyRegular

end TopologyByExample.OpenProblems.Solutions.TbeOp9546
