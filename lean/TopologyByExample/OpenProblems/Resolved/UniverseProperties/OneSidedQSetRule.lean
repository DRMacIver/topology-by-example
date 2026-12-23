/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.UnseparatedStepsRule
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.OneSidedCodingRow
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules

/-!
# Principles in the model with a `Q`-set and small `𝔡`

The hypotheses which are realised in the models with an uncountable `Q`-set, free sequences and
`𝔡 = ℵ₁`, for both values of `non(ℳ)`, give the principles `J`, `SA` and `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty Forcing.OneSidedCoding

/-- The consistent hypotheses give `J`, `SA` and `B`. -/
theorem principles_of_qSetFreeSequenceHypotheses (h : QSetFreeSequenceHypotheses) :
    J ∧ SA ∧ B :=
  ⟨unseparatedSteps_imp_J h.1.1.2, SA_of_splittingFarHasFreeSequence h.1.1.1,
    B_of_unseparatedSteps h.1.1.1 h.1.1.2⟩

end TopologyByExample.UniversePrinciple
