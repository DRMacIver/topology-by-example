/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.BiconnectedLimitPointCompactCountablyCompact

/-!
# Biconnected limit point compact spaces are pseudocompact

A biconnected limit point compact space is countably compact, so its continuous
real-valued images are compact and hence bounded.

Extracted from `TopologyByExample.OpenProblems.Solutions.TbeOp8944` (written by Claude Opus 5.5
under the direction of Deklan Webster) by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The deduction from countable compactness was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every biconnected limit point compact space is pseudocompact. -/
theorem pseudocompactSpace_of_biconnectedSpace_of_limitPointCompact [BiconnectedSpace X]
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : PseudocompactSpace X := by
  have := countablyCompactSpace_of_biconnectedSpace_of_limitPointCompact hacc
  exact PseudocompactSpace.of_countablyCompactSpace

end TopologyByExample
