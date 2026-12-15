/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.BiconnectedPSpace

/-!
# TBE-OP-10558

The reals as a discrete set with two extra points form a
biconnected P-space that is not path connected.

The witness and lemmas are in `TopologyByExample.BiconnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.BiconnectedPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10558

/-- `Curated100Frontier10558` holds: the reals as a discrete set with two extra points form a
biconnected P-space that is not path connected. -/
theorem curated100Frontier10558 : OpenProblems.FrontierMined.Curated100Frontier10558 :=
  ⟨PQ, inferInstance, inferInstance, inferInstance, PQ.not_pathPreconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10558
