/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.MadIdeal

/-!
# TBE-OP-9256

TBE-OP-9256: there is a hereditarily separable space with KC square and more than `2 ^ 𝔠` points.
The proof uses `TopologyByExample.Spaces.MadIdeal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9256

/-- TBE-OP-9256: there is a hereditarily separable space with KC square and more than `2 ^ 𝔠`
points. -/
theorem curated100Frontier9256 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9256 :=
  ⟨MadIdeal.Space, inferInstance, MadIdeal.hereditarilySeparableSpace, MadIdeal.kcSquare,
    MadIdeal.not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9256
