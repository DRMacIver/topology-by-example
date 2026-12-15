/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.FullParacompact
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Catalogue applications of a countably compact group with countable supports

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaGroup

open FrontierMined TopologyByExample.SigmaProduct

private theorem no_sigmaCompact : ¬(SigmaCompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_lindelof
  exact inferInstance

private theorem has_bihomogeneous : BihomogeneousSpace LargeIndex.Space := by
  have := LargeIndex.has_admitsTopologicalGroupStructure
  exact PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace LargeIndex.Space := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_lindelof
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_firstCountable
  exact inferInstance

private theorem has_sequential : SequentialSpace LargeIndex.Space := by
  have := LargeIndex.has_frechetUrysohn
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace LargeIndex.Space := by
  have := LargeIndex.has_totallySeparated
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_fullyT4 : ¬(FullyT4Space LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_paracompact
  exact FullyT4Space.paracompactSpace

private theorem no_locallyCompact : ¬(LocallyCompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem has_radial : RadialSpace LargeIndex.Space := by
  have := LargeIndex.has_frechetUrysohn
  exact CompactHausdorff.frechetUrysohn_radial

private theorem has_sober : SoberSpace LargeIndex.Space := by
  have := LargeIndex.has_t2
  exact soberSpace_of_t2Space

private theorem no_coreCompact : ¬(CoreCompactSpace LargeIndex.Space) := by
  intro h
  have := has_sober
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_pseudocompact : PseudocompactSpace LargeIndex.Space := by
  have := LargeIndex.has_countablyCompact
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace LargeIndex.Space)
    := by
  intro h
  apply LargeIndex.no_weaklyLocallyCompact
  exact inferInstance

/-- TBE-OP-6912 follows from the countable support subgroup of a Boolean cube. -/
theorem op6912 : Curated100Frontier6912 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_sigmaCompact⟩

/-- TBE-OP-7206 follows from the countable support subgroup of a Boolean cube. -/
theorem op7206 : Curated100Frontier7206 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_sigmaCompact⟩

/-- TBE-OP-7493 follows from the countable support subgroup of a Boolean cube. -/
theorem op7493 : Curated100Frontier7493 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilyLindelof⟩

/-- TBE-OP-7506 follows from the countable support subgroup of a Boolean cube. -/
theorem op7506 : Curated100Frontier7506 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_totallySeparated, LargeIndex.no_realcompact⟩

/-- TBE-OP-7602 follows from the countable support subgroup of a Boolean cube. -/
theorem op7602 : Curated100Frontier7602 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7610 follows from the countable support subgroup of a Boolean cube. -/
theorem op7610 : Curated100Frontier7610 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, no_hereditarilyParacompact⟩

/-- TBE-OP-7616 follows from the countable support subgroup of a Boolean cube. -/
theorem op7616 : Curated100Frontier7616 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7624 follows from the countable support subgroup of a Boolean cube. -/
theorem op7624 : Curated100Frontier7624 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, LargeIndex.no_perfectlyNormal⟩

/-- TBE-OP-7650 follows from the countable support subgroup of a Boolean cube. -/
theorem op7650 : Curated100Frontier7650 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7653 follows from the countable support subgroup of a Boolean cube. -/
theorem op7653 : Curated100Frontier7653 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_hereditarilyParacompact⟩

/-- TBE-OP-7654 follows from the countable support subgroup of a Boolean cube. -/
theorem op7654 : Curated100Frontier7654 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilyParacompact⟩

/-- TBE-OP-7678 follows from the countable support subgroup of a Boolean cube. -/
theorem op7678 : Curated100Frontier7678 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_perfectlyNormal⟩

/-- TBE-OP-7682 follows from the countable support subgroup of a Boolean cube. -/
theorem op7682 : Curated100Frontier7682 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7697 follows from the countable support subgroup of a Boolean cube. -/
theorem op7697 : Curated100Frontier7697 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7701 follows from the countable support subgroup of a Boolean cube. -/
theorem op7701 : Curated100Frontier7701 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_firstCountable⟩

/-- TBE-OP-7750 follows from the countable support subgroup of a Boolean cube. -/
theorem op7750 : Curated100Frontier7750 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, has_totallyDisconnected,
    LargeIndex.no_realcompact⟩

/-- TBE-OP-7764 follows from the countable support subgroup of a Boolean cube. -/
theorem op7764 : Curated100Frontier7764 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_hereditarilySeparable⟩

/-- TBE-OP-7778 follows from the countable support subgroup of a Boolean cube. -/
theorem op7778 : Curated100Frontier7778 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_totallySeparated,
    LargeIndex.no_realcompact⟩

/-- TBE-OP-7779 follows from the countable support subgroup of a Boolean cube. -/
theorem op7779 : Curated100Frontier7779 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    LargeIndex.no_separable⟩

/-- TBE-OP-7782 follows from the countable support subgroup of a Boolean cube. -/
theorem op7782 : Curated100Frontier7782 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, no_hereditarilyParacompact⟩

/-- TBE-OP-7790 follows from the countable support subgroup of a Boolean cube. -/
theorem op7790 : Curated100Frontier7790 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_totallyDisconnected, LargeIndex.no_realcompact⟩

/-- TBE-OP-7811 follows from the countable support subgroup of a Boolean cube. -/
theorem op7811 : Curated100Frontier7811 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, no_fullyT4⟩

/-- TBE-OP-7870 follows from the countable support subgroup of a Boolean cube. -/
theorem op7870 : Curated100Frontier7870 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countablyCompact, no_locallyCompact⟩

/-- TBE-OP-7894 follows from the countable support subgroup of a Boolean cube. -/
theorem op7894 : Curated100Frontier7894 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7915 follows from the countable support subgroup of a Boolean cube. -/
theorem op7915 : Curated100Frontier7915 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7951 follows from the countable support subgroup of a Boolean cube. -/
theorem op7951 : Curated100Frontier7951 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_coreCompact⟩

/-- TBE-OP-7960 follows from the countable support subgroup of a Boolean cube. -/
theorem op7960 : Curated100Frontier7960 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    LargeIndex.no_weaklyLocallyCompact⟩

/-- TBE-OP-7973 follows from the countable support subgroup of a Boolean cube. -/
theorem op7973 : Curated100Frontier7973 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_pseudocompact, LargeIndex.no_weaklyLocallyCompact⟩

/-- TBE-OP-7974 follows from the countable support subgroup of a Boolean cube. -/
theorem op7974 : Curated100Frontier7974 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    no_fullyT4⟩

/-- TBE-OP-7975 follows from the countable support subgroup of a Boolean cube. -/
theorem op7975 : Curated100Frontier7975 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilySeparable⟩

/-- TBE-OP-7984 follows from the countable support subgroup of a Boolean cube. -/
theorem op7984 : Curated100Frontier7984 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_coreCompact⟩

/-- TBE-OP-7995 follows from the countable support subgroup of a Boolean cube. -/
theorem op7995 : Curated100Frontier7995 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_separable⟩

/-- TBE-OP-8002 follows from the countable support subgroup of a Boolean cube. -/
theorem op8002 : Curated100Frontier8002 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, no_fullyT4⟩

/-- TBE-OP-8049 follows from the countable support subgroup of a Boolean cube. -/
theorem op8049 : Curated100Frontier8049 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_fullyT4⟩

/-- TBE-OP-8106 follows from the countable support subgroup of a Boolean cube. -/
theorem op8106 : Curated100Frontier8106 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_locallyCompact⟩

/-- TBE-OP-8146 follows from the countable support subgroup of a Boolean cube. -/
theorem op8146 : Curated100Frontier8146 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_locallyCompact⟩

/-- TBE-OP-8186 follows from the countable support subgroup of a Boolean cube. -/
theorem op8186 : Curated100Frontier8186 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_metacompact⟩

/-- TBE-OP-8303 follows from the countable support subgroup of a Boolean cube. -/
theorem op8303 : Curated100Frontier8303 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-8307 follows from the countable support subgroup of a Boolean cube. -/
theorem op8307 : Curated100Frontier8307 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    LargeIndex.no_completelyNormal⟩

/-- TBE-OP-8351 follows from the countable support subgroup of a Boolean cube. -/
theorem op8351 : Curated100Frontier8351 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_normal, LargeIndex.no_paracompact⟩

/-- TBE-OP-8386 follows from the countable support subgroup of a Boolean cube. -/
theorem op8386 : Curated100Frontier8386 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, LargeIndex.no_metacompact⟩

/-- TBE-OP-8541 follows from the countable support subgroup of a Boolean cube. -/
theorem op8541 : Curated100Frontier8541 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_firstCountable⟩

/-- TBE-OP-8904 follows from the countable support subgroup of a Boolean cube. -/
theorem op8904 : Curated100Frontier8904 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, LargeIndex.no_metacompact⟩

/-- TBE-OP-9294 follows from the countable support subgroup of a Boolean cube. -/
theorem op9294 : Curated100Frontier9294 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_normal, LargeIndex.no_metacompact⟩

/-- TBE-OP-9316 follows from the countable support subgroup of a Boolean cube. -/
theorem op9316 : Curated100Frontier9316 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_weightAtMostC⟩

/-- TBE-OP-9320 follows from the countable support subgroup of a Boolean cube. -/
theorem op9320 : Curated100Frontier9320 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    LargeIndex.no_metacompact⟩

end TopologyByExample.OpenProblems.Solutions.SigmaGroup
