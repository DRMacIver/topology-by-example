/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.LexOmegaOneRatLowerSets

/-!
# A homogeneous hereditarily separable space that is not hereditarily Lindelöf (TBE-OP-9216)

The witness and its properties are in `TopologyByExample.Spaces.LexOmegaOneRatLowerSets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.LexOmegaOneRatLowerSets

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9216

/-- TBE-OP-9216: there is a homogeneous hereditarily separable space that is not hereditarily
Lindelöf. -/
theorem curated100Frontier9216 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9216 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_hereditarilyLindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9216
