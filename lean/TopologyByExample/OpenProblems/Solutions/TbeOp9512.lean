/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CountableClosureDeleted

/-!
# An anticompact hereditarily separable space of cardinality `𝔠` (TBE-OP-9512)

The witness and its properties are in `TopologyByExample.Spaces.CountableClosureDeleted`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.CountableClosureDeleted

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9512

/-- Resolution of `TBE-OP-9512`: the real line refined by deleting sets with countable closure is
anticompact, has cardinality `𝔠` and is hereditarily separable. -/
theorem curated100Frontier9512 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9512 :=
  ⟨Deleted ℝ, inferInstance, inferInstance, mk_deleted_real, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9512
