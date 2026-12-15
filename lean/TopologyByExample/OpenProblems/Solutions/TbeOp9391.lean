/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.UniformConeSequentialLimits

/-!
# TBE-OP-9391

TBE-OP-9391: there is a contractible space with unique sequential limits that is not KC. The proof
uses `TopologyByExample.Theorems.UniformConeSequentialLimits`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9391

open TopologyByExample.UniformConeSequentialLimits

/-- TBE-OP-9391: there is a contractible space with unique sequential limits that is not KC. -/
theorem curated100Frontier9391 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9391 := by
  have := OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
  refine ⟨UniformCone OmegaOnePlusOneDoubledEndpoint, inferInstance,
    GapTransfers.contractibleSpace_uniformCone, uniqueSequentialLimitsSpace_uniformCone,
    not_kcSpace_uniformCone fun h ↦ OmegaOnePlusOneDoubledEndpoint.not_coherentSpace ?_⟩
  exact coherentSpace_of_kcSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9391
