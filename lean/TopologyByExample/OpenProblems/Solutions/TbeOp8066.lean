/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.ThetaSpace

/-!
# TBE-OP-8066

A KC, locally path-connected space that is not Hausdorff.

The witness and lemmas are in `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ThetaSpace TopologyByExample.ThetaSpace.TP

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8066

/-- `TBE-OP-8066`: a KC, locally path-connected space that is not Hausdorff. -/
theorem curated100Frontier8066 : Curated100Frontier8066 :=
  ⟨TP (cocountable : Filter ℝ), inferInstance, kcSpace cocountable_compl_mem, inferInstance,
    @not_t2Space _ _ cocountable_neBot⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8066
