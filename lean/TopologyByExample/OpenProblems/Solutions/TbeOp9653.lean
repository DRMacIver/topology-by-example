/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.OmegaOneTailPoint

/-!
# TBE-OP-9653

TBE-OP-9653 has a positive answer: `TailSpace` is a locally compact P-space that is not locally path
connected. The proof uses `TopologyByExample.Spaces.OmegaOneTailPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9653

open TopologyByExample.OmegaOneTailPoint

/-- TBE-OP-9653 has a positive answer: `TailSpace` is a locally compact P-space that is not locally
path connected. -/
theorem curated100Frontier9653 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9653 :=
  ⟨TailSpace, inferInstance, inferInstance, inferInstance, TailSpace.notLocallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9653
