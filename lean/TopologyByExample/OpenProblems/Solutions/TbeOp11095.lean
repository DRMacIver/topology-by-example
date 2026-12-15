/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.UnitIntervalUpperENat

/-!
# An arc-connected space with the fixed-point property that is not a $d$-space (TBE-OP-11095)

The witness and its properties are in `TopologyByExample.Spaces.UnitIntervalUpperENat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.UnitIntervalUpperENat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11095

/-- `TBE-OP-11095` has a positive answer. -/
theorem curated100Frontier11095 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11095 :=
  ⟨X, inferInstance, injectivelyPathConnectedSpace, fixedPointProperty, not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11095
