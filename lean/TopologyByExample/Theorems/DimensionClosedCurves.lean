/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCurves
public import TopologyByExample.Theorems.DispersionMinimal
public import TopologyByExample.Theorems.DimensionSpecializations
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Spaces.LeafBundle011
import TopologyByExample.Theorems.CurveHomologyTransfer
import TopologyByExample.Theorems.CWCompact1D
import all TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.DispersionHomotopyQuotient
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.QuotientPseudoNormal
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.WeakNoCircle

/-!
# Closed points in countably metacompact pseudonormal spaces

Countable dimension in a T₀ space gives a closed specialisation of every point.
The resulting retraction preserves the covering dimension bound.

A countable dispersion set instead gives closed specialisations in the
Kolmogorov quotient. Its closed points inherit a countable dispersion set,
so the compact tests for this case need no covering dimension hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DimensionClosedCurves

open ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X] [PseudonormalSpace X]

section Dimension

variable [CountableDimensionalSpace X] [T0Space X]

/-- Countable dimension provides the closed specialisations needed for the retraction. -/
theorem dimension_retraction : Nonempty (ClosedPointRetraction X) := by
  apply ClosedPointRetraction.of_pseudonormal
  intro x
  obtain ⟨p, hp, hx⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hx, hp⟩

/-- The closed points form a Hausdorff space of the same homotopy type, inheriting
any bound of one on covering dimension. -/
theorem dimension_model :
    T2Space (Points X) ∧ Nonempty (ContinuousMap.HomotopyEquiv X (Points X)) ∧
      (DimAtMostOneSpace X → DimAtMostOneSpace (Points X)) := by
  obtain ⟨r⟩ := dimension_retraction (X := X)
  exact ⟨r.t2, ⟨r.homotopyEquiv⟩, fun _ ↦ r.dimAtMostOne⟩

variable [DimAtMostOneSpace X]

/-- All higher homotopy groups vanish. -/
theorem dimension_aspherical : AsphericalSpace X :=
  (dimension_retraction (X := X)).some.aspherical

/-- At every basepoint the fundamental group is torsion-free. -/
theorem dimension_torsionFree : TorsionFreeFundamentalGroupSpace X :=
  (dimension_retraction (X := X)).some.torsionFreeFundamentalGroup

/-- All integral homology groups are torsion-free. -/
theorem dimension_torsionFreeHomology : TorsionFreeHomologySpace X :=
  (dimension_retraction (X := X)).some.torsionFreeHomology

/-- Vanishing first homology forces finite fundamental groups. -/
theorem dimension_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  (dimension_retraction (X := X)).some.finite_of_trivial

/-- Finite generation of first homology over a nonzero ring controls small loops. -/
theorem dimension_semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X :=
  (dimension_retraction (X := X)).some.semiSimple R hf

/-- Finite generation of homology implies semilocal simple connectivity. -/
theorem dimension_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  (dimension_retraction (X := X)).some.semiSimple_of_fg_homology

/-- Euler characteristic zero gives finite-dimensional first rational homology. -/
theorem dimension_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  (dimension_retraction (X := X)).some.semiSimple_of_euler

/-- In the path-connected case a finitely generated fundamental group suffices. -/
theorem dimension_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  (dimension_retraction (X := X)).some.semiSimple_of_fg_pi

end Dimension

section Dispersion

variable [HasCountableDispersionSet X]

/-- Pseudonormality and countable fibres yield a retraction in the Kolmogorov quotient. -/
theorem dispersion_retraction : Nonempty (ClosedPointRetraction (SeparationQuotient X)) := by
  have : PseudonormalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.pseudonormal_of_countable_fibres NetworkMultiplicity.dispersion
  have : CountablyMetacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.countablyMetacompactSpace_iff.mpr inferInstance
  have : HasCountableDispersionSet (SeparationQuotient X) :=
    KolmogorovQuotient.hasCountableDispersionSet_of
  exact ClosedPointRetraction.of_pseudonormal DispersionMinimal.closedPoint

/-- The closed points of the Kolmogorov quotient give a Hausdorff space of the
same homotopy type, still with a countable dispersion set. -/
theorem dispersion_model :
    T2Space (Points (SeparationQuotient X)) ∧
      HasCountableDispersionSet (Points (SeparationQuotient X)) ∧
      Nonempty (ContinuousMap.HomotopyEquiv X (Points (SeparationQuotient X))) := by
  obtain ⟨r⟩ := dispersion_retraction (X := X)
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  refine ⟨r.t2, ?_, ⟨e.trans r.homotopyEquiv⟩⟩
  exact Theorems.DispersionSetOnlyMainClosures.hasCountableDispersionSet_of_continuous_injective
    continuous_subtypeVal Subtype.val_injective KolmogorovQuotient.hasCountableDispersionSet_of

/-- Countable dispersion suffices for asphericity without a dimension bound. -/
theorem dispersion_aspherical : AsphericalSpace X := by
  obtain ⟨hT, hD, ⟨e⟩⟩ := dispersion_model (X := X)
  exact (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).mpr
    DispersionCompact.r1_aspherical

/-- Countable dispersion gives torsion-free fundamental groups at all basepoints. -/
theorem dispersion_torsionFree : TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨hT, hD, ⟨e⟩⟩ := dispersion_model (X := X)
  exact (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    DispersionCompact.r1_torsionFree

/-- Integral homology is torsion-free in every degree. -/
theorem dispersion_torsionFreeHomology : TorsionFreeHomologySpace X := by
  obtain ⟨hT, hD, ⟨e⟩⟩ := dispersion_model (X := X)
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr
    KolmogorovQuotient.r1_dispersion_torsionFree

/-- If first homology vanishes, the fundamental groups are finite. -/
theorem dispersion_finite_of_trivial [ht : TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X := by
  obtain ⟨hT, hD, ⟨e⟩⟩ := dispersion_model (X := X)
  have := (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp ht
  constructor
  intro x
  have := DispersionCompact.r1_finite_of_trivial.out (e x)
  exact Finite.of_injective _ (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).injective

/-- Pull back neighbourhoods on which the inclusion kills every loop. -/
theorem dispersion_semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨hT, hD, ⟨e⟩⟩ := dispersion_model (X := X)
  exact DendriteCriteria.semiSimple_of_homotopyEquiv e
    (DispersionCompact.r1_semiSimple R
      (Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R e 1)))

/-- Finite generation of integral homology implies semilocal simple connectivity. -/
theorem dispersion_semiSimple_of_fg_homology [hf : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  dispersion_semiSimple ℤ (hf.fg 1)

/-- Euler characteristic zero includes finite generation of first rational homology. -/
theorem dispersion_semiSimple_of_euler [he : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := he.out
  exact dispersion_semiSimple ℚ (hfg 1)

/-- In a path-connected space a finitely generated fundamental group suffices. -/
theorem dispersion_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact dispersion_semiSimple ℤ PolishSpaces.fg_first_of_fg_pi x

end Dispersion

end TopologyByExample.DimensionClosedCurves
