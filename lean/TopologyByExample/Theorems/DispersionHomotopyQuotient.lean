/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionHomologyTests
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.CWCompact1D
import all TopologyByExample.Theorems.DendriteRecognition
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Homotopy under countable dispersion in preregular spaces

The Kolmogorov quotient is Hausdorff, retains a countable dispersion set and
is homotopy equivalent to the original space. Consequently the homotopy and
homology tests for spaces with unique sequential limits apply to preregular
spaces as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DispersionCompact

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [R1Space X] [HasCountableDispersionSet X]

private theorem us_quotient {X : Type*} [TopologicalSpace X] [R1Space X] :
    UniqueSequentialLimitsSpace (SeparationQuotient X) :=
  ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩

/-- Preregular spaces with a countable dispersion set are aspherical. -/
theorem r1_aspherical : AsphericalSpace X := by
  have := us_quotient (X := X)
  have := hasCountableDispersionSet_of (X := X)
  exact asphericalSpace_iff.mp aspherical

/-- Preregular spaces with a countable dispersion set have torsion-free fundamental groups. -/
theorem r1_torsionFree : TorsionFreeFundamentalGroupSpace X := by
  have := us_quotient (X := X)
  have := hasCountableDispersionSet_of (X := X)
  exact torsionFreeFundamentalGroupSpace_iff.mp torsionFree

/-- Vanishing first integral homology forces all fundamental groups to be finite. -/
theorem r1_finite_of_trivial [h : TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X := by
  have := us_quotient (X := X)
  have := hasCountableDispersionSet_of (X := X)
  have := trivialFirstHomologySpace_iff.mpr h
  exact finiteFundamentalGroupSpace_iff.mp finite_of_trivial

/-- Rational acyclicity forces all fundamental groups to be finite. -/
theorem r1_finite_of_rational [h : RationallyAcyclicSpace X] :
    FiniteFundamentalGroupSpace X := by
  have := us_quotient (X := X)
  have := hasCountableDispersionSet_of (X := X)
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h
  exact finiteFundamentalGroupSpace_iff.mp finite_of_rational

/-- Passing to the Hausdorff quotient gives a test for semilocal simple connectivity
with arbitrary nontrivial commutative coefficients. -/
theorem r1_semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := us_quotient (X := X)
  have := hasCountableDispersionSet_of (X := X)
  exact DendriteCriteria.semiSimple_of_homotopyEquiv e
    (semiSimple R (Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R e 1)))

/-- Finite generation of integral homology gives semilocal simple connectivity. -/
theorem r1_semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  r1_semiSimple ℤ (h.fg 1)

/-- Vanishing Euler characteristic gives semilocal simple connectivity. -/
theorem r1_semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact r1_semiSimple ℚ (hfg 1)

/-- Finite generation of the fundamental group suffices in the path connected case. -/
theorem r1_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact r1_semiSimple ℤ PolishSpaces.fg_first_of_fg_pi x

end TopologyByExample.DispersionCompact
