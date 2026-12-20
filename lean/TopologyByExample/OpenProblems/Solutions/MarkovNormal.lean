/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Theorems.FiniteUpperRelative

/-!
# A normal Markov Menger space that is not σ-compact

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open CoverGames

/-- TBE-OP-11461. The upper hyperspace of nonempty finite subsets is ultraconnected. -/
theorem markovNormal : FrontierMined.RankedTriple0834 := by
  have : SigmaRelative IndiscreteIrrationalExtension := indiscrete_irrational
  have : SigmaRelative (FiniteUpper IndiscreteIrrationalExtension) := FiniteUpper.sigmaRelative
  exact ⟨FiniteUpper IndiscreteIrrationalExtension, inferInstance, markov_of_sigmaRelative,
    inferInstance, fun _ ↦ IndiscreteIrrationalExtension.not_sigmaCompactSpace
      FiniteUpper.sigmaCompact_of_upper⟩

end TopologyByExample.OpenProblems.Resolved
