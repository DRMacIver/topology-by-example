/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Spaces.SemiregularSequences

/-!
# A semiregular Markov Menger space that is not σ-compact

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open SemiregularSequences CoverGames

/-- TBE-OP-11379. Attach countably many sequences to the indiscrete irrational extension. -/
theorem markovSemiregular : FrontierMined.RankedTriple0555 := by
  have : SigmaRelative IndiscreteIrrationalExtension := indiscrete_irrational
  have : SigmaRelative (Space IndiscreteIrrationalExtension) := sigmaRelative
  exact ⟨Space IndiscreteIrrationalExtension, inferInstance, markov_of_sigmaRelative,
    inferInstance, fun _ ↦ IndiscreteIrrationalExtension.not_sigmaCompactSpace
      closedEmbedding.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Resolved
