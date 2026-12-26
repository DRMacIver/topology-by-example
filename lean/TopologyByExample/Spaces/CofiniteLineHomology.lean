/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLineSums
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Spaces.CofiniteSuspension

/-!
# First homology of the double cofinite-point extension

When the single extension is path connected, two copies of it form a
Mayer–Vietoris cover of the double extension. Infinitely many path
components in the old space force infinitely generated first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace CofinitePoint.Double

/-- An obstruction to finite generation of first homology of the double extension. -/
theorem not_moduleFinite {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace (CofinitePoint X)] [Infinite (ZerothHomotopy X)]
    (R : Type) [CommRing R] [Nontrivial R] [IsNoetherianRing R] :
    ¬Module.Finite R (SingularHomology R (CofinitePoint (CofinitePoint X)) 1) := by
  have hi := openEmbedding (X := CofinitePoint X)
  have ho := outer_openEmbedding (X := X)
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range hi.continuous)
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range ho.continuous)
  have := infinite_overlap (X := X)
  exact not_moduleFinite_firstHomology_of_infinite_inter R hi.isOpen_range ho.isOpen_range
    patches_cover

end CofinitePoint.Double

namespace CofiniteLineSums

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D] [Infinite D]

/-- First homology is not finitely generated over any nonzero Noetherian coefficient ring. -/
theorem not_moduleFinite (R : Type) [CommRing R] [Nontrivial R] [IsNoetherianRing R] :
    ¬Module.Finite R (SingularHomology R (Space D) 1) := by
  have := single (D := D)
  have : PathConnectedSpace (CofinitePoint (D × ℝ)) := PathPreconnectedSpace.pathConnectedSpace
  have := infinitely_many_components (D := D)
  exact CofinitePoint.Double.not_moduleFinite R

/-- The first integral homology group does not vanish. -/
theorem not_trivial : ¬TrivialFirstHomologySpace (Space D) := by
  intro h
  have := h.out
  exact not_moduleFinite (D := D) ℤ Module.Finite.of_finite

/-- The first rational homology group does not vanish either. -/
theorem not_rationallyAcyclic : ¬RationallyAcyclicSpace (Space D) := by
  intro h
  have := h.vanish 1 le_rfl
  exact not_moduleFinite (D := D) ℚ Module.Finite.of_finite

/-- Integral homology is not finitely generated. -/
theorem not_fg_homology : ¬FinitelyGeneratedHomologySpace (Space D) :=
  fun h ↦ not_moduleFinite ℤ (h.fg 1)

/-- The first Betti number already prevents a finite Euler characteristic. -/
theorem not_eulerZero : ¬EulerCharacteristicZeroSpace (Space D) :=
  fun h ↦ not_moduleFinite ℚ (h.out.choose_spec.2.1 1)

/-- Finite generation of the fundamental group would pass to its abelianisation. -/
theorem not_fg_pi1 : ¬FinitelyGeneratedFundamentalGroupSpace (Space D) := by
  intro h
  have := injectively (D := D)
  have : PathConnectedSpace (Space D) := PathPreconnectedSpace.pathConnectedSpace
  have := h.out CofinitePoint.point
  exact not_moduleFinite ℤ (moduleFinite_firstHomology_of_fg_pi1 (CofinitePoint.point : Space D))

end TopologyByExample.CofiniteLineSums
