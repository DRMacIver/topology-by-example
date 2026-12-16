/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.Spaces.CountableDeletionApex
public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.Spaces.SparseTwin047
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.ForcingBaseTwin092
import TopologyByExample.Theorems.FullNormalCountableParacompact
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin056
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer010`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp6653/Apex.lean
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TbeOp6683/IntervalCases.lean
section _Consolidated_002

/-!
# Further properties of the interval with a large cocountable attachment

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases

open FrontierMined CocountableAttachment

private theorem has_hereditarilyLindelof : HereditarilyLindelofSpace Large := inferInstance

private theorem has_kcSquare : KCSquare Large := inferInstance

private theorem has_kcSpace : KCSpace Large :=
  kcSpace_of_kcSquare

private theorem has_wellFiltered : WellFilteredSpace Large := by
  have := has_kcSpace
  exact wellFilteredSpace_of_kcSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Large := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space Large := by
  have := has_uniqueSequentialLimits
  exact t1Space_of_uniqueSequentialLimitsSpace

private theorem has_t0 : T0Space Large := by
  have := has_t1
  exact inferInstance

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum Large) := by
  intro h
  have := has_t0
  apply Large.large
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem has_hyperconnected : PreirreducibleSpace Large := inferInstance

private theorem has_stronglyConnected : StronglyConnectedSpace Large :=
  inferInstance

private theorem has_extremallyDisconnected : ExtremallyDisconnected Large :=
  extremallyDisconnected_of_preirreducibleSpace

/-- TBE-OP-7905 follows from the interval with a large cocountable attachment. -/
theorem op7905 : Curated100Frontier7905 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_wellFiltered, no_weightAtMostC⟩

/-- TBE-OP-8178 follows from the interval with a large cocountable attachment. -/
theorem op8178 : Curated100Frontier8178 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSpace, no_weightAtMostC⟩

/-- TBE-OP-8203 follows from the interval with a large cocountable attachment. -/
theorem op8203 : Curated100Frontier8203 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSquare, no_weightAtMostC⟩

/-- TBE-OP-8427 follows from the interval with a large cocountable attachment. -/
theorem op8427 : Curated100Frontier8427 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, Large.large⟩

/-- TBE-OP-8475 follows from the interval with a large cocountable attachment. -/
theorem op8475 : Curated100Frontier8475 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, Large.large⟩

/-- TBE-OP-8499 follows from the interval with a large cocountable attachment. -/
theorem op8499 : Curated100Frontier8499 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_uniqueSequentialLimits, no_weightAtMostC⟩

/-- TBE-OP-8631 follows from the interval with a large cocountable attachment. -/
theorem op8631 : Curated100Frontier8631 :=
  ⟨Large, inferInstance, has_stronglyConnected, has_uniqueSequentialLimits, Large.large⟩

/-- TBE-OP-8684 follows from the interval with a large cocountable attachment. -/
theorem op8684 : Curated100Frontier8684 :=
  ⟨Large, inferInstance, has_kcSpace, has_stronglyConnected, Large.large⟩

/-- TBE-OP-8694 follows from the interval with a large cocountable attachment. -/
theorem op8694 : Curated100Frontier8694 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits, Large.large⟩

/-- TBE-OP-8695 follows from the interval with a large cocountable attachment. -/
theorem op8695 : Curated100Frontier8695 :=
  ⟨Large, inferInstance, has_kcSquare, has_stronglyConnected, Large.large⟩

/-- TBE-OP-8820 follows from the interval with a large cocountable attachment. -/
theorem op8820 : Curated100Frontier8820 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_uniqueSequentialLimits, Large.large⟩

/-- TBE-OP-8885 follows from the interval with a large cocountable attachment. -/
theorem op8885 : Curated100Frontier8885 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSpace, Large.large⟩

/-- TBE-OP-8925 follows from the interval with a large cocountable attachment. -/
theorem op8925 : Curated100Frontier8925 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSquare, Large.large⟩

/-- TBE-OP-8954 follows from the interval with a large cocountable attachment. -/
theorem op8954 : Curated100Frontier8954 :=
  ⟨Large, inferInstance, has_hyperconnected, has_t1, Large.large⟩

/-- TBE-OP-9245 follows from the interval with a large cocountable attachment. -/
theorem op9245 : Curated100Frontier9245 :=
  ⟨Large, inferInstance, has_hyperconnected, has_t1, no_weightAtMostC⟩

/-- TBE-OP-9246 follows from the interval with a large cocountable attachment. -/
theorem op9246 : Curated100Frontier9246 :=
  ⟨Large, inferInstance, has_kcSpace, has_stronglyConnected, no_weightAtMostC⟩

/-- TBE-OP-9397 follows from the interval with a large cocountable attachment. -/
theorem op9397 : Curated100Frontier9397 :=
  ⟨Large, inferInstance, has_extremallyDisconnected, has_uniqueSequentialLimits,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9418 follows from the interval with a large cocountable attachment. -/
theorem op9418 : Curated100Frontier9418 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9471 follows from the interval with a large cocountable attachment. -/
theorem op9471 : Curated100Frontier9471 :=
  ⟨Large, inferInstance, has_extremallyDisconnected, has_kcSpace,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9473 follows from the interval with a large cocountable attachment. -/
theorem op9473 : Curated100Frontier9473 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9564 follows from the interval with a large cocountable attachment. -/
theorem op9564 : Curated100Frontier9564 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits, no_weightAtMostC⟩

/-- TBE-OP-9567 follows from the interval with a large cocountable attachment. -/
theorem op9567 : Curated100Frontier9567 :=
  ⟨Large, inferInstance, has_kcSquare, has_stronglyConnected, no_weightAtMostC⟩

/-- TBE-OP-9866 follows from the interval with a large cocountable attachment. -/
theorem op9866 : Curated100Frontier9866 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, no_weightAtMostC⟩

/-- TBE-OP-9948 follows from the interval with a large cocountable attachment. -/
theorem op9948 : Curated100Frontier9948 :=
  ⟨Large, inferInstance, has_extremallyDisconnected, has_kcSquare,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9953 follows from the interval with a large cocountable attachment. -/
theorem op9953 : Curated100Frontier9953 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-10099 follows from the interval with a large cocountable attachment. -/
theorem op10099 : Curated100Frontier10099 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, no_weightAtMostC⟩

/-- TBE-OP-10261 follows from the interval with a large cocountable attachment. -/
theorem op10261 : Curated100Frontier10261 :=
  ⟨Large, inferInstance, has_hyperconnected, has_t1, Large.not_homogeneous⟩

/-- TBE-OP-10391 follows from the interval with a large cocountable attachment. -/
theorem op10391 : Curated100Frontier10391 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits, Large.not_homogeneous⟩

/-- TBE-OP-10642 follows from the interval with a large cocountable attachment. -/
theorem op10642 : Curated100Frontier10642 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, Large.not_homogeneous⟩

/-- TBE-OP-10715 follows from the interval with a large cocountable attachment. -/
theorem op10715 : Curated100Frontier10715 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, Large.not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases

end

end _Consolidated_002

-- Source: TbeOp6683/UltraCases.lean
section _Consolidated_003

/-!
# Further properties of the cocountable attachment to the ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases

open FrontierMined CocountableAttachment

private theorem has_hyperconnected : PreirreducibleSpace WithBeta := inferInstance

private theorem has_kcSquare : KCSquare WithBeta := inferInstance

private theorem has_kcSpace : KCSpace WithBeta :=
  kcSpace_of_kcSquare

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace WithBeta := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space WithBeta := by
  have := has_uniqueSequentialLimits
  exact t1Space_of_uniqueSequentialLimitsSpace

private theorem has_stronglyConnected : StronglyConnectedSpace WithBeta :=
  inferInstance

/-- TBE-OP-8415 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8415 : Curated100Frontier8415 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-8457 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8457 : Curated100Frontier8457 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected, has_t1⟩

/-- TBE-OP-8563 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8563 : Curated100Frontier8563 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected, has_kcSpace⟩

/-- TBE-OP-8722 follows from the cocountable attachment to the ultrafilter space. -/
theorem op8722 : Curated100Frontier8722 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_hyperconnected, has_kcSquare⟩

/-- TBE-OP-9017 follows from the cocountable attachment to the ultrafilter space. -/
theorem op9017 : Curated100Frontier9017 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_stronglyConnected, has_t1⟩

/-- TBE-OP-9058 follows from the cocountable attachment to the ultrafilter space. -/
theorem op9058 : Curated100Frontier9058 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_stronglyConnected,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-9644 follows from the cocountable attachment to the ultrafilter space. -/
theorem op9644 : Curated100Frontier9644 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_kcSpace, has_stronglyConnected⟩

/-- TBE-OP-10075 follows from the cocountable attachment to the ultrafilter space. -/
theorem op10075 : Curated100Frontier10075 :=
  ⟨WithBeta, inferInstance, WithBeta.containsBetaNat, has_kcSquare, has_stronglyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.UltraCases

end

end _Consolidated_003

-- Source: TbeOp6691/Excluded.lean
section _Consolidated_004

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

end

end _Consolidated_004

-- Source: TbeOp6700/Lists.lean
section _Consolidated_005

/-!
# Further properties of the space of finite lists

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists

open FrontierMined ListDispersion

private theorem not_subsingleton_X : ¬Subsingleton Space := not_subsingleton Space

private theorem has_hasDispersionPoint : HasDispersionPoint Space := inferInstance

private theorem has_t1 : T1Space Space := inferInstance

private theorem has_t0 : T0Space Space :=
  inferInstance

private theorem has_biconnected : BiconnectedSpace Space :=
  inferInstance

private theorem has_countable : Countable Space := inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Space :=
  inferInstance

private theorem no_pathConnected : ¬(PathPreconnectedSpace Space) := by
  intro h
  have := has_totallyPathDisconnected
  apply not_subsingleton_X
  exact TotallyPathDisconnectedSpace.subsingleton

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Space) := by
  intro h
  apply no_pathConnected
  exact pathConnectedSpace_of_hasDispersionPoint_locallyConnected

private theorem no_linearlyOrderable : ¬(∃ o : LinearOrder Space, @OrderTopology Space _
    o.toPreorder) := by
  intro h
  apply not_t2Space
  exact t2Space_of_exists_linearOrder h

private theorem no_finite : ¬(Finite Space) := by
  intro h
  apply no_linearlyOrderable
  exact CompactHausdorff.finite_t1_linearlyOrderable

private theorem no_countablyCompact : ¬(CountablyCompactSpace Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact inferInstance

private theorem no_compact : ¬(CompactSpace Space) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem no_noetherian : ¬(NoetherianSpace Space) := by
  intro h
  apply no_compact
  exact inferInstance

private theorem has_stronglyConnected : StronglyConnectedSpace Space := inferInstance

private theorem has_connected : PreconnectedSpace Space :=
  inferInstance

private theorem has_sober : SoberSpace Space := by
  have := has_t0
  exact t0_hasDispersionPoint_soberSpace

private theorem no_hyperconnected : ¬(PreirreducibleSpace Space) := by
  intro h
  have := has_sober
  apply not_subsingleton_X
  exact subsingleton_of_hyperconnected_t1_sober

private theorem no_extremallyDisconnected : ¬(ExtremallyDisconnected Space) := by
  intro h
  have := has_connected
  apply no_hyperconnected
  exact preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_normal : ¬(NormalSpace Space) := by
  intro h
  apply no_perfectlyNormal
  exact perfectlyNormalSpace_of_countable

private theorem no_ultraconnected : ¬(UltraconnectedSpace Space) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_metrizable : ¬(MetrizableSpace Space) := by
  intro h
  apply not_t2Space
  exact inferInstance

private theorem no_discrete : ¬(DiscreteTopology Space) := by
  intro h
  apply no_metrizable
  exact inferInstance

private theorem no_alexandrov : ¬(AlexandrovDiscrete Space) := by
  intro h
  apply no_discrete
  exact inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace Space) := by
  intro h
  have := has_connected
  apply no_pathConnected
  exact pathPreconnectedSpace_of_locallyPathConnectedSpace

private theorem has_wellFiltered : WellFilteredSpace Space :=
  hasDispersionPoint_wellFilteredSpace

private theorem no_hasIsolatedPoint : ¬(HasIsolatedPoint Space) := by
  intro h
  have := has_connected
  apply not_subsingleton_X
  exact PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

private theorem no_secondCategory : ¬(¬ IsMeagre (Set.univ : Set Space)) := by
  intro h
  apply no_hasIsolatedPoint
  exact hasIsolatedPoint_of_countable_of_not_isMeagre_univ h

private theorem no_baire : ¬(BaireSpace Space) := by
  intro h
  apply not_subsingleton_X
  exact subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp no_secondCategory)

private theorem no_locallyCompact : ¬(LocallyCompactSpace Space) := by
  intro h
  have := has_wellFiltered
  apply no_baire
  exact baireSpace_of_locallyCompact_of_wellFiltered

private theorem no_coreCompact : ¬(CoreCompactSpace Space) := by
  intro h
  have := has_sober
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_secondCountable : SecondCountableTopology Space := inferInstance

private theorem has_firstCountable : FirstCountableTopology Space :=
  inferInstance

private theorem no_pSpace : ¬(PSpace Space) := by
  intro h
  have := has_firstCountable
  apply no_discrete
  exact PSpace.discreteTopology

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Space) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem no_paracompact : ¬(ParacompactSpace Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Space) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_limitPointCompact : ¬(∀ s : Set Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  apply no_countablyCompact
  exact countablyCompactSpace_of_limitPointCompact h

private theorem no_uniqueSequentialLimits : ¬(UniqueSequentialLimitsSpace Space) := by
  intro h
  have := has_firstCountable
  apply not_t2Space
  exact t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

private theorem no_kcSpace : ¬(KCSpace Space) := by
  intro h
  apply no_uniqueSequentialLimits
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem no_coherent : ¬(CoherentSpace Space) := by
  intro h
  have := has_wellFiltered
  have := has_firstCountable
  apply no_kcSpace
  exact OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable

private theorem no_fullyT4 : ¬(FullyT4Space Space) := by
  intro h
  apply not_countablyParacompactSpace
  exact FullyT4Space.countablyParacompactSpace

private theorem no_functionallyHausdorff : ¬(FunctionallyHausdorffSpace Space) := by
  intro h
  apply not_subsingleton_X
  exact subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

private theorem no_completelyRegular : ¬(CompletelyRegularSpace Space) := by
  intro h
  have := has_t0
  apply no_functionallyHausdorff
  exact inferInstance

private theorem no_anticompact : ¬(AnticompactSpace Space) := by
  intro h
  apply no_kcSpace
  exact kcSpace_of_anticompactSpace_of_t1Space

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_urysohn : ¬(T25Space Space) := by
  intro h
  apply not_t2Space
  exact inferInstance

private theorem no_regular : ¬(RegularSpace Space) := by
  intro h
  have := has_t0
  apply no_urysohn
  exact t25Space_of_t0Space_of_regularSpace

private theorem no_sequentiallyDiscrete : ¬(SequentiallyDiscreteSpace Space) := by
  intro h
  apply no_uniqueSequentialLimits
  exact uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem has_hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  by_contra h
  apply no_sequentiallyDiscrete
  exact CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h

/-- TBE-OP-6762 follows from the space of finite lists. -/
theorem op6762 : Curated100Frontier6762 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, has_t0, not_fixedPointProperty⟩

/-- TBE-OP-6883 follows from the space of finite lists. -/
theorem op6883 : Curated100Frontier6883 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_locallyConnected⟩

/-- TBE-OP-6922 follows from the space of finite lists. -/
theorem op6922 : Curated100Frontier6922 :=
  ⟨Space, inferInstance, has_biconnected, no_finite, not_fixedPointProperty⟩

/-- TBE-OP-6929 follows from the space of finite lists. -/
theorem op6929 : Curated100Frontier6929 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_noetherian⟩

/-- TBE-OP-6942 follows from the space of finite lists. -/
theorem op6942 : Curated100Frontier6942 :=
  ⟨Space, inferInstance, has_biconnected, no_compact, not_fixedPointProperty⟩

/-- TBE-OP-6947 follows from the space of finite lists. -/
theorem op6947 : Curated100Frontier6947 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_pathConnected⟩

/-- TBE-OP-6972 follows from the space of finite lists. -/
theorem op6972 : Curated100Frontier6972 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_finite, not_fixedPointProperty⟩

/-- TBE-OP-7001 follows from the space of finite lists. -/
theorem op7001 : Curated100Frontier7001 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_extremallyDisconnected,
    not_fixedPointProperty⟩

/-- TBE-OP-7009 follows from the space of finite lists. -/
theorem op7009 : Curated100Frontier7009 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_ultraconnected⟩

/-- TBE-OP-7017 follows from the space of finite lists. -/
theorem op7017 : Curated100Frontier7017 :=
  ⟨Space, inferInstance, has_biconnected, no_alexandrov, not_fixedPointProperty⟩

/-- TBE-OP-7025 follows from the space of finite lists. -/
theorem op7025 : Curated100Frontier7025 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_locallyPathConnected⟩

/-- TBE-OP-7033 follows from the space of finite lists. -/
theorem op7033 : Curated100Frontier7033 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_locallyCompact⟩

/-- TBE-OP-7035 follows from the space of finite lists. -/
theorem op7035 : Curated100Frontier7035 :=
  ⟨Space, inferInstance, has_biconnected, no_coreCompact, not_fixedPointProperty⟩

/-- TBE-OP-7067 follows from the space of finite lists. -/
theorem op7067 : Curated100Frontier7067 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_noetherian⟩

/-- TBE-OP-7105 follows from the space of finite lists. -/
theorem op7105 : Curated100Frontier7105 :=
  ⟨Space, inferInstance, has_biconnected, no_extremallyDisconnected, not_fixedPointProperty⟩

/-- TBE-OP-7116 follows from the space of finite lists. -/
theorem op7116 : Curated100Frontier7116 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_pSpace⟩

/-- TBE-OP-7169 follows from the space of finite lists. -/
theorem op7169 : Curated100Frontier7169 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_alexandrov, not_fixedPointProperty⟩

/-- TBE-OP-7298 follows from the space of finite lists. -/
theorem op7298 : Curated100Frontier7298 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_countablyParacompactSpace,
    not_fixedPointProperty⟩

/-- TBE-OP-7415 follows from the space of finite lists. -/
theorem op7415 : Curated100Frontier7415 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_compact, not_fixedPointProperty⟩

/-- TBE-OP-7502 follows from the space of finite lists. -/
theorem op7502 : Curated100Frontier7502 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_sequentiallyCompact⟩

/-- TBE-OP-7515 follows from the space of finite lists. -/
theorem op7515 : Curated100Frontier7515 :=
  ⟨Space, inferInstance, has_biconnected, no_countablyCompact, not_fixedPointProperty⟩

/-- TBE-OP-7524 follows from the space of finite lists. -/
theorem op7524 : Curated100Frontier7524 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_paracompact⟩

/-- TBE-OP-7535 follows from the space of finite lists. -/
theorem op7535 : Curated100Frontier7535 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_perfectlyNormal⟩

/-- TBE-OP-7572 follows from the space of finite lists. -/
theorem op7572 : Curated100Frontier7572 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7573 follows from the space of finite lists. -/
theorem op7573 : Curated100Frontier7573 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_limitPointCompact⟩

/-- TBE-OP-7574 follows from the space of finite lists. -/
theorem op7574 : Curated100Frontier7574 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_paracompact⟩

/-- TBE-OP-7575 follows from the space of finite lists. -/
theorem op7575 : Curated100Frontier7575 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_sequentiallyCompact⟩

/-- TBE-OP-7581 follows from the space of finite lists. -/
theorem op7581 : Curated100Frontier7581 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_coherent, not_fixedPointProperty⟩

/-- TBE-OP-7582 follows from the space of finite lists. -/
theorem op7582 : Curated100Frontier7582 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_countablyCompact, not_fixedPointProperty⟩

/-- TBE-OP-7584 follows from the space of finite lists. -/
theorem op7584 : Curated100Frontier7584 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_locallyCompact⟩

/-- TBE-OP-7640 follows from the space of finite lists. -/
theorem op7640 : Curated100Frontier7640 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_hereditarilyParacompact⟩

/-- TBE-OP-7698 follows from the space of finite lists. -/
theorem op7698 : Curated100Frontier7698 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_limitPointCompact⟩

/-- TBE-OP-7712 follows from the space of finite lists. -/
theorem op7712 : Curated100Frontier7712 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_fullyT4⟩

/-- TBE-OP-7715 follows from the space of finite lists. -/
theorem op7715 : Curated100Frontier7715 :=
  ⟨Space, inferInstance, has_biconnected, not_countablyParacompactSpace, not_fixedPointProperty⟩

/-- TBE-OP-7721 follows from the space of finite lists. -/
theorem op7721 : Curated100Frontier7721 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_completelyRegular, not_fixedPointProperty⟩

/-- TBE-OP-7726 follows from the space of finite lists. -/
theorem op7726 : Curated100Frontier7726 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_anticompact, not_fixedPointProperty⟩

/-- TBE-OP-7729 follows from the space of finite lists. -/
theorem op7729 : Curated100Frontier7729 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_completelyNormal, not_fixedPointProperty⟩

/-- TBE-OP-7731 follows from the space of finite lists. -/
theorem op7731 : Curated100Frontier7731 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_pSpace⟩

/-- TBE-OP-7732 follows from the space of finite lists. -/
theorem op7732 : Curated100Frontier7732 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_regular⟩

/-- TBE-OP-7742 follows from the space of finite lists. -/
theorem op7742 : Curated100Frontier7742 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_normal⟩

/-- TBE-OP-7799 follows from the space of finite lists. -/
theorem op7799 : Curated100Frontier7799 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_fullyT4⟩

/-- TBE-OP-7808 follows from the space of finite lists. -/
theorem op7808 : Curated100Frontier7808 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, no_baire, not_fixedPointProperty⟩

/-- TBE-OP-7884 follows from the space of finite lists. -/
theorem op7884 : Curated100Frontier7884 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, has_hasNontrivialConvergentSequence,
    not_fixedPointProperty⟩

/-- TBE-OP-8093 follows from the space of finite lists. -/
theorem op8093 : Curated100Frontier8093 :=
  ⟨Space, inferInstance, has_hasDispersionPoint, not_fixedPointProperty, no_secondCategory⟩

/-- TBE-OP-8128 follows from the space of finite lists. -/
theorem op8128 : Curated100Frontier8128 :=
  ⟨Space, inferInstance, has_biconnected, no_anticompact, not_fixedPointProperty⟩

/-- TBE-OP-8174 follows from the space of finite lists. -/
theorem op8174 : Curated100Frontier8174 :=
  ⟨Space, inferInstance, has_biconnected, not_fixedPointProperty, no_normal⟩

/-- TBE-OP-8197 follows from the space of finite lists. -/
theorem op8197 : Curated100Frontier8197 :=
  ⟨Space, inferInstance, has_biconnected, no_coherent, not_fixedPointProperty⟩

/-- TBE-OP-8316 follows from the space of finite lists. -/
theorem op8316 : Curated100Frontier8316 :=
  ⟨Space, inferInstance, has_biconnected, no_completelyNormal, not_fixedPointProperty⟩

/-- TBE-OP-8369 follows from the space of finite lists. -/
theorem op8369 : Curated100Frontier8369 :=
  ⟨Space, inferInstance, has_biconnected, has_hasNontrivialConvergentSequence,
    not_fixedPointProperty⟩

/-- TBE-OP-9703 follows from the space of finite lists. -/
theorem op9703 : Curated100Frontier9703 :=
  ⟨Space, inferInstance, has_biconnected, no_baire, not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.Lists

end

end _Consolidated_005

-- Source: TbeOp6724/Psi.lean
section _Consolidated_006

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

end

end _Consolidated_006
