/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.WeakDimensionUnion
import TopologyByExample.Theorems.WeakDimensionProduct

/-!
# Dimension of a uniform cone

The positive heights form the product of the base with a countable-dimensional
interval. Adding back the vertex preserves weak infinite dimension in a completely
normal cone. The copy at height one gives the converse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The height-one copy inherits countable dimension. -/
public theorem countableDimensional_base [CountableDimensionalSpace (UniformCone X)] :
    CountableDimensionalSpace X :=
  PolishSpaces.countableDimensionalSpace_of_isEmbedding isEmbedding_base

/-- The height-one copy is closed, so it inherits weak infinite dimension. -/
public theorem weaklyInfiniteDimensional_base [WeaklyInfiniteDimensionalSpace (UniformCone X)] :
    WeaklyInfiniteDimensionalSpace X :=
  PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding isClosedEmbedding_base

/-- A completely normal cone on a weakly infinite-dimensional σ-compact Hausdorff space
is weakly infinite-dimensional. -/
public theorem weaklyInfiniteDimensional [T2Space X] [SigmaCompactSpace X]
    [WeaklyInfiniteDimensionalSpace X] [CompletelyNormalSpace (UniformCone X)] :
    WeaklyInfiniteDimensionalSpace (UniformCone X) := by
  let F : ℕ → Set (UniformCone X)
    | 0 => {apex}
    | _ + 1 => range of
  refine PolishSpaces.weaklyInfiniteDimensional_of_countable_union (F := F) ?_ ?_
  · apply eq_univ_of_forall
    rintro (_ | x)
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    exact mem_iUnion.mpr ⟨1, x, rfl⟩
  rintro (_ | n)
  · exact PolishSpaces.weaklyInfiniteDimensional_of_subsingleton
      (X := ({apex} : Set (UniformCone X)))
  have : EmbeddableInRealLine ConeHeight := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace ConeHeight :=
    PolishSpaces.embeddableInRealLine_countableDimensional
  have : CompletelyNormalSpace (X × ConeHeight) :=
    (isOpenEmbedding_of (X := X)).isEmbedding.completelyNormalSpace
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
    isOpenEmbedding_of.isEmbedding.toHomeomorph).mp
      PolishSpaces.weaklyInfiniteDimensional_prod_countableDimensional

/-- Finite covering dimension passes to the closed height-one copy. -/
public theorem finiteDimensional_base [FiniteDimensionalSpace (UniformCone X)] :
    FiniteDimensionalSpace X :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding isClosedEmbedding_base

end TopologyByExample.UniformCone
