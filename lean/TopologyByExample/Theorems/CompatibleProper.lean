/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompatibleWeakDimension
public import TopologyByExample.Theorems.ProperParacompact
import TopologyByExample.Theorems.ProperSecondCountable
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Compatible indices from proper maps to weakly infinite-dimensional spaces

For a proper map with normal paracompact source the closed image is
paracompact. The target may be any weakly infinite-dimensional space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A normal paracompact space mapping properly into any weakly
infinite-dimensional space admits compatible continuous choices. -/
theorem HasCompatibleIndices.of_proper_weaklyInfiniteDimensional
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [ParacompactSpace X]
    [NormalSpace X] [WeaklyInfiniteDimensionalSpace Y] {p : X → Y} (hp : IsProperMap p) :
    HasCompatibleIndices X := by
  have h := proper_rangeFactorization hp
  have : ParacompactSpace (range p) :=
    paracompact_of_proper_surjective h rangeFactorization_surjective
  have : WeaklyInfiniteDimensionalSpace (range p) :=
    PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      hp.isClosed_range.isClosedEmbedding_subtypeVal
  exact WeaklyInfiniteDimensionalSpace.hasCompatibleIndices.of_proper h

end TopologyByExample
