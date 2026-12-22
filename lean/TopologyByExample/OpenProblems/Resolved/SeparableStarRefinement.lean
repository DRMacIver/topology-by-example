/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.TinyBundle012

/-!
# Two obstructions on separable perfectly normal spaces

Lindelöfness and full T₄ coincide here by paracompactness in one direction
and the star refinement argument in the other.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SeparableStarRefinement

open FrontierMined

/-- TBE-OP-4825 and TBE-OP-6847 have identical witnesses. -/
public theorem op4825 : OtherPropsFrontier06T6AndSeparableAndNotLindelof ↔
    Curated100Frontier6847 := by
  constructor
  · rintro ⟨X, t, hp, hs, hn⟩
    exact ⟨X, t, hp, hs, fun _ ↦ hn lindelofSpace_of_separableSpace_of_fullyT4Space⟩
  rintro ⟨X, t, hp, hs, hn⟩
  exact ⟨X, t, hp, hs, fun _ ↦ hn fullyT4Space_of_normalSpace_of_paracompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.SeparableStarRefinement
