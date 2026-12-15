/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.PseudocompactBaire

/-!
# No pseudocompact topological group is meagre in itself (TBE-OP-9747)

Every topological group is completely regular (its right uniformity induces its topology), with
no separation axiom, so a pseudocompact topological group is a nonempty Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegularSpace`) and is not meagre in
itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9747

open TopologyByExample.OpenProblems.FrontierMined

/-- **TBE-OP-9747** fails: a pseudocompact topological group is a nonempty Baire space, so it is
not meagre in itself. -/
theorem not_curated100Frontier9747 : ¬ Curated100Frontier9747 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hmeagre⟩
  have : CompletelyRegularSpace X :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace X, rfl⟩
  have : BaireSpace X := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  exact hmeagre (not_isMeagre_of_isOpen isOpen_univ ⟨1, mem_univ _⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp9747
