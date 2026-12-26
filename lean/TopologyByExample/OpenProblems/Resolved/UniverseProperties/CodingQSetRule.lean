/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FreeCodingRow
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.UnseparatedStepsRule
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules

/-!
# Principles in the models with a `Q`-set, free sequences and `non(ℳ) < 𝔡`

The hypotheses which are realised in the model with an uncountable `Q`-set, free sequences
and `non(ℳ) < 𝔡` give the principles `J`, `SA` and `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty Forcing.FarQSetRows

/-- The consistent hypotheses give `J`, `SA` and `B`. -/
theorem principles_of_codingQSetHypotheses (h : CodingQSetHypotheses) : J ∧ SA ∧ B :=
  ⟨unseparatedSteps_imp_J h.1.1.2, SA_of_splittingFarHasFreeSequence h.1.1.1,
    B_of_unseparatedSteps h.1.1.1 h.1.1.2⟩

end TopologyByExample.UniversePrinciple
