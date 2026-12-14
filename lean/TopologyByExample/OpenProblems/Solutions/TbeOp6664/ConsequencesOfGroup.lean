/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6664.Group
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.BiconnectedStrong
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Further properties of the biconnected subgroup of a product of planes

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup

open FrontierMined BiconnectedGroups

private theorem closed_markers :
    ∃ s : Set Example, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  obtain ⟨p, hp, hcl, hd⟩ := closed_discrete_example
  exact ⟨range p, hcl, isDiscrete_iff_discreteTopology.mpr hd,
    by rw [Cardinal.mk_range_eq p hp, Cardinal.mk_real]⟩

private theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Example :=
  inferInstance

private theorem has_biconnected : BiconnectedSpace Example := inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem no_subsingleton : ¬(Subsingleton Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem no_fixedPointProperty : ¬(FixedPointProperty Example) := by
  intro h
  apply no_subsingleton
  exact PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

private theorem has_t2 : T2Space Example := inferInstance

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace Example) := by
  intro h
  apply no_subsingleton
  exact subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace

private theorem no_countableExtent : ¬(∀ s : Set Example, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  not_countableExtent_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_lindelof : ¬(LindelofSpace Example) := by
  intro h
  apply no_countableExtent
  exact countableExtent_of_lindelofSpace

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Example) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace Example) := by
  intro h
  apply no_weaklyLocallyCompact
  exact inferInstance

private theorem has_separable : SeparableSpace Example := inferInstance

private theorem no_normal : ¬(NormalSpace Example) :=
  not_normalSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_fullyT4 : ¬(FullyT4Space Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace Example) :=
  not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_paracompact : ¬(ParacompactSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Example) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_countablyCompact : ¬(CountablyCompactSpace Example) := by
  intro h
  apply not_pseudocompact_example
  exact inferInstance

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Example) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_sequential : ¬(SequentialSpace Example) := by
  intro h
  apply not_countablyTight_example
  exact CompactHausdorff.sequential_countablyTight

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Example) := by
  intro h
  apply no_sequential
  exact inferInstance

private theorem has_bihomogeneous : BihomogeneousSpace Example :=
  PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace Example := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_stronglyConnected : ¬(StronglyConnectedSpace Example) := by
  intro h
  apply not_pseudocompact_example
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Example) := by
  intro h
  apply not_countablyTight_example
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem no_metacompact : ¬(MetacompactSpace Example) := by
  intro h
  apply no_lindelof
  exact lindelofSpace_of_separableSpace_of_metacompactSpace

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Example) := by
  intro h
  apply no_stronglyConnected
  exact stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace

private theorem no_hyperconnected : ¬(PreirreducibleSpace Example) := by
  intro h
  apply no_stronglyConnected
  exact inferInstance

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Example < Cardinal.continuum) :=
  cardinalityContinuum_not_less cardinal_example

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Example) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem no_anticompact : ¬(AnticompactSpace Example) := by
  intro h
  have hneg : ¬(HasNontrivialConvergentSequence Example) :=
    not_hasNontrivialConvergentSequence_of_anticompactSpace
  exact hneg convergent_example

private theorem no_countable : ¬(Countable Example) := by
  intro h
  apply no_cardinalityLessThanC
  exact countable_cardinalityLessThanContinuum

private theorem has_cardinalityAtMostC : Cardinal.mk Example ≤ Cardinal.continuum :=
  CompactHausdorff.cardinalityContinuum_le cardinal_example

private theorem no_containsBetaNat : ¬(ContainsBetaNat Example) := by
  intro h
  have hneg : ¬(Cardinal.mk Example ≤ Cardinal.continuum) :=
    CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
  exact hneg has_cardinalityAtMostC

/-- TBE-OP-6900 follows from the biconnected subgroup of a product of planes. -/
theorem op6900 : Curated100Frontier6900 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_secondCountable⟩

/-- TBE-OP-6965 follows from the biconnected subgroup of a product of planes. -/
theorem op6965 : Curated100Frontier6965 :=
  ⟨Example, inferInstance, has_biconnected, no_fixedPointProperty, no_weaklyLocallyCompact⟩

/-- TBE-OP-6982 follows from the biconnected subgroup of a product of planes. -/
theorem op6982 : Curated100Frontier6982 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    not_firstCountable_example⟩

/-- TBE-OP-6984 follows from the biconnected subgroup of a product of planes. -/
theorem op6984 : Curated100Frontier6984 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7036 follows from the biconnected subgroup of a product of planes. -/
theorem op7036 : Curated100Frontier7036 :=
  ⟨Example, inferInstance, has_biconnected, no_fixedPointProperty, no_locallyRelativelyCompact⟩

/-- TBE-OP-7043 follows from the biconnected subgroup of a product of planes. -/
theorem op7043 : Curated100Frontier7043 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_fullyT4⟩

/-- TBE-OP-7049 follows from the biconnected subgroup of a product of planes. -/
theorem op7049 : Curated100Frontier7049 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7054 follows from the biconnected subgroup of a product of planes. -/
theorem op7054 : Curated100Frontier7054 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_lindelof⟩

/-- TBE-OP-7062 follows from the biconnected subgroup of a product of planes. -/
theorem op7062 : Curated100Frontier7062 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_sequentiallyCompact⟩

/-- TBE-OP-7127 follows from the biconnected subgroup of a product of planes. -/
theorem op7127 : Curated100Frontier7127 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_perfectlyNormal⟩

/-- TBE-OP-7133 follows from the biconnected subgroup of a product of planes. -/
theorem op7133 : Curated100Frontier7133 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_frechetUrysohn⟩

/-- TBE-OP-7134 follows from the biconnected subgroup of a product of planes. -/
theorem op7134 : Curated100Frontier7134 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_stronglyConnected⟩

/-- TBE-OP-7136 follows from the biconnected subgroup of a product of planes. -/
theorem op7136 : Curated100Frontier7136 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_countablyCompact⟩

/-- TBE-OP-7138 follows from the biconnected subgroup of a product of planes. -/
theorem op7138 : Curated100Frontier7138 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_hereditarilySeparable⟩

/-- TBE-OP-7219 follows from the biconnected subgroup of a product of planes. -/
theorem op7219 : Curated100Frontier7219 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_countablyParacompact⟩

/-- TBE-OP-7222 follows from the biconnected subgroup of a product of planes. -/
theorem op7222 : Curated100Frontier7222 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_metacompact⟩

/-- TBE-OP-7229 follows from the biconnected subgroup of a product of planes. -/
theorem op7229 : Curated100Frontier7229 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    no_completelyNormal⟩

/-- TBE-OP-7232 follows from the biconnected subgroup of a product of planes. -/
theorem op7232 : Curated100Frontier7232 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_sequential⟩

/-- TBE-OP-7233 follows from the biconnected subgroup of a product of planes. -/
theorem op7233 : Curated100Frontier7233 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_locallyConnected⟩

/-- TBE-OP-7334 follows from the biconnected subgroup of a product of planes. -/
theorem op7334 : Curated100Frontier7334 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    not_countablyTight_example⟩

/-- TBE-OP-7337 follows from the biconnected subgroup of a product of planes. -/
theorem op7337 : Curated100Frontier7337 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_hyperconnected⟩

/-- TBE-OP-7338 follows from the biconnected subgroup of a product of planes. -/
theorem op7338 : Curated100Frontier7338 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_cardinalityLessThanC⟩

/-- TBE-OP-7348 follows from the biconnected subgroup of a product of planes. -/
theorem op7348 : Curated100Frontier7348 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_sigmaCompact⟩

/-- TBE-OP-7355 follows from the biconnected subgroup of a product of planes. -/
theorem op7355 : Curated100Frontier7355 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_anticompact⟩

/-- TBE-OP-7457 follows from the biconnected subgroup of a product of planes. -/
theorem op7457 : Curated100Frontier7457 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected, no_normal⟩

/-- TBE-OP-7458 follows from the biconnected subgroup of a product of planes. -/
theorem op7458 : Curated100Frontier7458 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_countable⟩

/-- TBE-OP-7595 follows from the biconnected subgroup of a product of planes. -/
theorem op7595 : Curated100Frontier7595 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    not_pseudocompact_example⟩

/-- TBE-OP-7604 follows from the biconnected subgroup of a product of planes. -/
theorem op7604 : Curated100Frontier7604 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    convergent_example⟩

/-- TBE-OP-7608 follows from the biconnected subgroup of a product of planes. -/
theorem op7608 : Curated100Frontier7608 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_biconnected,
    cardinal_example⟩

/-- TBE-OP-8296 follows from the biconnected subgroup of a product of planes. -/
theorem op8296 : Curated100Frontier8296 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, no_containsBetaNat,
    no_countablyParacompact⟩

/-- TBE-OP-8542 follows from the biconnected subgroup of a product of planes. -/
theorem op8542 : Curated100Frontier8542 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_hereditarilyLindelof⟩

/-- TBE-OP-8789 follows from the biconnected subgroup of a product of planes. -/
theorem op8789 : Curated100Frontier8789 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_hereditarilySeparable⟩

/-- TBE-OP-9114 follows from the biconnected subgroup of a product of planes. -/
theorem op9114 : Curated100Frontier9114 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_lindelof⟩

/-- TBE-OP-9220 follows from the biconnected subgroup of a product of planes. -/
theorem op9220 : Curated100Frontier9220 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, no_containsBetaNat, no_normal⟩

/-- TBE-OP-9606 follows from the biconnected subgroup of a product of planes. -/
theorem op9606 : Curated100Frontier9606 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, not_pseudocompact_example⟩

/-- TBE-OP-9986 follows from the biconnected subgroup of a product of planes. -/
theorem op9986 : Curated100Frontier9986 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_anticompact⟩

/-- TBE-OP-10069 follows from the biconnected subgroup of a product of planes. -/
theorem op10069 : Curated100Frontier10069 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, not_countablyTight_example⟩

/-- TBE-OP-10265 follows from the biconnected subgroup of a product of planes. -/
theorem op10265 : Curated100Frontier10265 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, cardinal_example,
    no_countablyParacompact⟩

/-- TBE-OP-10290 follows from the biconnected subgroup of a product of planes. -/
theorem op10290 : Curated100Frontier10290 :=
  ⟨Example, inferInstance, has_biconnected, has_homogeneous, no_metacompact⟩

/-- TBE-OP-10656 follows from the biconnected subgroup of a product of planes. -/
theorem op10656 : Curated100Frontier10656 :=
  ⟨Example, inferInstance, has_biconnected, cardinal_example, has_homogeneous⟩

/-- TBE-OP-10809 follows from the biconnected subgroup of a product of planes. -/
theorem op10809 : Curated100Frontier10809 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, cardinal_example, no_normal⟩

/-- TBE-OP-10825 follows from the biconnected subgroup of a product of planes. -/
theorem op10825 : Curated100Frontier10825 :=
  ⟨Example, inferInstance, has_biconnected, convergent_example, has_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.ConsequencesOfGroup
