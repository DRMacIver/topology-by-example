/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialBRules
public import TopologyByExample.Forcing.SequentialModels.FarRelation

/-!
# Sequential compactness from free sequences of pairs of sets

If every splitting relation between sets of natural numbers has a free sequence of length `ω₁`,
then countably tight compact Hausdorff spaces are sequentially compact. If moreover separable
completely normal compact Hausdorff spaces are countably tight, then completely normal compact
Hausdorff spaces are sequentially compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Free sequences of pairs of sets for all splitting relations give the principle `SA`. -/
theorem SA_of_splittingFarHasFreeSequence (h : SplittingFarHasFreeSequence) : SA :=
  fun _ _ _ _ _ ↦ seqCompactSpace_of_splittingFarHasFreeSequence h

/-- Free sequences of pairs of sets for all splitting relations and the property `J` give the
property `B`. -/
theorem B_of_splittingFarHasFreeSequence (h : SplittingFarHasFreeSequence) (hJ : J) : B :=
  SA_and_J_imp_B (SA_of_splittingFarHasFreeSequence h) hJ

end TopologyByExample.UniversePrinciple
