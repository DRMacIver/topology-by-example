/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLineSums
public import TopologyByExample.Spaces.CofiniteLineSeparation
public import TopologyByExample.Operators.CofinitePointDimension
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Operators.CofinitePointSize
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Dimension and countability with two cofinite points

A Hausdorff space with two cofinite points adjoined has dimension at most
two. Sums of infinitely many real lines attain the bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open CofinitePoint

/-- Adding two cofinite points to a Hausdorff space gives dimension at most two. -/
theorem CofinitePoint.Double.dimAtMostTwo {X : Type*} [TopologicalSpace X] [T2Space X] :
    CoveringDimLe (CofinitePoint (CofinitePoint X)) 2 := by
  have h (y : CofinitePoint (CofinitePoint X)) : y ∈ ({point} : Set _) ∨ y ∈ range base := by
    cases y with
    | point => exact .inl rfl
    | base x => exact .inr ⟨x, rfl⟩
  simpa only [ncard_singleton] using
    (CofinitePoint.dimAtMostOne (X := X)).out.of_openEmbedding_finite_remainder
      openEmbedding (finite_singleton point) h

namespace CofiniteLineSums

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

/-- Countable dimension is unchanged by the two extra points. -/
theorem countableDimensional : CountableDimensionalSpace (Space D) := by
  have : CountableDimensionalSpace D := PolishSpaces.zeroDimensional_countableDimensional
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := PolishSpaces.embeddableInRealLine_countableDimensional
  exact countableDimensional_iff.mpr
    (countableDimensional_iff.mpr PolishSpaces.prod_countableDimensional)

/-- The covering dimension is finite. -/
theorem finiteDimensional : FiniteDimensionalSpace (Space D) :=
  ⟨2, Double.dimAtMostTwo⟩

variable [Infinite D]

/-- The upper bound on dimension is attained. -/
theorem dimension : CoveringDimLe (Space D) 2 ∧ ¬CoveringDimLe (Space D) 1 :=
  ⟨Double.dimAtMostTwo, fun h ↦ not_dimAtMostOne (D := D) ⟨h⟩⟩

omit [DiscreteTopology D] in
/-- The extra points do not have countable pseudocharacter. -/
theorem not_gdeltaPoints : ¬∀ x : Space D, IsGδ ({x} : Set (Space D)) := by
  intro h
  have : Countable (D × ℝ) := countable_iff.mp (gdeltaPoints_iff.mp h).1
  exact not_countable (Function.Injective.countable (f := (Prod.mk (Classical.arbitrary D) :
    ℝ → D × ℝ)) fun _ _ e ↦ congrArg Prod.snd e)

omit [DiscreteTopology D] in
/-- There is no countable neighbourhood of any point. -/
theorem not_locallyCountable : ¬LocallyCountableSpace (Space D) := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out point
  exact large _ isOpen_interior ⟨_, mem_interior_iff_mem_nhds.mpr hu⟩ (hc.mono interior_subset)

end CofiniteLineSums
end TopologyByExample
