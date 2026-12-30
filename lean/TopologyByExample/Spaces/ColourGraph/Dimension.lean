/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.IntervalParts
import TopologyByExample.Theorems.EverySubsetGDeltaDimension
import TopologyByExample.Theorems.CompleteProperties

/-!
# The covering dimension of the dense colour graph is one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- The graph has covering dimension exactly one. -/
theorem dimension : CoveringDimLe Space 1 ∧ ¬ CoveringDimLe Space 0 := by
  refine ⟨dimension_upper.out,fun h ↦ ?_⟩
  have := ultranormal_of_coveringDimLe_zero h
  exact not_strongly_zero_dimensional strong_of_ultranormal

end TopologyByExample.ColourGraph
