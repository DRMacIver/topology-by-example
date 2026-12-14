/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.IntegerGroup
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Separation

/-!
# Further properties of the ordered group of finitely supported integer functions

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples

open FrontierMined IntegerGroup

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set Space) :=
  not_not.mpr isMeagre_univ

private theorem has_pSpace : PSpace Space := inferInstance

private theorem has_t2 : T2Space Space := inferInstance

private theorem has_lindelof : LindelofSpace Space := inferInstance

private theorem has_normal : NormalSpace Space :=
  PSpace.normalSpace_of_lindelofSpace

private theorem has_regular : RegularSpace Space :=
  PSpace.regularSpace_of_lindelofSpace

private theorem has_paracompact : ParacompactSpace Space := by
  have := has_regular
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem has_fullyT4 : FullyT4Space Space := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_t1 : T1Space Space :=
  inferInstance

private theorem has_fullyNormal : FullyT4Space Space ∧ T1Space Space := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_anticompact : AnticompactSpace Space := by
  have := has_t1
  exact anticompactSpace_of_pSpace_of_t1Space

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace Space := by
  have := has_t1
  exact PSpace.sequentiallyDiscreteSpace

private theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Space :=
  completelyRegularSpace_of_admitsGroup

private theorem has_t0 : T0Space Space := by
  have := has_t1
  exact inferInstance

private theorem has_realcompact : RealcompactSpace Space := by
  have := has_completelyRegular
  have := has_t0
  exact realcompactSpace_of_lindelofSpace

private theorem no_gdeltaPoints : ¬(∀ x : Space, IsGδ ({x} : Set Space)) := by
  intro h
  apply not_discreteTopology
  exact discreteTopology_of_pSpace_of_gdeltaPoints h

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) := by
  intro h
  have := has_t1
  apply no_gdeltaPoints
  exact gdeltaPoints_of_perfectlyNormal

private theorem no_metrizable : ¬(MetrizableSpace Space) := by
  intro h
  apply no_perfectlyNormal
  exact inferInstance

private theorem no_countableTightness : ¬(CountablyTightSpace Space) := by
  intro h
  have := has_t1
  apply not_discreteTopology
  exact PSpace.discrete_of_countablyTight

private theorem no_sequential : ¬(SequentialSpace Space) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.sequential_countablyTight

private theorem has_bihomogeneous : BihomogeneousSpace Space :=
  PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace Space := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_firstCountable : ¬(FirstCountableTopology Space) := by
  intro h
  have := has_t1
  apply no_gdeltaPoints
  exact gdeltaPoints_of_firstCountable

private theorem no_countableChainCondition : ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro h
  apply no_firstCountable
  exact firstCountableTopology_of_linearlyOrderable_of_ccc linearlyOrderable h

private theorem has_radial : RadialSpace Space :=
  CompactHausdorff.linearlyOrderable_radial linearlyOrderable

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Space := by
  have := has_completelyRegular
  have := has_t0
  exact inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := has_anticompact
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_urysohn : T25Space Space := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem no_gdeltaDiagonal : ¬(IsGδ (Set.diagonal Space)) := by
  intro h
  apply no_gdeltaPoints
  exact gdeltaPoints_of_gdeltaDiagonal h

private theorem no_submetrizable : ¬(SubmetrizableSpace Space) := by
  intro h
  apply no_gdeltaDiagonal
  exact gdeltaDiagonal_of_submetrizable

/-- TBE-OP-8088 follows from the ordered group of finitely supported integer functions. -/
theorem op8088 : Curated100Frontier8088 :=
  ⟨Space, inferInstance, has_fullyNormal, has_pSpace, not_baireSpace⟩

/-- TBE-OP-8108 follows from the ordered group of finitely supported integer functions. -/
theorem op8108 : Curated100Frontier8108 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    has_pSpace, not_baireSpace⟩

/-- TBE-OP-8353 follows from the ordered group of finitely supported integer functions. -/
theorem op8353 : Curated100Frontier8353 :=
  ⟨Space, inferInstance, has_anticompact, ⟨inferInstance, inferInstance⟩,
    not_baireSpace⟩

/-- TBE-OP-8448 follows from the ordered group of finitely supported integer functions. -/
theorem op8448 : Curated100Frontier8448 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    has_sequentiallyDiscrete, not_baireSpace⟩

/-- TBE-OP-8507 follows from the ordered group of finitely supported integer functions. -/
theorem op8507 : Curated100Frontier8507 :=
  ⟨Space, inferInstance, has_pSpace, has_realcompact, not_baireSpace⟩

/-- TBE-OP-8769 follows from the ordered group of finitely supported integer functions. -/
theorem op8769 : Curated100Frontier8769 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    no_metrizable, not_second_category⟩

/-- TBE-OP-8859 follows from the ordered group of finitely supported integer functions. -/
theorem op8859 : Curated100Frontier8859 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    not_second_category, no_sequential⟩

/-- TBE-OP-9025 follows from the ordered group of finitely supported integer functions. -/
theorem op9025 : Curated100Frontier9025 :=
  ⟨Space, inferInstance, has_homogeneous, has_lindelof, no_countableChainCondition⟩

/-- TBE-OP-9304 follows from the ordered group of finitely supported integer functions. -/
theorem op9304 : Curated100Frontier9304 :=
  ⟨Space, inferInstance, has_completelyRegular, has_pSpace, not_baireSpace⟩

/-- TBE-OP-9339 follows from the ordered group of finitely supported integer functions. -/
theorem op9339 : Curated100Frontier9339 :=
  ⟨Space, inferInstance, has_radial, not_second_category, no_sequential⟩

/-- TBE-OP-9434 follows from the ordered group of finitely supported integer functions. -/
theorem op9434 : Curated100Frontier9434 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_pSpace, not_baireSpace⟩

/-- TBE-OP-9602 follows from the ordered group of finitely supported integer functions. -/
theorem op9602 : Curated100Frontier9602 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_lindelof,
    no_countableChainCondition⟩

/-- TBE-OP-9638 follows from the ordered group of finitely supported integer functions. -/
theorem op9638 : Curated100Frontier9638 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, not_baireSpace,
    no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9774 follows from the ordered group of finitely supported integer functions. -/
theorem op9774 : Curated100Frontier9774 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_anticompact,
    not_second_category⟩

/-- TBE-OP-9777 follows from the ordered group of finitely supported integer functions. -/
theorem op9777 : Curated100Frontier9777 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_sequentiallyDiscrete,
    not_second_category⟩

/-- TBE-OP-9808 follows from the ordered group of finitely supported integer functions. -/
theorem op9808 : Curated100Frontier9808 :=
  ⟨Space, inferInstance, has_radial, not_baireSpace, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9819 follows from the ordered group of finitely supported integer functions. -/
theorem op9819 : Curated100Frontier9819 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_anticompact, not_baireSpace⟩

/-- TBE-OP-9821 follows from the ordered group of finitely supported integer functions. -/
theorem op9821 : Curated100Frontier9821 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_sequentiallyDiscrete,
    not_baireSpace⟩

/-- TBE-OP-9874 follows from the ordered group of finitely supported integer functions. -/
theorem op9874 : Curated100Frontier9874 :=
  ⟨Space, inferInstance, has_radial, has_sequentiallyDiscrete, not_baireSpace⟩

/-- TBE-OP-9909 follows from the ordered group of finitely supported integer functions. -/
theorem op9909 : Curated100Frontier9909 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    no_perfectlyNormal, not_second_category⟩

/-- TBE-OP-10053 follows from the ordered group of finitely supported integer functions. -/
theorem op10053 : Curated100Frontier10053 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure,
    no_hasNontrivialConvergentSequence, not_second_category⟩

/-- TBE-OP-10237 follows from the ordered group of finitely supported integer functions. -/
theorem op10237 : Curated100Frontier10237 :=
  ⟨Space, inferInstance, has_pSpace, has_urysohn, not_baireSpace⟩

/-- TBE-OP-10271 follows from the ordered group of finitely supported integer functions. -/
theorem op10271 : Curated100Frontier10271 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_pSpace, not_baireSpace⟩

/-- TBE-OP-10418 follows from the ordered group of finitely supported integer functions. -/
theorem op10418 : Curated100Frontier10418 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_pSpace, not_second_category⟩

/-- TBE-OP-10653 follows from the ordered group of finitely supported integer functions. -/
theorem op10653 : Curated100Frontier10653 :=
  ⟨Space, inferInstance, has_anticompact, has_radial, not_baireSpace⟩

/-- TBE-OP-10759 follows from the ordered group of finitely supported integer functions. -/
theorem op10759 : Curated100Frontier10759 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    not_second_category, no_submetrizable⟩

end TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples
