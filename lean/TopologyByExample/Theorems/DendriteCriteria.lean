/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.DendriteLocal
public import TopologyByExample.Theorems.DendriteRecognition

/-!
# Global and local recognition of dendrites

For a normal Hausdorff space of dimension at most one, finite fundamental
groups and vanishing first homology each characterise the absence of circles.
In the locally path connected case finite generation also supplies a basis of
simply connected neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.DendriteCriteria

variable {X : Type*} [TopologicalSpace X]

section Separated

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- A fixed point for every self-map precludes nonzero first homology. -/
theorem trivial_of_fpp [FixedPointProperty X] : TrivialFirstHomologySpace X :=
  (PolishSpaces.no_circle_of_fpp (X := X)).trivialFirstHomology

/-- Vanishing rational homology precludes nonzero integral first homology. -/
theorem trivial_of_rational [h : RationallyAcyclicSpace X] : TrivialFirstHomologySpace X :=
  (PolishSpaces.no_circle_of_vanishing ℚ (h.vanish 1 le_rfl)).trivialFirstHomology

/-- If first homology vanishes, each fundamental group is finite. -/
theorem finite_of_trivial [h : TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  (PolishSpaces.no_circle_of_vanishing ℤ h.out).finiteFundamentalGroup

/-- If all fundamental groups are finite, first homology vanishes. -/
theorem trivial_of_finite [FiniteFundamentalGroupSpace X] : TrivialFirstHomologySpace X :=
  (PolishSpaces.no_circle_of_finite_pi (X := X)).trivialFirstHomology

/-- Finite fundamental groups in dimension at most one are trivial. -/
theorem torsionFree_of_finite [FiniteFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  (PolishSpaces.no_circle_of_finite_pi (X := X)).torsionFreeFundamentalGroup

/-- When the fundamental groups are finite the higher homotopy groups vanish. -/
theorem aspherical_of_finite [FiniteFundamentalGroupSpace X] : AsphericalSpace X :=
  (PolishSpaces.no_circle_of_finite_pi (X := X)).aspherical

/-- Finite generation of integral homology gives semilocal simple connectivity. -/
theorem semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  LocalHomotopy.semiSimple_of_local_no_circle
    (PolishSpaces.locally_no_circle_of_finite_first_homology ℤ (h.fg 1))

/-- Euler characteristic zero gives semilocal simple connectivity. -/
theorem semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] : LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact LocalHomotopy.semiSimple_of_local_no_circle
    (PolishSpaces.locally_no_circle_of_finite_first_homology ℚ (hfg 1))

/-- Finite generation of the fundamental group suffices in a path connected space. -/
theorem semiSimple_of_fg_pi [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    LocalHomotopy.SemiSimple X := by
  apply LocalHomotopy.semiSimple_of_local_no_circle
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact PolishSpaces.locally_no_circle_of_fg_pi x

/-- Abelian fundamental group suffices in a path connected space. -/
theorem semiSimple_of_abelian [PathPreconnectedSpace X] [AbelianFundamentalGroupSpace X] :
    LocalHomotopy.SemiSimple X := by
  apply LocalHomotopy.semiSimple_of_local_no_circle
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact PolishSpaces.locally_no_circle_of_abelian x

end Separated

variable [MetrizableSpace X] [DimAtMostOneSpace X] [PreconnectedSpace X]

/-- The fixed-point property for a Peano continuum follows from vanishing first homology. -/
theorem fixedPoint_of_trivial [CompactSpace X] [LocallyConnectedSpace X]
    [h : TrivialFirstHomologySpace X] (hne : ¬IsEmpty X) : FixedPointProperty X := by
  have := not_isEmpty_iff.mp hne
  exact (PolishSpaces.no_circle_of_vanishing ℤ h.out).fixedPointProperty

/-- The contraction criterion does not require compactness or completeness. -/
theorem contractible_of_trivial [LocallyPathConnectedSpace X] [SeparableSpace X]
    [h : TrivialFirstHomologySpace X] (hne : ¬IsEmpty X) : ContractibleSpace X := by
  have := not_isEmpty_iff.mp hne
  have : ConnectedSpace X := ⟨inferInstance⟩
  exact (PolishSpaces.no_circle_of_vanishing ℤ h.out).contractibleSpace

end TopologyByExample.DendriteCriteria
