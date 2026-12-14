/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6724
public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Further properties of the locally compact sequence space

In this Ψ-space, each nonisolated point is the limit of its own sequence of isolated
points. Two such sequences have finite intersection since their real limits are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi

open FrontierMined DiagonalSequenceLine

/-- The witness space. -/
private abbrev X : Type := DiagonalSequenceLine

private theorem has_zeroDimensional : ZeroDimensionalSpace X := inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace X :=
  inferInstance

private theorem has_locallyCompact : LocallyCompactSpace X := inferInstance

private theorem has_regular : RegularSpace X := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_weaklyLocallyCompact : WeaklyLocallyCompactSpace X :=
  weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem has_locallyRelativelyCompact : LocallyRelativelyCompactSpace X := by
  have := has_regular
  have := has_weaklyLocallyCompact
  exact LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace

private theorem has_scattered : ScatteredSpace X := inferInstance

private theorem has_t0 : T0Space X :=
  inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace X := by
  have := has_t0
  exact inferInstance

private theorem has_semiregular : SemiregularSpace X := by
  have := has_regular
  exact inferInstance

private theorem has_submetrizable : SubmetrizableSpace X := inferInstance

private theorem has_stronglyKc : StronglyKCSpace X :=
  stronglyKC_of_submetrizable

private theorem has_kcSpace : KCSpace X := by
  have := has_stronglyKc
  exact kc_of_stronglyKC

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_urysohn : T25Space X := by
  have := functionallyHausdorffSpace
  exact inferInstance

private theorem has_t2 : T2Space X := by
  have := has_urysohn
  exact inferInstance

private theorem has_kcSquare : KCSquare X := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_cardinalityAtMost2ToC : Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  cardinalityContinuum_atMost cardinality

private theorem has_realcompact : RealcompactSpace X := by
  have := has_completelyRegular
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    has_cardinalityAtMost2ToC

private theorem has_coreCompact : CoreCompactSpace X :=
  coreCompactSpace_of_locallyCompactSpace

private theorem has_totallyDisconnected : TotallyDisconnectedSpace X := by
  have := has_totallySeparated
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem no_containsBetaNat : ¬(ContainsBetaNat X) := by
  intro h
  have := h
  have hneg : ¬(ScatteredSpace X) :=
    SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat
  exact hneg has_scattered

private theorem has_firstCountable : FirstCountableTopology X := inferInstance

private theorem has_frechetUrysohn : FrechetUrysohnSpace X :=
  inferInstance

private theorem has_sequential : SequentialSpace X := by
  have := has_frechetUrysohn
  exact inferInstance

private theorem has_countableTightness : CountablyTightSpace X := by
  have := has_sequential
  exact CompactHausdorff.sequential_countablyTight

private theorem has_radial : RadialSpace X := by
  have := has_frechetUrysohn
  exact CompactHausdorff.frechetUrysohn_radial

/-- TBE-OP-6775 follows from the locally compact sequence space. -/
theorem op6775 : Curated100Frontier6775 :=
  ⟨X, inferInstance, has_completelyRegular, has_locallyCompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-6910 follows from the locally compact sequence space. -/
theorem op6910 : Curated100Frontier6910 :=
  ⟨X, inferInstance, has_locallyRelativelyCompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-7082 follows from the locally compact sequence space. -/
theorem op7082 : Curated100Frontier7082 :=
  ⟨X, inferInstance, has_locallyCompact, has_totallySeparated, not_countablyMetacompactSpace⟩

/-- TBE-OP-7183 follows from the locally compact sequence space. -/
theorem op7183 : Curated100Frontier7183 :=
  ⟨X, inferInstance, has_locallyCompact, has_semiregular, not_countablyMetacompactSpace⟩

/-- TBE-OP-7386 follows from the locally compact sequence space. -/
theorem op7386 : Curated100Frontier7386 :=
  ⟨X, inferInstance, has_semiregular, has_weaklyLocallyCompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-7428 follows from the locally compact sequence space. -/
theorem op7428 : Curated100Frontier7428 :=
  ⟨X, inferInstance, has_kcSpace, has_weaklyLocallyCompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-7429 follows from the locally compact sequence space. -/
theorem op7429 : Curated100Frontier7429 :=
  ⟨X, inferInstance, has_locallyCompact, has_uniqueSequentialLimits,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-7435 follows from the locally compact sequence space. -/
theorem op7435 : Curated100Frontier7435 :=
  ⟨X, inferInstance, has_kcSquare, has_weaklyLocallyCompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-7512 follows from the locally compact sequence space. -/
theorem op7512 : Curated100Frontier7512 :=
  ⟨X, inferInstance, has_uniqueSequentialLimits, has_weaklyLocallyCompact,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-7643 follows from the locally compact sequence space. -/
theorem op7643 : Curated100Frontier7643 :=
  ⟨X, inferInstance, has_locallyCompact, has_submetrizable, not_countablyMetacompactSpace⟩

/-- TBE-OP-7745 follows from the locally compact sequence space. -/
theorem op7745 : Curated100Frontier7745 :=
  ⟨X, inferInstance, has_locallyCompact, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-7814 follows from the locally compact sequence space. -/
theorem op7814 : Curated100Frontier7814 :=
  ⟨X, inferInstance, has_locallyCompact, has_realcompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-7923 follows from the locally compact sequence space. -/
theorem op7923 : Curated100Frontier7923 :=
  ⟨X, inferInstance, has_coreCompact, has_semiregular, not_countablyMetacompactSpace⟩

/-- TBE-OP-8214 follows from the locally compact sequence space. -/
theorem op8214 : Curated100Frontier8214 :=
  ⟨X, inferInstance, has_totallyPathDisconnected, has_weaklyLocallyCompact,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-8301 follows from the locally compact sequence space. -/
theorem op8301 : Curated100Frontier8301 :=
  ⟨X, inferInstance, has_coreCompact, has_uniqueSequentialLimits, not_countablyMetacompactSpace⟩

/-- TBE-OP-8482 follows from the locally compact sequence space. -/
theorem op8482 : Curated100Frontier8482 :=
  ⟨X, inferInstance, has_locallyCompact, has_totallyPathDisconnected,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-8492 follows from the locally compact sequence space. -/
theorem op8492 : Curated100Frontier8492 :=
  ⟨X, inferInstance, has_locallyCompact, has_totallyDisconnected, not_countablyMetacompactSpace⟩

/-- TBE-OP-8674 follows from the locally compact sequence space. -/
theorem op8674 : Curated100Frontier8674 :=
  ⟨X, inferInstance, has_totallyDisconnected, has_weaklyLocallyCompact,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-8827 follows from the locally compact sequence space. -/
theorem op8827 : Curated100Frontier8827 :=
  ⟨X, inferInstance, has_regular, has_submetrizable, not_countablyMetacompactSpace⟩

/-- TBE-OP-8841 follows from the locally compact sequence space. -/
theorem op8841 : Curated100Frontier8841 :=
  ⟨X, inferInstance, has_completelyRegular, has_submetrizable, not_countablyMetacompactSpace⟩

/-- TBE-OP-9008 follows from the locally compact sequence space. -/
theorem op9008 : Curated100Frontier9008 :=
  ⟨X, inferInstance, has_realcompact, no_containsBetaNat, not_countablyMetacompactSpace⟩

/-- TBE-OP-9215 follows from the locally compact sequence space. -/
theorem op9215 : Curated100Frontier9215 :=
  ⟨X, inferInstance, has_semiregular, has_submetrizable, not_countablyMetacompactSpace⟩

/-- TBE-OP-9479 follows from the locally compact sequence space. -/
theorem op9479 : Curated100Frontier9479 :=
  ⟨X, inferInstance, has_frechetUrysohn, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-9684 follows from the locally compact sequence space. -/
theorem op9684 : Curated100Frontier9684 :=
  ⟨X, inferInstance, has_countableTightness, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-9722 follows from the locally compact sequence space. -/
theorem op9722 : Curated100Frontier9722 :=
  ⟨X, inferInstance, has_firstCountable, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-9751 follows from the locally compact sequence space. -/
theorem op9751 : Curated100Frontier9751 :=
  ⟨X, inferInstance, has_coreCompact, has_totallyPathDisconnected,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-9959 follows from the locally compact sequence space. -/
theorem op9959 : Curated100Frontier9959 :=
  ⟨X, inferInstance, has_sequential, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-10017 follows from the locally compact sequence space. -/
theorem op10017 : Curated100Frontier10017 :=
  ⟨X, inferInstance, has_countableTightness, has_realcompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-10044 follows from the locally compact sequence space. -/
theorem op10044 : Curated100Frontier10044 :=
  ⟨X, inferInstance, has_frechetUrysohn, has_realcompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-10251 follows from the locally compact sequence space. -/
theorem op10251 : Curated100Frontier10251 :=
  ⟨X, inferInstance, has_firstCountable, has_realcompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-10254 follows from the locally compact sequence space. -/
theorem op10254 : Curated100Frontier10254 :=
  ⟨X, inferInstance, has_submetrizable, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-10464 follows from the locally compact sequence space. -/
theorem op10464 : Curated100Frontier10464 :=
  ⟨X, inferInstance, has_realcompact, has_submetrizable, not_countablyMetacompactSpace⟩

/-- TBE-OP-10465 follows from the locally compact sequence space. -/
theorem op10465 : Curated100Frontier10465 :=
  ⟨X, inferInstance, has_submetrizable, has_totallyDisconnected, not_countablyMetacompactSpace⟩

/-- TBE-OP-10501 follows from the locally compact sequence space. -/
theorem op10501 : Curated100Frontier10501 :=
  ⟨X, inferInstance, has_realcompact, has_sequential, not_countablyMetacompactSpace⟩

/-- TBE-OP-10707 follows from the locally compact sequence space. -/
theorem op10707 : Curated100Frontier10707 :=
  ⟨X, inferInstance, has_radial, has_realcompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-10708 follows from the locally compact sequence space. -/
theorem op10708 : Curated100Frontier10708 :=
  ⟨X, inferInstance, has_submetrizable, has_totallySeparated, not_countablyMetacompactSpace⟩

/-- TBE-OP-10797 follows from the locally compact sequence space. -/
theorem op10797 : Curated100Frontier10797 :=
  ⟨X, inferInstance, has_radial, has_zeroDimensional, not_countablyMetacompactSpace⟩

/-- TBE-OP-10829 follows from the locally compact sequence space. -/
theorem op10829 : Curated100Frontier10829 :=
  ⟨X, inferInstance, cardinality, has_realcompact, not_countablyMetacompactSpace⟩

/-- TBE-OP-11053 follows from the locally compact sequence space. -/
theorem op11053 : Curated100Frontier11053 :=
  ⟨X, inferInstance, has_realcompact, has_scattered, not_countablyMetacompactSpace⟩

/-- TBE-OP-11054 follows from the locally compact sequence space. -/
theorem op11054 : Curated100Frontier11054 :=
  ⟨X, inferInstance, has_scattered, has_submetrizable, not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6724.Psi
