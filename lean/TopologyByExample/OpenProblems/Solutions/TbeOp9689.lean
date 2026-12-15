/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint

/-!
# TBE-OP-9689

TBE-OP-9689: the cone over Bing's Example H has the fixed-point property and is perfectly normal,
but is not fully normal. The proof uses
`TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9689

open TopologyByExample.TotallyDisconnectedConeFixedPoint

/-- TBE-OP-9689: the cone over Bing's Example H has the fixed-point property and is perfectly
normal, but is not fully normal. -/
theorem curated100Frontier9689 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9689 := by
  refine ⟨BingExampleHCone.Space, inferInstance, fixedPointProperty_uniformCone,
    BingExampleHCone.perfectlyNormalSpace, ?_⟩
  rintro ⟨hfull, -⟩
  have := FullyT4Space.paracompactSpace (X := BingExampleHCone.Space)
  exact BingExampleHCone.not_metacompactSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp9689
