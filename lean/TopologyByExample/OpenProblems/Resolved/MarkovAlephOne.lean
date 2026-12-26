/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.Consolidated.GeneralLayer017
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.MarkovGrid

/-!
# Distinct Markov and Zariski topologies at the first uncountable cardinal

For TBE-OP-2395 take the countable ordinals as the columns of the grid. They have no
greatest element, but every countable set of them is bounded. This produces an
unconditionally closed set missing a point of its Zariski closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovAlephOne

open MarkovGrid GroupTopologies

/-- A group of size aleph one can have an unconditionally closed nonalgebraic subset. -/
theorem proved : Opit2Ch38To55.DikranjanShakhmatovMinCardZariskiNeqMarkovIsAlephOne := by
  refine ⟨GroupGrid OmegaOne, inferInstance, points OmegaOne,
    (cardinal_groupGrid _).trans OrdinalCardinalities.omegaOne, ?_, ?_⟩
  · intro t ht h₂
    exact isClosed_points (fun _ ↦ OmegaOne.bddAbove_of_countable)
  · intro h
    exact MarkovWitness.Words.not_closed_of_fresh _ one_not_mem fresh
      (isClosed_zariskiTopology_iff.mpr h)

end TopologyByExample.OpenProblems.Solutions.MarkovAlephOne
