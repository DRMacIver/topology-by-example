/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhPairs
import TopologyByExample.Theorems.PolishCdhComponents
import TopologyByExample.Theorems.CdhQuasicomponents
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.TinyBundle039

/-!
# Ordered pairs in Polish countable dense homogeneous spaces

Homogeneous CDH spaces either have clopen nontrivial components, where we can
use strong 2-homogeneity, or are totally separated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]

/-- Every homogeneous Polish CDH space is bihomogeneous. -/
public theorem homogeneous_polish_cdh_bihomogeneous [HomogeneousSpace X]
    [CountableDenseHomogeneousSpace X] : BihomogeneousSpace X := by
  by_cases ht : TotallyDisconnectedSpace X
  · have : TotallySeparatedSpace X := CdhStabilizer.totallySeparatedSpace
    have : StronglyTwoHomogeneousSpace X := stronglyTwoHomogeneous_of_totallySeparated
    exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  exact homogeneous_polish_cdh_bihomogeneous_of_openComponents
    (homogeneous_cdh_openComponents ht)

end TopologyByExample.PolishSpaces
