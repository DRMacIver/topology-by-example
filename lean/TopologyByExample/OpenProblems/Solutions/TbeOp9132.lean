/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.MadFamilySpace

/-!
# A hereditarily separable space with unique sequential limits of cardinality above `2 ^ 𝔠`
(TBE-OP-9132)

The witness and its properties are in `TopologyByExample.Spaces.MadFamilySpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.MadFamilySpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9132

/-- TBE-OP-9132 holds: there is a hereditarily separable space with unique sequential limits
whose cardinality exceeds `2 ^ 𝔠`. -/
theorem curated100Frontier9132 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9132 :=
  ⟨MadSpace (Set (Set ℝ)), inferInstance, hereditarilySeparableSpace,
    uniqueSequentialLimitsSpace, not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9132
