/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CocountableBlockSpace

/-!
# A σ-compact P-space that is not weakly locally compact (TBE-OP-10341)

The space `TopologyByExample.CocountableBlockSpace` is a σ-compact P-space that is not
weakly locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10341

/-- `Curated100Frontier10341` holds: the block space is a σ-compact P-space that is not weakly
locally compact. -/
theorem curated100Frontier10341 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10341 :=
  ⟨CocountableBlockSpace, inferInstance, CocountableBlockSpace.pSpace, inferInstance,
    fun h ↦ CocountableBlockSpace.not_weaklyLocallyCompactSpace h.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10341
