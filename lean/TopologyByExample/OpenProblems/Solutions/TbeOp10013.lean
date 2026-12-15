/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.UltrafilterCorkscrewTree

/-!
# A strongly connected Hausdorff space containing `βℕ` (TBE-OP-10013)

The ultrafilter corkscrew tree over `βℕ` is Hausdorff and strongly connected (every continuous
real-valued function is constant), and its stage-`0` copy of the base is a closed embedding of
`βℕ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10013

open OpenProblems.FrontierMined

/-- TBE-OP-10013: some Hausdorff, strongly connected space contains a copy of `βℕ`. -/
theorem curated100Frontier10013 : Curated100Frontier10013 :=
  ⟨UltrafilterCorkscrewTree (Ultrafilter ℕ), inferInstance,
    ⟨⟨_, UltrafilterCorkscrewTree.isClosedEmbedding_base.isEmbedding⟩⟩,
    UltrafilterCorkscrewTree.stronglyConnectedSpace, UltrafilterCorkscrewTree.t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10013
