/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.CountableSupportCoarse

/-!
# A countably compact space with KC square that is not sober (TBE-OP-10479)

The coarsened countably supported ultrafilter space (`TopologyByExample.CountableSupportCoarse`)
is countably compact with a KC square and not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CountableSupportCoarse

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10479

/-- There is a countably compact space with a KC square that is not sober. -/
theorem curated100Frontier10479 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10479 :=
  ⟨Space, coarse, countablyCompactSpace_coarse, kcSquare_coarse, not_soberSpace_coarse⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10479
