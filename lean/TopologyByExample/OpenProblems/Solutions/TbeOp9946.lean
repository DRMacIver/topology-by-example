/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.LeafChain

/-!
# A completely normal strongly connected space that is not weakly locally compact (TBE-OP-9946)

The leaf chain `TopologyByExample.LeafChain.Pt` is completely normal and strongly connected but not
weakly locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9946

/-- TBE-OP-9946: a chain with uncountably many isolated leaves above each point after the first,
whose open sets meeting the chain omit only countably many leaves, is completely normal and
strongly connected but not weakly locally compact. -/
theorem curated100Frontier9946 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9946 :=
  ⟨LeafChain.Pt, inferInstance, LeafChain.completelyNormalSpace,
    LeafChain.stronglyConnectedSpace, LeafChain.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9946
