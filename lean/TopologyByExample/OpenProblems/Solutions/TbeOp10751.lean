/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CocountableLeafSpace

/-!
# TBE-OP-10751

TBE-OP-10751: there is a P-space with the fixed-point property that is not path connected. The proof
uses `TopologyByExample.Spaces.CocountableLeafSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10751

open TopologyByExample.CocountableLeafSpace

/-- TBE-OP-10751: there is a P-space with the fixed-point property that is not path connected. -/
theorem curated100Frontier10751 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10751 :=
  ⟨Pt, inferInstance, inferInstance, inferInstance, fun h ↦ not_joined (h.joined _ _)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10751
