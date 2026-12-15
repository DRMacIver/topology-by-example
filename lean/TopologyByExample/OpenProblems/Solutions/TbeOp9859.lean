/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.DispersionSetWellFiltered

/-!
# TBE-OP-9859

TBE-OP-9859: no space has a countable dispersion set and unique sequential limits without being
well-filtered. The proof uses `TopologyByExample.Theorems.DispersionSetWellFiltered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9859

open TopologyByExample.DispersionSetWellFiltered

/-- TBE-OP-9859: no space has a countable dispersion set and unique sequential limits without
being well-filtered. -/
theorem not_curated100Frontier9859 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9859 := by
  rintro ⟨X, _, hD, hUS, hWF⟩
  exact hWF (wellFilteredSpace hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp9859
