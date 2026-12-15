/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.IrrationalWinding

/-!
# TBE-OP-8526

The irrational winding line is arc connected and homogeneous
but not locally arc connected.

The witness and lemmas are in `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.IrrationalWinding

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8526

/-- `Curated100Frontier8526` holds: the irrational winding line is arc connected and homogeneous
but not locally arc connected. -/
theorem curated100Frontier8526 : OpenProblems.FrontierMined.Curated100Frontier8526 :=
  ⟨Wind, inferInstance, inferInstance, inferInstance, (fun hh ↦ (not_locallyInjectivelyPathConnectedSpace) (@TopologyByExample.LocallyArcConnectedSpace.locallyInjectivelyPathConnectedSpace _ _ hh))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8526
