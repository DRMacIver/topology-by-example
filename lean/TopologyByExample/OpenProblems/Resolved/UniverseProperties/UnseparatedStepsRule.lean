/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules
public import TopologyByExample.Forcing.UnseparatedSteps.Basic

/-!
# Two classes of steps of a tower: the rules

If every increasing `ω₁`-tower has two classes of steps with disjoint intervals which no set
separates, then every separable completely normal compact Hausdorff space is countably tight. If
also every splitting relation of being far has a free sequence, then completely normal compact
Hausdorff spaces are sequentially compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule: two classes of steps which no set separates, for each increasing `ω₁`-tower, imply `J`. -/
theorem unseparatedSteps_imp_J (h : UnseparatedSteps) : J :=
  J_iff_library.mpr h.separableCompletelyNormalTightness

/-- Rule: free sequences and two classes of steps which no set separates imply `B`. -/
theorem B_of_unseparatedSteps (hF : SplittingFarHasFreeSequence) (h : UnseparatedSteps) : B :=
  B_of_splittingFarHasFreeSequence hF (unseparatedSteps_imp_J h)

end TopologyByExample.UniversePrinciple
