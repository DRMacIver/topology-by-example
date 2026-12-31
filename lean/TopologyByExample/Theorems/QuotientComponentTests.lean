/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuotientPseudoNormal
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.QuotientCoverTests
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientLocalHomotopy
public import TopologyByExample.Theorems.QuotientFunctionSets
public import TopologyByExample.Theorems.ClosedPointFocalCovers
public import TopologyByExample.Theorems.ClosedPointComponents

/-!
# Open components and separation via the Kolmogorov quotient

Pseudonormality of the Kolmogorov quotient suffices for the closed-point
tests. This covers spaces with countable indistinguishability classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.QuotientComponentTests

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]
  [PseudonormalSpace (SeparationQuotient X)]

omit [PseudonormalSpace (SeparationQuotient X)] in
private theorem local_compact (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    WeaklyLocallyCompactSpace (SeparationQuotient X) ∨ CoreCompactSpace (SeparationQuotient X) :=
  hl.imp weaklyLocallyCompactSpace_iff.mpr QuotientCoverTests.coreCompact_iff.mpr

/-- Real functions and clopen sets pass to the quotient. -/
theorem cwh [StronglyZeroDimensionalSpace X] (h : LocalHomotopy.OpenComponents X)
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    CollectionwiseHausdorffSpace X := by
  have : StronglyZeroDimensionalSpace (SeparationQuotient X) :=
    stronglyZeroDimensional_iff.mpr inferInstance
  exact collectionwiseHausdorffSpace
    (PseudonormalSpace.collectionwiseHausdorff_of_openComponents (local_compact hl)
      (openComponents_iff.mpr h))

/-- Closed points have least clopen neighbourhoods on the quotient. -/
theorem projected [FSpace X] (h : ProjectivelyRothberger X)
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    CollectionwiseHausdorffSpace X := by
  have : FSpace (SeparationQuotient X) := fSpace_iff.mpr inferInstance
  exact collectionwiseHausdorffSpace
    (PseudonormalSpace.collectionwiseHausdorff_of_projectivelyRothberger (local_compact hl)
      (h.image SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk))

/-- With closed compact neighbourhoods the retraction onto closed
points in the quotient yields a disjoint open refinement. -/
theorem ultra [StronglyZeroDimensionalSpace X] (h : LocalHomotopy.OpenComponents X)
    [LocallyRelativelyCompactSpace X] : UltraparacompactSpace X := by
  have : StronglyZeroDimensionalSpace (SeparationQuotient X) :=
    stronglyZeroDimensional_iff.mpr inferInstance
  have : LocallyRelativelyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mpr inferInstance
  exact ultraparacompactSpace_iff.mp
    ((ClosedPointRetraction.of_t0_pseudonormal (X := SeparationQuotient X)).some.ultra_open
      (openComponents_iff.mpr h))

end TopologyByExample.QuotientComponentTests
