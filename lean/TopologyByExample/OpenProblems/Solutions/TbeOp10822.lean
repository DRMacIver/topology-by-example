/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ArcConnectedPSpace

/-!
# TBE-OP-10822

An arc-connected P-space that is not locally path connected.

The witness and lemmas are in `TopologyByExample.ArcConnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ArcConnectedPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10822

/-- Resolution of `TBE-OP-10822`: an arc-connected P-space that is not locally path connected. -/
theorem curated100Frontier10822 : Curated100Frontier10822 :=
  ⟨W, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_locallyConnectedSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10822
