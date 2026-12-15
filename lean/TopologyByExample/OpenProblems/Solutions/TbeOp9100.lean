/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.RankExtensionOrdinalTrace

/-!
# A countably tight space with unique sequential limits that is not well-filtered (TBE-OP-9100)

The witness and its properties are in `TopologyByExample.Spaces.RankExtensionOrdinalTrace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.RankExtensionOrdinalTrace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9100

/-- TBE-OP-9100: there is a countably tight space with unique sequential limits that is not
well-filtered. -/
theorem curated100Frontier9100 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9100 :=
  ⟨Rank, inferInstance, inferInstance, inferInstance, not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9100
