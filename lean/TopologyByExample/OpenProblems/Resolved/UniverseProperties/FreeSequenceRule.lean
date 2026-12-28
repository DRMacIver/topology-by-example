/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.Certificate
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TightnessRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Sequential compactness from a consistent hypothesis

The hypothesis `FreeSequenceHypotheses`, which is consistent with ZFC, implies that completely
normal compact Hausdorff spaces are sequentially compact, and that countably tight compact
Hausdorff spaces are.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty Forcing.SequentialModels

/-- The consistent hypothesis gives `E`, `J`, `SA` and `B`. -/
theorem FreeSequenceHypotheses.principles (h : FreeSequenceHypotheses) : E ∧ J ∧ SA ∧ B :=
  have hE : E := E_iff.mpr h.1.2
  have hJ : J := E_imp_J hE
  ⟨hE, hJ, SA_of_splittingFarHasFreeSequence h.1.1, B_of_splittingFarHasFreeSequence h.1.1 hJ⟩

end TopologyByExample.UniversePrinciple
