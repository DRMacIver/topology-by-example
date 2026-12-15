/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.TwoBottomChains

/-!
# A hereditarily paracompact meagre space that is not coherent (TBE-OP-11138)

The witness and its properties are in `TopologyByExample.Spaces.TwoBottomChains`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.TwoBottomChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11138

/-- TBE-OP-11138 holds: there is a hereditarily paracompact space that is not coherent and is
meagre in itself. -/
theorem curated100Frontier11138 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11138 :=
  ⟨Pt, inferInstance, hereditarilyParacompactSpace, not_coherentSpace,
    fun h ↦ h isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11138
