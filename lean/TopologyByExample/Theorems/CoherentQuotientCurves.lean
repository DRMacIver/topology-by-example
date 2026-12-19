/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCircleCriteria
public import TopologyByExample.Theorems.CompactCircleSemilocal
public import TopologyByExample.Theorems.CurveHomologyTransfer
public import TopologyByExample.Theorems.FilteredCoincidences
public import TopologyByExample.Theorems.HereditarilyParacompactSober
public import TopologyByExample.Theorems.QuotientSobriety
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Operators.QuotientTests
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.DomainProducts
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.CurveHomologyTransfer
import all TopologyByExample.Theorems.DendriteRecognition
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.QuotientDimensionOne

/-!
# Coherent spaces and the Kolmogorov quotient in dimension one

The Kolmogorov quotient of a finite-dimensional coherent R₀ space is sober.
If compact Hausdorff tests generate the topology, compact sets in the quotient
are closed. This lets us apply the weak Hausdorff results in dimension one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [hr : R0Space X] [hc : CoherentSpace X]

/-- Hereditary paracompactness gives quasi-sobriety when the quotient has unique
sequential limits by the compact coincidence test. -/
theorem quasiSober_of_coherent_wellFiltered_hereditarilyParacompact
    [WellFilteredSpace X] [hp : HereditarilyParacompactSpace X] : QuasiSober X := by
  have := SeparationQuotient.t1Space_iff.mpr hr
  have := coherentSpace_iff.mpr hc
  have : WellFilteredSpace (SeparationQuotient X) :=
    wellFilteredSpace_of_retract mkSection SeparationQuotient.mk continuous_mkSection
      SeparationQuotient.continuous_mk mk_mkSection
  have : CompactTests.KTwoHausdorff (SeparationQuotient X) :=
    kTwoHausdorff_of_t1_coherent_wellFiltered
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) := CompactTests.k2h_us
  have : HereditarilyParacompactSpace (SeparationQuotient X) := by
    refine ⟨fun S ↦ ?_⟩
    have e : IsEmbedding (fun x : S ↦ mkSection x.val) :=
      isEmbedding_mkSection.comp IsEmbedding.subtypeVal
    exact (Homeomorph.paracompactSpace_iff e.toHomeomorph).mpr (hp.out _)
  exact quasiSober_iff.mp HereditarilyParacompactSober.soberSpace.toQuasiSober

variable [hg : CompactlyGeneratedSpace X]

/-- Finite dimension gives sobriety of the quotient, so compact Hausdorff tests
detect closedness of every compact subset there. -/
theorem kc_of_coherent_finiteDimensional [hd : FiniteDimensionalSpace X] :
    KCSpace (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr hr
  have := coherentSpace_iff.mpr hc
  have := QuotientTests.generated_separation.mpr hg
  have := finiteDimensional_iff.mpr hd
  have : SoberSpace (SeparationQuotient X) := soberSpace_of_t1_finiteDimensional
  have : WellFilteredSpace (SeparationQuotient X) := wellFilteredSpace_of_soberSpace
  exact kcSpace_of_t1_coherent_wellFiltered_compactlyGenerated

variable [DimAtMostOneSpace X]

private theorem coherent_weak : WeakHausdorffSpace (SeparationQuotient X) := by
  have : FiniteDimensionalSpace X := PolishSpaces.dimAtMostOne_finiteDimensional
  have := kc_of_coherent_finiteDimensional (X := X)
  exact weakHausdorff_of_kc

/-- Asphericity follows by lifting from the weak Hausdorff quotient. -/
theorem coherent_aspherical : AsphericalSpace X := by
  have := coherent_weak (X := X)
  exact homotopy_of_weakHausdorff.1

/-- All fundamental groups are torsion-free. -/
theorem coherent_torsionFree : TorsionFreeFundamentalGroupSpace X := by
  have := coherent_weak (X := X)
  exact homotopy_of_weakHausdorff.2

/-- Integral homology is torsion-free and vanishes above degree one. -/
theorem coherent_curve : CurveHomology.Conclusion X := by
  have := coherent_weak (X := X)
  have := quotient_dim (X := X)
  exact descend (CurveHomology.of_compact_test CurveHomology.weak_test)

/-- All integral homology groups are torsion-free. -/
theorem coherent_curve_torsionFree : TorsionFreeHomologySpace X :=
  (coherent_curve (X := X)).1

/-- Vanishing first integral homology forces all fundamental groups to be finite. -/
theorem coherent_finite_of_trivial [h : TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X := by
  have := coherent_weak (X := X)
  have := quotient_dim (X := X)
  have := trivialFirstHomologySpace_iff.mpr h
  exact finiteFundamentalGroupSpace_iff.mp DendriteCriteria.weak_finite_of_trivial

/-- Rational acyclicity suffices for the same conclusion. -/
theorem coherent_finite_of_rational [h : RationallyAcyclicSpace X] :
    FiniteFundamentalGroupSpace X := by
  have := coherent_weak (X := X)
  have := quotient_dim (X := X)
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h
  exact finiteFundamentalGroupSpace_iff.mp DendriteCriteria.weak_finite_of_rational

/-- Finite generation in degree one over any nontrivial commutative ring
suffices for semilocal simple connectivity. -/
theorem coherent_semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := coherent_weak (X := X)
  have := quotient_dim (X := X)
  exact DendriteCriteria.semiSimple_of_homotopyEquiv e
    (DendriteCriteria.weak_semiSimple R
      (Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R e 1)))

/-- Finitely generated integral homology excludes arbitrarily small essential loops. -/
theorem coherent_semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  coherent_semiSimple ℤ (h.fg 1)

/-- Euler characteristic zero gives finite-dimensional first rational homology. -/
theorem coherent_semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact coherent_semiSimple ℚ (hfg 1)

/-- For a path connected space, use the abelianization of the fundamental group. -/
theorem coherent_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact coherent_semiSimple ℤ PolishSpaces.fg_first_of_fg_pi x

end TopologyByExample.KolmogorovQuotient
