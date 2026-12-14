/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6691
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Further properties of the excluded-point extension of the rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded

open FrontierMined RigidTreeExtensions

attribute [local instance] OpenTree.dispersion OpenTree.infinite

private theorem not_finite : ¬Finite OpenTree := not_finite_iff_infinite.mpr inferInstance
private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set OpenTree) :=
  not_not.mpr OpenTree.meagre_univ

private theorem has_biconnected : BiconnectedSpace OpenTree :=
  inferInstance

private theorem has_closedPoint : HasClosedPoint OpenTree :=
  SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint

private theorem has_wellFiltered : WellFilteredSpace OpenTree :=
  hasDispersionPoint_wellFilteredSpace

private theorem has_dSpace : DSpace OpenTree := by
  have := has_wellFiltered
  exact dSpace_of_wellFilteredSpace

private theorem has_fixedPointProperty : FixedPointProperty OpenTree := by
  have := has_closedPoint
  have := has_dSpace
  exact SpecializationContractions.ultraconnected_closedPoint_fixedPoint

/-- TBE-OP-6656 follows from the excluded-point extension of the rigid tree. -/
theorem op6656 : Curated100Frontier6656 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_locallyConnected⟩

/-- TBE-OP-6660 follows from the excluded-point extension of the rigid tree. -/
theorem op6660 : Curated100Frontier6660 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_locallyConnected⟩

/-- TBE-OP-6665 follows from the excluded-point extension of the rigid tree. -/
theorem op6665 : Curated100Frontier6665 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_noetherian⟩

/-- TBE-OP-6666 follows from the excluded-point extension of the rigid tree. -/
theorem op6666 : Curated100Frontier6666 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_alexandrov⟩

/-- TBE-OP-6667 follows from the excluded-point extension of the rigid tree. -/
theorem op6667 : Curated100Frontier6667 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_hyperconnected⟩

/-- TBE-OP-6670 follows from the excluded-point extension of the rigid tree. -/
theorem op6670 : Curated100Frontier6670 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.convergentSequence,
    OpenTree.rigid⟩

/-- TBE-OP-6684 follows from the excluded-point extension of the rigid tree. -/
theorem op6684 : Curated100Frontier6684 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_noetherian⟩

/-- TBE-OP-6685 follows from the excluded-point extension of the rigid tree. -/
theorem op6685 : Curated100Frontier6685 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, not_finite⟩

/-- TBE-OP-6686 follows from the excluded-point extension of the rigid tree. -/
theorem op6686 : Curated100Frontier6686 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_alexandrov⟩

/-- TBE-OP-6687 follows from the excluded-point extension of the rigid tree. -/
theorem op6687 : Curated100Frontier6687 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_locallyPathConnected⟩

/-- TBE-OP-6689 follows from the excluded-point extension of the rigid tree. -/
theorem op6689 : Curated100Frontier6689 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_scattered⟩

/-- TBE-OP-6692 follows from the excluded-point extension of the rigid tree. -/
theorem op6692 : Curated100Frontier6692 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.convergentSequence, OpenTree.rigid⟩

/-- TBE-OP-6725 follows from the excluded-point extension of the rigid tree. -/
theorem op6725 : Curated100Frontier6725 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, not_finite⟩

/-- TBE-OP-6731 follows from the excluded-point extension of the rigid tree. -/
theorem op6731 : Curated100Frontier6731 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_extremallyDisconnected⟩

/-- TBE-OP-6733 follows from the excluded-point extension of the rigid tree. -/
theorem op6733 : Curated100Frontier6733 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_scattered⟩

/-- TBE-OP-6735 follows from the excluded-point extension of the rigid tree. -/
theorem op6735 : Curated100Frontier6735 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_anticompact⟩

/-- TBE-OP-6970 follows from the excluded-point extension of the rigid tree. -/
theorem op6970 : Curated100Frontier6970 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid,
    OpenTree.not_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7037 follows from the excluded-point extension of the rigid tree. -/
theorem op7037 : Curated100Frontier7037 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_secondCountable⟩

/-- TBE-OP-7106 follows from the excluded-point extension of the rigid tree. -/
theorem op7106 : Curated100Frontier7106 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_secondCountable⟩

/-- TBE-OP-7118 follows from the excluded-point extension of the rigid tree. -/
theorem op7118 : Curated100Frontier7118 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7543 follows from the excluded-point extension of the rigid tree. -/
theorem op7543 : Curated100Frontier7543 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_firstCountable⟩

/-- TBE-OP-7548 follows from the excluded-point extension of the rigid tree. -/
theorem op7548 : Curated100Frontier7548 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_locallyCompact⟩

/-- TBE-OP-7578 follows from the excluded-point extension of the rigid tree. -/
theorem op7578 : Curated100Frontier7578 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_frechetUrysohn⟩

/-- TBE-OP-7655 follows from the excluded-point extension of the rigid tree. -/
theorem op7655 : Curated100Frontier7655 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_firstCountable⟩

/-- TBE-OP-7659 follows from the excluded-point extension of the rigid tree. -/
theorem op7659 : Curated100Frontier7659 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_baire⟩

/-- TBE-OP-7684 follows from the excluded-point extension of the rigid tree. -/
theorem op7684 : Curated100Frontier7684 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_frechetUrysohn⟩

/-- TBE-OP-7719 follows from the excluded-point extension of the rigid tree. -/
theorem op7719 : Curated100Frontier7719 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_sequential⟩

/-- TBE-OP-7822 follows from the excluded-point extension of the rigid tree. -/
theorem op7822 : Curated100Frontier7822 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_pSpace⟩

/-- TBE-OP-7825 follows from the excluded-point extension of the rigid tree. -/
theorem op7825 : Curated100Frontier7825 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_locallyCompact⟩

/-- TBE-OP-7833 follows from the excluded-point extension of the rigid tree. -/
theorem op7833 : Curated100Frontier7833 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_coreCompact⟩

/-- TBE-OP-7840 follows from the excluded-point extension of the rigid tree. -/
theorem op7840 : Curated100Frontier7840 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_pSpace⟩

/-- TBE-OP-7856 follows from the excluded-point extension of the rigid tree. -/
theorem op7856 : Curated100Frontier7856 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_radial⟩

/-- TBE-OP-7903 follows from the excluded-point extension of the rigid tree. -/
theorem op7903 : Curated100Frontier7903 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, not_second_category⟩

/-- TBE-OP-8027 follows from the excluded-point extension of the rigid tree. -/
theorem op8027 : Curated100Frontier8027 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_sequential⟩

/-- TBE-OP-8118 follows from the excluded-point extension of the rigid tree. -/
theorem op8118 : Curated100Frontier8118 :=
  ⟨OpenTree, inferInstance, has_fixedPointProperty, OpenTree.rigid, OpenTree.not_baire⟩

/-- TBE-OP-8619 follows from the excluded-point extension of the rigid tree. -/
theorem op8619 : Curated100Frontier8619 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_radial⟩

/-- TBE-OP-9159 follows from the excluded-point extension of the rigid tree. -/
theorem op9159 : Curated100Frontier9159 :=
  ⟨OpenTree, inferInstance, has_biconnected, OpenTree.rigid, OpenTree.not_baire⟩

/-- TBE-OP-10846 follows from the excluded-point extension of the rigid tree. -/
theorem op10846 : Curated100Frontier10846 :=
  ⟨OpenTree, inferInstance, has_fixedPointProperty, OpenTree.rigid, not_second_category⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Excluded
