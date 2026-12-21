/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SaturatedRationalGrid
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Countable dimension of the saturated rational grid

The products of the rational and irrational subspaces of the line cover
the plane. Their intersections with the grid are zero-dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.SaturatedRationalGrid

open Topology PolishSpaces

/-- The saturated rational grid inherits countable dimension from the plane. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace E := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

end TopologyByExample.SaturatedRationalGrid
