/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A closed obstruction to weak infinite dimensionality in the dispersion quotient

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.Spaces.HighDimDispersionPolishSpace

/-- A closed Rubin–Schori–Walsh subspace rules out weak infinite dimensionality. -/
theorem not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace Space :=
  fun _ ↦ rswSpace_not_weaklyInfiniteDimensional
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      isClosedEmbedding_rswEmbedding)

end TopologyByExample.Spaces.HighDimDispersionPolishSpace
