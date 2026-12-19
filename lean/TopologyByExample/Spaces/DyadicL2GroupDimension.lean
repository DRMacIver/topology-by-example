/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DyadicL2Group
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.TypeStar

/-!
# The dyadic ℓ²-group has covering dimension at most one

The dyadic ℓ²-group embeds isometrically in rational-coordinate Erdős space, which has small
inductive dimension at most one. Small inductive dimension does not increase on subspaces, and a
separable metric space of small inductive dimension at most one has covering dimension at most
one.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Topology

namespace TopologyByExample.DyadicL2Group

/-- The dyadic ℓ²-group has small inductive dimension at most one. -/
theorem hasSmallInductiveDimensionLE_one : HasSmallInductiveDimensionLE DyadicL2Group 1 :=
  isometry_toErdos.isEmbedding.isInducing.hasSmallInductiveDimensionLE
    ErdosSpace.smallInductiveDimensionLE_one

/-- The dyadic ℓ²-group has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace DyadicL2Group :=
  have := hasSmallInductiveDimensionLE_one
  PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one

end TopologyByExample.DyadicL2Group
