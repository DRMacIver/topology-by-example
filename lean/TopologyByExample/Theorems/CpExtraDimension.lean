/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpExtraCube
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dimension obstructions from closed Hilbert cubes

For a Hausdorff target containing an arc, weak infinite dimensionality,
countable dimensionality or finite covering dimension of the pointwise
function space forces its Tychonoff domain to be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed cube rules out weak infinite dimensionality. -/
theorem finite_or_totallyPathDisconnected_of_weaklyInfinite (hx : CompletelyRegularSpace X)
    (ht : T1Space X) (hy : T2Space Y)
    (hd : WeaklyInfiniteDimensionalSpace (PointwiseFunctionSpace X Y)) :
    Finite X ∨ TotallyPathDisconnectedSpace Y := by
  refine or_iff_not_imp_left.mpr fun hf ↦ by_contra fun hp ↦ ?_
  have : Infinite X := not_finite_iff_infinite.mp hf
  obtain ⟨_, he⟩ := closedHilbertCube (X := X) hp
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding he)

/-- Countable dimensionality passes to the Hilbert cube and there would
imply weak infinite dimensionality. -/
theorem finite_or_totallyPathDisconnected_of_countableDimensional (hx : CompletelyRegularSpace X)
    (ht : T1Space X) (hy : T2Space Y)
    (hd : CountableDimensionalSpace (PointwiseFunctionSpace X Y)) :
    Finite X ∨ TotallyPathDisconnectedSpace Y := by
  refine or_iff_not_imp_left.mpr fun hf ↦ by_contra fun hp ↦ ?_
  have : Infinite X := not_finite_iff_infinite.mp hf
  obtain ⟨_, he⟩ := closedHilbertCube (X := X) hp
  have : CountableDimensionalSpace (ℕ → unitInterval) :=
    countableDimensionalSpace_of_isEmbedding he.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- A closed cube rules out finite covering dimension. -/
theorem finite_or_totallyPathDisconnected_of_finiteDimensional (hx : CompletelyRegularSpace X)
    (ht : T1Space X) (hy : T2Space Y)
    (hd : FiniteDimensionalSpace (PointwiseFunctionSpace X Y)) :
    Finite X ∨ TotallyPathDisconnectedSpace Y := by
  refine or_iff_not_imp_left.mpr fun hf ↦ by_contra fun hp ↦ ?_
  have : Infinite X := not_finite_iff_infinite.mp hf
  obtain ⟨_, he⟩ := closedHilbertCube (X := X) hp
  exact not_finiteDimensionalSpace_hilbertCube (finiteDimensionalSpace_of_isClosedEmbedding he)

end TopologyByExample.PointwiseFunctionSpace
