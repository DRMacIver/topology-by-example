/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CosetNoetherian

/-!
# TBE-OP-9539

A homogeneous Noetherian space without countable tightness.

The witness and lemmas are in `TopologyByExample.CosetNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CosetNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9539

/-- Resolution of `TBE-OP-9539`: a homogeneous Noetherian space without countable tightness. -/
theorem curated100Frontier9539 : Curated100Frontier9539 :=
  ⟨CS, inferInstance, inferInstance, inferInstance, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9539
