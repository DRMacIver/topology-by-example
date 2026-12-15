/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CosetNoetherian

/-!
# TBE-OP-10599

A homogeneous Noetherian space that is not separable.

The witness and lemmas are in `TopologyByExample.CosetNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CosetNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10599

/-- Resolution of `TBE-OP-10599`: a homogeneous Noetherian space that is not separable. -/
theorem curated100Frontier10599 : Curated100Frontier10599 :=
  ⟨CS, inferInstance, inferInstance, inferInstance, not_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10599
