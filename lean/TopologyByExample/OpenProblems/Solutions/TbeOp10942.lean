/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.HyperfilterSpace

/-!
# TBE-OP-10942

TBE-OP-10942: there is a biconnected space that is not sober and has weight greater than `𝔠`. The
proof uses `TopologyByExample.Spaces.HyperfilterSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10942

/-- TBE-OP-10942: there is a biconnected space that is not sober and has weight greater
than `𝔠`. -/
theorem curated100Frontier10942 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10942 :=
  ⟨HyperfilterSpace.Space, inferInstance, HyperfilterSpace.biconnectedSpace,
    HyperfilterSpace.not_soberSpace,
    HyperfilterSpace.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10942
