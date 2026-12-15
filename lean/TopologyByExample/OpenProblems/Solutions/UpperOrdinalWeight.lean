/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.PairDensity
import TopologyByExample.ForbiddenTriples.Cardinals
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Weight of a well order with the upper topology

Upper sets of a well order are nested and compact. The initial ordinal of the
successor of the continuum has no dense subset of size at most continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UpperOrdinalWeight

open FrontierMined

/-- Complete normality and the countable chain condition allow weight above the continuum. -/
theorem op8527 : Curated100Frontier8527 :=
  (by
    have := UpperSetSupercontinuumOrdinal.hereditarilyConnected
    exact ⟨UpperSetSupercontinuumOrdinal.Space, inferInstance, inferInstance,
      countableChainCondition_of_preirreducibleSpace,
      fun hw ↦ ForbiddenTriples.c2_1 _ hw UpperSetSupercontinuumOrdinal.not_smallDensity⟩)

/-- Even hereditary Lindelöfness is possible. -/
theorem op8562 : Curated100Frontier8562 :=
  (by
    have := UpperSetSupercontinuumOrdinal.hereditarilyConnected
    exact ⟨UpperSetSupercontinuumOrdinal.Space, inferInstance, inferInstance,
      SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian,
      fun hw ↦ ForbiddenTriples.c2_1 _ hw UpperSetSupercontinuumOrdinal.not_smallDensity⟩)

end TopologyByExample.OpenProblems.Solutions.UpperOrdinalWeight
