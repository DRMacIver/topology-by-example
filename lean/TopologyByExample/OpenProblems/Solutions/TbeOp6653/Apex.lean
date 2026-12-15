/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6653
public import TopologyByExample.Spaces.CountableDeletionApex
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormalCountableParacompact
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.WeakConvergence

/-!
# Further properties of the countable-deletion space

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex

open FrontierMined CountableDeletionApex

/-- The witness space. -/
private abbrev X : Type := CountableDeletionApex

private theorem not_subsingleton_X : ¬Subsingleton X := not_subsingleton X

private theorem has_hasDispersionPoint : HasDispersionPoint X := inferInstance

private theorem has_anticompact : AnticompactSpace X := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence X) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace X) := by
  intro h
  have := h
  apply not_countablyMetacompactSpace
  exact inferInstance

private theorem no_fullyT4 : ¬(FullyT4Space X) := by
  intro h
  have := h
  apply no_countablyParacompact
  exact FullyT4Space.countablyParacompactSpace

private theorem no_fullyNormal : ¬(FullyT4Space X ∧ T1Space X) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_countable : ¬(Countable X) := by
  intro h
  have := h
  apply not_separableSpace
  exact inferInstance

private theorem no_regular : ¬(RegularSpace X) := by
  intro h
  have := h
  apply not_semiregularSpace
  exact inferInstance

private theorem no_completelyRegular : ¬(CompletelyRegularSpace X) := by
  intro h
  have := h
  apply no_regular
  exact inferInstance

private theorem has_stronglyConnected : StronglyConnectedSpace X := inferInstance

private theorem has_pseudocompact : PseudocompactSpace X :=
  inferInstance

private theorem no_normal : ¬(NormalSpace X) := by
  intro h
  have := h
  have := has_pseudocompact
  apply not_limitPointCompact
  exact limitPointCompact_of_normalSpace_of_pseudocompactSpace

private theorem no_completelyNormal : ¬(CompletelyNormalSpace X) := by
  intro h
  have := h
  apply no_normal
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace X) := by
  intro h
  have := h
  apply no_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_countablyCompact : ¬(CountablyCompactSpace X) := by
  intro h
  have := h
  apply not_limitPointCompact
  exact limitPointCompact_of_countablyCompactSpace

private theorem no_compact : ¬(CompactSpace X) := by
  intro h
  have := h
  apply no_countablyCompact
  exact inferInstance

private theorem no_urysohn : ¬(T25Space X) := by
  intro h
  have := h
  apply not_t2Space
  exact inferInstance

private theorem no_functionallyHausdorff : ¬(FunctionallyHausdorffSpace X) := by
  intro h
  have := h
  apply not_subsingleton_X
  exact subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

private theorem no_paracompact : ¬(ParacompactSpace X) := by
  intro h
  have := h
  apply no_countablyParacompact
  exact inferInstance

private theorem has_t1 : T1Space X := inferInstance

private theorem has_wellFiltered : WellFilteredSpace X :=
  hasDispersionPoint_wellFilteredSpace

private theorem has_coherent : CoherentSpace X :=
  coherentSpace_of_anticompactSpace

private theorem no_locallyCompact : ¬(LocallyCompactSpace X) := by
  intro h
  have := has_wellFiltered
  have := has_coherent
  have := h
  apply not_t2Space
  exact t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk X < Cardinal.continuum) :=
  cardinalityContinuum_not_less cardinal

private theorem no_sigmaCompact : ¬(SigmaCompactSpace X) := by
  intro h
  have := h
  apply no_countable
  exact AnticompactSpace.countable

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_metacompact : ¬(MetacompactSpace X) := by
  intro h
  have := h
  apply not_countablyMetacompactSpace
  exact inferInstance

private theorem no_discrete : ¬(DiscreteTopology X) := by
  intro h
  have := h
  apply not_locallyConnectedSpace
  exact inferInstance

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace X) := by
  intro h
  have := h
  apply no_discrete
  exact discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace X) := by
  intro h
  have := h
  apply no_weaklyLocallyCompact
  exact inferInstance

private theorem no_submetrizable : ¬(SubmetrizableSpace X) := by
  intro h
  have := h
  apply no_functionallyHausdorff
  exact SubmetrizableSpace.functionallyHausdorffSpace

private theorem no_realcompact : ¬(RealcompactSpace X) := by
  intro h
  have := h
  apply not_t2Space
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace X :=
  inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace X) := by
  intro h
  have := h
  apply not_separableSpace
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace X) := by
  intro h
  have := h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem has_fixedPointProperty : FixedPointProperty X := inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem has_kcSpace : KCSpace X :=
  kcSpace_of_anticompactSpace_of_t1Space

private theorem has_kcSquare : KCSquare X :=
  kcSquare_of_t1Space_of_anticompactSpace

private theorem has_hereditarilyLindelof : HereditarilyLindelofSpace X := inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet X :=
  inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

/-- TBE-OP-6750 follows from the countable-deletion space. -/
theorem op6750 : Curated100Frontier6750 :=
  ⟨X, inferInstance, has_hasDispersionPoint, no_hasNontrivialConvergentSequence,
    not_locallyConnectedSpace⟩

/-- TBE-OP-6772 follows from the countable-deletion space. -/
theorem op6772 : Curated100Frontier6772 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_fullyNormal⟩

/-- TBE-OP-6773 follows from the countable-deletion space. -/
theorem op6773 : Curated100Frontier6773 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_countable⟩

/-- TBE-OP-6838 follows from the countable-deletion space. -/
theorem op6838 : Curated100Frontier6838 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_completelyRegular⟩

/-- TBE-OP-6839 follows from the countable-deletion space. -/
theorem op6839 : Curated100Frontier6839 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_normal⟩

/-- TBE-OP-6840 follows from the countable-deletion space. -/
theorem op6840 : Curated100Frontier6840 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_completelyNormal⟩

/-- TBE-OP-6841 follows from the countable-deletion space. -/
theorem op6841 : Curated100Frontier6841 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_perfectlyNormal⟩

/-- TBE-OP-6842 follows from the countable-deletion space. -/
theorem op6842 : Curated100Frontier6842 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_compact⟩

/-- TBE-OP-6903 follows from the countable-deletion space. -/
theorem op6903 : Curated100Frontier6903 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_t2Space⟩

/-- TBE-OP-6905 follows from the countable-deletion space. -/
theorem op6905 : Curated100Frontier6905 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_urysohn⟩

/-- TBE-OP-6908 follows from the countable-deletion space. -/
theorem op6908 : Curated100Frontier6908 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_functionallyHausdorff⟩

/-- TBE-OP-6909 follows from the countable-deletion space. -/
theorem op6909 : Curated100Frontier6909 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_regular⟩

/-- TBE-OP-6989 follows from the countable-deletion space. -/
theorem op6989 : Curated100Frontier6989 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_paracompact⟩

/-- TBE-OP-6991 follows from the countable-deletion space. -/
theorem op6991 : Curated100Frontier6991 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_limitPointCompact⟩

/-- TBE-OP-6994 follows from the countable-deletion space. -/
theorem op6994 : Curated100Frontier6994 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_locallyCompact⟩

/-- TBE-OP-6995 follows from the countable-deletion space. -/
theorem op6995 : Curated100Frontier6995 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_cardinalityLessThanC⟩

/-- TBE-OP-7066 follows from the countable-deletion space. -/
theorem op7066 : Curated100Frontier7066 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_countablyParacompact⟩

/-- TBE-OP-7080 follows from the countable-deletion space. -/
theorem op7080 : Curated100Frontier7080 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_sigmaLocallyCompact⟩

/-- TBE-OP-7151 follows from the countable-deletion space. -/
theorem op7151 : Curated100Frontier7151 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_metacompact⟩

/-- TBE-OP-7153 follows from the countable-deletion space. -/
theorem op7153 : Curated100Frontier7153 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_separableSpace⟩

/-- TBE-OP-7157 follows from the countable-deletion space. -/
theorem op7157 : Curated100Frontier7157 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_sigmaCompact⟩

/-- TBE-OP-7160 follows from the countable-deletion space. -/
theorem op7160 : Curated100Frontier7160 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_countablyTightSpace⟩

/-- TBE-OP-7162 follows from the countable-deletion space. -/
theorem op7162 : Curated100Frontier7162 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-7247 follows from the countable-deletion space. -/
theorem op7247 : Curated100Frontier7247 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-7252 follows from the countable-deletion space. -/
theorem op7252 : Curated100Frontier7252 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_semiregularSpace⟩

/-- TBE-OP-7253 follows from the countable-deletion space. -/
theorem op7253 : Curated100Frontier7253 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_weaklyLocallyCompact⟩

/-- TBE-OP-7266 follows from the countable-deletion space. -/
theorem op7266 : Curated100Frontier7266 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_submetrizable⟩

/-- TBE-OP-7267 follows from the countable-deletion space. -/
theorem op7267 : Curated100Frontier7267 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_pSpace⟩

/-- TBE-OP-7268 follows from the countable-deletion space. -/
theorem op7268 : Curated100Frontier7268 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_realcompact⟩

/-- TBE-OP-7313 follows from the countable-deletion space. -/
theorem op7313 : Curated100Frontier7313 :=
  ⟨X, inferInstance, has_anticompact, has_hasDispersionPoint, not_locallyConnectedSpace⟩

/-- TBE-OP-7319 follows from the countable-deletion space. -/
theorem op7319 : Curated100Frontier7319 :=
  ⟨X, inferInstance, has_biconnected, has_sequentiallyDiscrete, not_homogeneousSpace⟩

/-- TBE-OP-7376 follows from the countable-deletion space. -/
theorem op7376 : Curated100Frontier7376 :=
  ⟨X, inferInstance, cardinal, has_hasDispersionPoint, has_sequentiallyDiscrete⟩

/-- TBE-OP-7380 follows from the countable-deletion space. -/
theorem op7380 : Curated100Frontier7380 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, no_hereditarilySeparable⟩

/-- TBE-OP-7384 follows from the countable-deletion space. -/
theorem op7384 : Curated100Frontier7384 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7633 follows from the countable-deletion space. -/
theorem op7633 : Curated100Frontier7633 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_radialSpace⟩

/-- TBE-OP-7819 follows from the countable-deletion space. -/
theorem op7819 : Curated100Frontier7819 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_preirreducibleSpace⟩

/-- TBE-OP-7913 follows from the countable-deletion space. -/
theorem op7913 : Curated100Frontier7913 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_sequentiallyDiscrete, not_rigidSpace⟩

/-- TBE-OP-8034 follows from the countable-deletion space. -/
theorem op8034 : Curated100Frontier8034 :=
  ⟨X, inferInstance, has_anticompact, has_hasDispersionPoint, not_separableSpace⟩

/-- TBE-OP-8185 follows from the countable-deletion space. -/
theorem op8185 : Curated100Frontier8185 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_countable⟩

/-- TBE-OP-9043 follows from the countable-deletion space. -/
theorem op9043 : Curated100Frontier9043 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_uniqueSequentialLimits,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-9112 follows from the countable-deletion space. -/
theorem op9112 : Curated100Frontier9112 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_kcSpace, not_countablyMetacompactSpace⟩

/-- TBE-OP-9134 follows from the countable-deletion space. -/
theorem op9134 : Curated100Frontier9134 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_kcSquare, not_countablyMetacompactSpace⟩

/-- TBE-OP-9153 follows from the countable-deletion space. -/
theorem op9153 : Curated100Frontier9153 :=
  ⟨X, inferInstance, has_hasDispersionPoint, no_hasNontrivialConvergentSequence,
    not_separableSpace⟩

/-- TBE-OP-9214 follows from the countable-deletion space. -/
theorem op9214 : Curated100Frontier9214 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_t1, not_countablyMetacompactSpace⟩

/-- TBE-OP-9230 follows from the countable-deletion space. -/
theorem op9230 : Curated100Frontier9230 :=
  ⟨X, inferInstance, has_biconnected, no_hasNontrivialConvergentSequence, not_separableSpace⟩

/-- TBE-OP-9439 follows from the countable-deletion space. -/
theorem op9439 : Curated100Frontier9439 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_cardinalityLessThanC⟩

/-- TBE-OP-9464 follows from the countable-deletion space. -/
theorem op9464 : Curated100Frontier9464 :=
  ⟨X, inferInstance, has_anticompact, has_biconnected, not_separableSpace⟩

/-- TBE-OP-9468 follows from the countable-deletion space. -/
theorem op9468 : Curated100Frontier9468 :=
  ⟨X, inferInstance, has_biconnected, has_sequentiallyDiscrete, not_separableSpace⟩

/-- TBE-OP-9617 follows from the countable-deletion space. -/
theorem op9617 : Curated100Frontier9617 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_separableSpace⟩

/-- TBE-OP-9691 follows from the countable-deletion space. -/
theorem op9691 : Curated100Frontier9691 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_hereditarilySeparable⟩

/-- TBE-OP-9769 follows from the countable-deletion space. -/
theorem op9769 : Curated100Frontier9769 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-9888 follows from the countable-deletion space. -/
theorem op9888 : Curated100Frontier9888 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_countablyTightSpace⟩

/-- TBE-OP-10021 follows from the countable-deletion space. -/
theorem op10021 : Curated100Frontier10021 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_sigmaCompact⟩

/-- TBE-OP-10023 follows from the countable-deletion space. -/
theorem op10023 : Curated100Frontier10023 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, no_metacompact⟩

/-- TBE-OP-10133 follows from the countable-deletion space. -/
theorem op10133 : Curated100Frontier10133 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_hereditarilyLindelof, not_countablyTightSpace⟩

/-- TBE-OP-10202 follows from the countable-deletion space. -/
theorem op10202 : Curated100Frontier10202 :=
  ⟨X, inferInstance, has_biconnected, has_hereditarilyLindelof, not_countablyTightSpace⟩

/-- TBE-OP-10205 follows from the countable-deletion space. -/
theorem op10205 : Curated100Frontier10205 :=
  ⟨X, inferInstance, cardinal, has_fixedPointProperty, has_sequentiallyDiscrete⟩

/-- TBE-OP-10218 follows from the countable-deletion space. -/
theorem op10218 : Curated100Frontier10218 :=
  ⟨X, inferInstance, has_fixedPointProperty, no_hasNontrivialConvergentSequence,
    not_separableSpace⟩

/-- TBE-OP-10250 follows from the countable-deletion space. -/
theorem op10250 : Curated100Frontier10250 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_hereditarilyLindelof,
    not_countablyTightSpace⟩

/-- TBE-OP-10437 follows from the countable-deletion space. -/
theorem op10437 : Curated100Frontier10437 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete,
    not_locallyConnectedSpace⟩

/-- TBE-OP-10517 follows from the countable-deletion space. -/
theorem op10517 : Curated100Frontier10517 :=
  ⟨X, inferInstance, has_biconnected, cardinal, has_sequentiallyDiscrete⟩

/-- TBE-OP-10588 follows from the countable-deletion space. -/
theorem op10588 : Curated100Frontier10588 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_sequentiallyDiscrete, not_homogeneousSpace⟩

/-- TBE-OP-10752 follows from the countable-deletion space. -/
theorem op10752 : Curated100Frontier10752 :=
  ⟨X, inferInstance, has_fixedPointProperty, no_hasNontrivialConvergentSequence,
    not_locallyConnectedSpace⟩

/-- TBE-OP-10816 follows from the countable-deletion space. -/
theorem op10816 : Curated100Frontier10816 :=
  ⟨X, inferInstance, has_anticompact, has_fixedPointProperty, not_separableSpace⟩

/-- TBE-OP-10888 follows from the countable-deletion space. -/
theorem op10888 : Curated100Frontier10888 :=
  ⟨X, inferInstance, has_fixedPointProperty, has_totallyPathDisconnected,
    not_countablyMetacompactSpace⟩

/-- TBE-OP-10926 follows from the countable-deletion space. -/
theorem op10926 : Curated100Frontier10926 :=
  ⟨X, inferInstance, has_anticompact, has_fixedPointProperty, not_locallyConnectedSpace⟩

/-- TBE-OP-11062 follows from the countable-deletion space. -/
theorem op11062 : Curated100Frontier11062 :=
  ⟨X, inferInstance, has_sequentiallyDiscrete, has_stronglyConnected, not_homogeneousSpace⟩

/-- TBE-OP-11080 follows from the countable-deletion space. -/
theorem op11080 : Curated100Frontier11080 :=
  ⟨X, inferInstance, has_hasDispersionPoint, has_kcSquare, not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6653.Apex
