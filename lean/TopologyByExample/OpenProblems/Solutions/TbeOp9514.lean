/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CodedOmegaOneDeleted

/-!
# An anticompact hereditarily separable space that is not Lindelöf (TBE-OP-9514)

The witness and its properties are in `TopologyByExample.Spaces.CodedOmegaOneDeleted`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CodedOmegaOneDeleted

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9514

/-- Resolution of `TBE-OP-9514`: the countable ordinals with the topology of
`CodedOmegaOneDeleted.Space` are anticompact
and hereditarily separable and not Lindelöf. -/
theorem curated100Frontier9514 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9514 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9514
