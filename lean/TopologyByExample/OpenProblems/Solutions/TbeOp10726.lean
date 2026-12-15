/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ArcConnectedPSpace

/-!
# TBE-OP-10726

An arc-connected P-space that is not locally connected.

The witness and lemmas are in `TopologyByExample.ArcConnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ArcConnectedPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10726

/-- Resolution of `TBE-OP-10726`: an arc-connected P-space that is not locally connected. -/
theorem curated100Frontier10726 : Curated100Frontier10726 :=
  ⟨W, inferInstance, inferInstance, inferInstance, not_locallyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10726
