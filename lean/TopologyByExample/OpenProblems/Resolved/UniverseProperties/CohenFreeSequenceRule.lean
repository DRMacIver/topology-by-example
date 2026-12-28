/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Row
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TightnessRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Topological properties in the Cohen model with free sequences

The hypothesis `CohenFreeSequenceHypotheses`, which is consistent with ZFC, gives the properties
`E`, `J` and `B` and the principle `SA`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty Forcing.FarRelationRows

/-- The consistent hypothesis gives `E`, `J`, `SA` and `B`. -/
theorem CohenFreeSequenceHypotheses.principles (h : CohenFreeSequenceHypotheses) :
    E ∧ J ∧ SA ∧ B :=
  have hE : E := E_iff.mpr h.1.2
  have hJ : J := E_imp_J hE
  ⟨hE, hJ, SA_of_splittingFarHasFreeSequence h.1.1, B_of_splittingFarHasFreeSequence h.1.1 hJ⟩

end TopologyByExample.UniversePrinciple
