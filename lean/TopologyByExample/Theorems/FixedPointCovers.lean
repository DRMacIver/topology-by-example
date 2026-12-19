/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Theorems.MengerClosed
public import TopologyByExample.Theorems.OrbitHeight

/-!
# Closed specialisations from fixed points or finite orbits

The closed points suffice to test open covers in both settings. This gives
closed discrete kernels for neighbourhood assignments and allows compactness
tests by accumulation points without assuming that every point is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem with_empty_exceptions (h : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y) (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ (∅ : Set X) := by
  obtain ⟨y, hy, hxy⟩ := h x
  exact ⟨y, specializes_iff_mem_closure.mp hxy, Or.inl hy⟩

namespace FixedPointProperty

variable [FixedPointProperty X]

private theorem points (x : X) : ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨y, hxy, hy⟩ := closed_specialization x
  exact ⟨y, hy, hxy⟩

/-- The Menger property gives closed discrete kernels. -/
theorem vanDouwen_of_menger (h : CoverGames.Wins .point .fin .sequence X) : VanDouwenDSpace X :=
  VanDouwenDSpace.of_menger_closedPoints points h

/-- A σ-locally finite network gives closed discrete kernels. -/
theorem vanDouwen_of_network [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_network_closedPoints points

/-- In a C-space all closed points together form a kernel. -/
theorem vanDouwen_of_cSpace [CSpace X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_cSpace_closedPoints points

/-- Limit point compactness gives countable compactness. -/
theorem countablyCompact_of_limitPointCompact
    (h : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_empty (with_empty_exceptions points) h

/-- In a meta-Lindelöf space countable extent suffices for Lindelöfness. -/
theorem lindelof_of_countableExtent [MetaLindelofSpace X]
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints countable_empty (with_empty_exceptions points) h

end FixedPointProperty

namespace OrbitCovers

variable [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

/-- Choose a minimal element of each singleton closure. -/
theorem points (x : X) : ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨y, hy, hmin⟩ := exists_specMinimal_of_torsion_finitelyManyOrbits
    (singleton_nonempty x).closure
  refine ⟨y, isClosed_of_closure_subset fun z hz ↦ ?_, specializes_iff_mem_closure.mpr hy⟩
  exact hmin z (closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure hz) hz

/-- The Menger property gives closed discrete kernels. -/
theorem vanDouwen_of_menger (h : CoverGames.Wins .point .fin .sequence X) : VanDouwenDSpace X :=
  VanDouwenDSpace.of_menger_closedPoints points h

/-- A σ-locally finite network gives closed discrete kernels. -/
theorem vanDouwen_of_network [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X :=
  VanDouwenDSpace.of_network_closedPoints points

/-- Limit point compactness gives countable compactness. -/
theorem countablyCompact_of_limitPointCompact
    (h : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_empty (with_empty_exceptions points) h

/-- In a meta-Lindelöf space countable extent suffices for Lindelöfness. -/
theorem lindelof_of_countableExtent [MetaLindelofSpace X]
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints countable_empty (with_empty_exceptions points) h

end OrbitCovers

end TopologyByExample
