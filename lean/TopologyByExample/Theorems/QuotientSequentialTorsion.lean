/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanQuotientClosures
public import TopologyByExample.Theorems.LocalSimpleNonNormal
public import TopologyByExample.Theorems.QuotientLocalHomotopy
public import TopologyByExample.Theorems.FiniteDimensionTorsion
public import TopologyByExample.Theorems.ClosedCompactSaturations
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.QuotientSobriety

/-!
# Simple neighbourhoods and torsion tests for coherent R₀ spaces

Well-filteredness yields unique sequential limits after identification
of indistinguishable points. With generation by compact Hausdorff tests
it also gives compact closures of all compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.KolmogorovQuotient

open CWComplexes LocalHomotopy

variable {X : Type*} [TopologicalSpace X] [R0Space X] [CoherentSpace X]

/-- Unique limits in the quotient control local homotopies in the presence
of a countable dispersion set. -/
theorem simple_of_filtered [WellFilteredSpace X] [HasCountableDispersionSet X]
    [LocallyPathConnectedSpace X] (h : SemiSimple X) : LocalSimple X := by
  have := unique_of_filtered (X := X)
  have := hasCountableDispersionSet_of (X := X)
  have := locallyPathConnectedSpace_iff.mpr (inferInstance : LocallyPathConnectedSpace X)
  exact localSimple_iff.mp
    (LocalSimpleNonNormal.of_uniqueSequentialLimits_dispersion (semiSimple_iff.mpr h))

/-- The compact saturation of a compact set is closed, giving the compact
simplex closures needed for the path argument. -/
theorem torsion_of_tests [CompactlyGeneratedSpace X] [FiniteDimensionalSpace X]
    [AsphericalSpace X] (hs : SemilocallySimple X) : TorsionFreeFundamentalGroupSpace X := by
  have : QuasiSober X := quasiSober_of_r0_finiteDimensional
  have : WellFilteredSpace X := SatF.wellFilteredSpace_of_quasiSober
  exact CyclicChains.torsionFree_of_paths hs fun _ s ↦
    isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated
      (isCompact_range s.continuous)

end TopologyByExample.KolmogorovQuotient
