/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwisePaths
public import TopologyByExample.Theorems.DimensionSpecializations
public import TopologyByExample.Theorems.PseudonormalPaths
import all TopologyByExample.Theorems.MinimalSeparation
import Mathlib.Tactic.TypeStar

/-!
# Injective paths in countable-dimensional spaces

In a countably metacompact T₀ space of countable dimension, each point
specialises to a closed point. This supplies the closed points needed for
both the pseudonormal and the collectionwise Hausdorff splicing arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.DimensionPathSplicing

variable {X : Type*} [TopologicalSpace X] [T0Space X] [CountablyMetacompactSpace X]
  [CountableDimensionalSpace X] [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X]

/-- The closed singleton in each point closure gives a countable closed test set. -/
theorem pseudonormal [PseudonormalSpace X] : InjectivelyPathConnectedSpace X := by
  refine MinimalSeparation.paths fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨{y}, singleton_nonempty y, countable_singleton y, hy, singleton_subset_iff.mpr hxy⟩

/-- Separating closed specialisations allows splicing at the closure of the diagonal. -/
theorem collectionwise [CollectionwiseHausdorffSpace X] : InjectivelyPathConnectedSpace X := by
  refine CollectionwiseHausdorffSpace.paths_of_closedPoints fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨y, hxy, hy⟩

end TopologyByExample.DimensionPathSplicing
