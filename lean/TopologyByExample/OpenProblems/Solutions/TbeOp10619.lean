/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CantorDoubledFinitePoints

/-!
# A compact totally disconnected space that is not Baire (TBE-OP-10619)

The witness and its properties are in `TopologyByExample.Spaces.CantorDoubledFinitePoints`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CantorDoubledFinitePoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10619

/-- `TBE-OP-10619` has a positive answer. -/
theorem curated100Frontier10619 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10619 := by
  have := compactSpace
  exact ⟨Pt, inferInstance, totallyDisconnectedSpace, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10619
