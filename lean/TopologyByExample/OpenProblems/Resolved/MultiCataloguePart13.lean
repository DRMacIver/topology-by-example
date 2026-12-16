/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Lucas Wiman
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
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart10
import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart17
import TopologyByExample.Spaces.RigidTreeExamples
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SigmaCompactMetacompact
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.WeightBounds

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart13`

Consolidated from 13 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp6651/Tree.lean
section _Consolidated_001

/-!
# Further properties of the rigid tree layer

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree

open FrontierMined RigidTreeLayer

private theorem not_subsingleton_X : ¬Subsingleton X := not_subsingleton X

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set X) := not_not.mpr meagre

private theorem has_rigid : RigidSpace X := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace X := inferInstance

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace X := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace X :=
  inferInstance

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace X) := by
  intro h
  have := h
  apply not_discrete
  exact SequentiallyDiscreteSpace.discreteTopology

private theorem no_corsonCompact : ¬(CorsonCompactSpace X) := by
  intro h
  have := h
  apply no_frechetUrysohn
  exact CompactHausdorff.corsonCompact_frechetUrysohn

private theorem no_firstCountable : ¬(FirstCountableTopology X) := by
  intro h
  have := h
  apply no_frechetUrysohn
  exact inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology X) := by
  intro h
  have := h
  apply no_firstCountable
  exact inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace X :=
  inferInstance

private theorem has_regular : RegularSpace X := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_anticompact : AnticompactSpace X := inferInstance

private theorem has_wellFiltered : WellFilteredSpace X :=
  anticompact_wellFilteredSpace

private theorem no_baire : ¬(BaireSpace X) := by
  intro h
  have := h
  apply not_subsingleton_X
  exact subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp not_second_category)

private theorem no_locallyCompact : ¬(LocallyCompactSpace X) := by
  intro h
  have := h
  have := has_wellFiltered
  apply no_baire
  exact baireSpace_of_locallyCompact_of_wellFiltered

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace X) := by
  intro h
  have := has_regular
  have := h
  apply no_locallyCompact
  exact locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h
  apply no_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_sigmaLocallyCompact h

private theorem has_t2 : T2Space X :=
  inferInstance

private theorem has_countable : Countable X := inferInstance

private theorem no_scattered : ¬(ScatteredSpace X) := by
  intro h
  have := h
  apply no_baire
  exact baireSpace_of_scatteredSpace

private theorem no_compact : ¬(CompactSpace X) := by
  intro h
  have := h
  have := has_t2
  apply no_scattered
  exact CompactHausdorff.compact_t2_countable_scattered

private theorem no_completelyMetrizable : ¬(IsCompletelyMetrizableSpace X) := by
  intro h
  have := h
  apply no_baire
  exact baireSpace_of_isCompletelyMetrizableSpace

private theorem no_finite : ¬(Finite X) := by
  intro h
  have := h
  apply no_baire
  exact SizeTwoGapResolutions.baireSpace_of_finite

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence X) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem no_dyadic : ¬(DyadicSpace X) := by
  intro h
  have := h
  apply no_hasNontrivialConvergentSequence
  exact CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence no_finite

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase X) := by
  intro h
  have := h
  apply no_firstCountable
  exact inferInstance

private theorem no_metrizable : ¬(MetrizableSpace X) := by
  intro h
  have := h
  apply no_firstCountable
  exact inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet X :=
  inferInstance

private theorem no_locallyConnected : ¬(LocallyConnectedSpace X) := by
  intro h
  have := h
  have := has_totallyDisconnected
  apply not_discrete
  exact discreteTopology_of_locallyConnectedSpace

private theorem no_countablyCompact : ¬(CountablyCompactSpace X) := by
  intro h
  have := h
  have := has_regular
  apply no_baire
  exact baireSpace_of_countablyCompactSpace_of_regularSpace

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace X) := by
  intro h
  have := h
  apply no_finite
  exact finite_of_anticompactSpace_of_seqCompactSpace

private theorem has_separable : SeparableSpace X :=
  inferInstance

private theorem has_countableChainCondition : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have := has_separable
  exact countableChainCondition_of_separableSpace

private theorem no_linearlyOrderable : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    := by
  intro h
  apply no_firstCountable
  exact firstCountableTopology_of_linearlyOrderable_of_ccc h has_countableChainCondition

private theorem no_locallyInjectivelyPathConnected : ¬(LocallyInjectivelyPathConnectedSpace X) := by
  intro h
  have := h
  apply not_discrete
  exact SizeThreeGapResolutions.discreteTopology_of_anticompact_locallyInjectivelyPathConnected

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace X) := by
  intro h
  have := has_t2
  have := h
  apply no_locallyInjectivelyPathConnected
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

private theorem no_sequential : ¬(SequentialSpace X) := by
  intro h
  have := h
  apply not_discrete
  exact discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

private theorem has_hereditarilySeparable : HereditarilySeparableSpace X :=
  CompactHausdorff.countable_hereditarilySeparable

private theorem has_countableTightness : CountablyTightSpace X := by
  have := has_hereditarilySeparable
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem no_radial : ¬(RadialSpace X) := by
  intro h
  have := h
  have := has_countableTightness
  apply no_frechetUrysohn
  exact CompactHausdorff.radial_countablyTight_frechetUrysohn

private theorem has_t1 : T1Space X := by
  have := has_t2
  exact inferInstance

private theorem no_pSpace : ¬(PSpace X) := by
  intro h
  have := h
  have := has_t1
  apply not_discrete
  exact PSpace.discreteTopology_of_countable

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace X) := by
  intro h
  have := h
  apply no_weaklyLocallyCompact
  exact inferInstance

private theorem has_t0 : T0Space X :=
  rigid_t0Space

private theorem has_lindelof : LindelofSpace X :=
  inferInstance

private theorem has_realcompact : RealcompactSpace X := by
  have := has_completelyRegular
  have := has_t0
  have := has_lindelof
  exact realcompactSpace_of_lindelofSpace

private theorem no_pseudocompact : ¬(PseudocompactSpace X) := by
  intro h
  have := has_realcompact
  have := h
  apply no_compact
  exact RealcompactSpace.compactSpace

private theorem no_containsBetaNat : ¬(ContainsBetaNat X) := by
  intro h
  have := h
  have hneg : ¬(AnticompactSpace X) :=
    SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat
  exact hneg has_anticompact

private theorem no_countableDenseHomogeneous : ¬(CountableDenseHomogeneousSpace X) :=
  HomeoGroups.countable_not_discrete_not_cdh not_discrete

private theorem no_hyperconnected : ¬(PreirreducibleSpace X) := by
  intro h
  have := h
  have := has_t2
  apply not_subsingleton_X
  exact subsingleton_of_preirreducibleSpace_of_t2Space

private theorem has_hereditarilyLindelof : HereditarilyLindelofSpace X :=
  hereditarilyLindelofSpace_of_countable

private theorem has_perfectlyNormal : PerfectlyNormalSpace X := by
  have := has_regular
  have := has_hereditarilyLindelof
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace X :=
  inferInstance

private theorem no_stronglyConnected : ¬(StronglyConnectedSpace X) := by
  intro h
  have := h
  have := has_functionallyHausdorff
  apply not_subsingleton_X
  exact subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

private theorem no_connected : ¬(PreconnectedSpace X) := by
  intro h
  have := h
  have := has_totallyDisconnected
  apply not_discrete
  exact discreteTopology_of_preconnectedSpace

private theorem no_biconnected : ¬(BiconnectedSpace X) := by
  intro h
  have := h
  apply no_connected
  exact inferInstance

private theorem has_sober : SoberSpace X := by
  have := has_t2
  exact soberSpace_of_t2Space

private theorem no_coreCompact : ¬(CoreCompactSpace X) := by
  intro h
  have := has_sober
  have := h
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_dSpace : DSpace X := by
  have := has_t0
  have := has_wellFiltered
  exact dSpace_of_wellFilteredSpace

private theorem has_kcSpace : KCSpace X := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_kcSquare : KCSquare X := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_urysohn : T25Space X :=
  inferInstance

private theorem has_submetrizable : SubmetrizableSpace X := by
  have := has_functionallyHausdorff
  exact submetrizableSpace_of_countable_of_functionallyHausdorffSpace

private theorem has_completelyNormal : CompletelyNormalSpace X := by
  have := has_perfectlyNormal
  exact inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem has_normal : NormalSpace X := by
  have := has_regular
  have := has_lindelof
  exact inferInstance

private theorem has_paracompact : ParacompactSpace X := by
  have := has_regular
  have := has_lindelof
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem has_fullyT4 : FullyT4Space X := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space X ∧ T1Space X := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_cardinalityLessThanC : Cardinal.mk X < Cardinal.continuum :=
  countable_cardinalityLessThanContinuum

private theorem has_cardinalityAtMost2ToC : Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  cardinalityLessThanContinuum_atMost has_cardinalityLessThanC

private theorem has_extremallyDisconnected : ExtremallyDisconnected X := inferInstance

private theorem has_countablyParacompact : CountablyParacompactSpace X := by
  have := has_perfectlyNormal
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_alexandrov : ¬(AlexandrovDiscrete X) := by
  intro h
  have := h
  apply no_firstCountable
  exact inferInstance

private theorem no_noetherian : ¬(NoetherianSpace X) := by
  intro h
  have := h
  apply no_locallyConnected
  exact SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

private theorem has_hereditarilyParacompact : HereditarilyParacompactSpace X := by
  have := has_hereditarilyLindelof
  have := has_regular
  exact CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact

private theorem has_weightAtMostC : WeightAtMostContinuum X :=
  countable_weightAtMostContinuum

private theorem has_semiregular : SemiregularSpace X := by
  have := has_regular
  exact inferInstance

private theorem no_injectivelyPathConnected : ¬(InjectivelyPathConnectedSpace X) := by
  intro h
  have := h
  apply not_discrete
  exact SizeThreeGapResolutions.discreteTopology_of_anticompact_injectivelyPathConnected

private theorem no_pathConnected : ¬(PathPreconnectedSpace X) := by
  intro h
  have := has_t2
  have := h
  apply no_injectivelyPathConnected
  exact injectivelyPathConnectedSpace_of_t2_pathPreconnected

private theorem no_ultraconnected : ¬(UltraconnectedSpace X) := by
  intro h
  have := h
  apply no_pathConnected
  exact inferInstance

private theorem no_limitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have := has_t1
  apply no_countablyCompact
  exact countablyCompactSpace_of_limitPointCompact h

private theorem has_sigmaCompact : SigmaCompactSpace X :=
  sigmaCompactSpace_of_countable

private theorem no_homogeneous : ¬(HomogeneousSpace X) := by
  intro h
  have := h
  apply not_subsingleton_X
  exact PolishSpaces.homogeneous_rigid_subsingleton

/-- TBE-OP-6654 follows from the rigid tree layer. -/
theorem op6654 : Curated100Frontier6654 :=
  ⟨X, inferInstance, inferInstance, has_rigid, has_zeroDimensional⟩

/-- TBE-OP-6659 follows from the rigid tree layer. -/
theorem op6659 : Curated100Frontier6659 :=
  ⟨X, inferInstance, inferInstance, has_rigid, has_sequentiallyDiscrete⟩

/-- TBE-OP-6662 follows from the rigid tree layer. -/
theorem op6662 : Curated100Frontier6662 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_corsonCompact⟩

/-- TBE-OP-6673 follows from the rigid tree layer. -/
theorem op6673 : Curated100Frontier6673 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_secondCountable⟩

/-- TBE-OP-6675 follows from the rigid tree layer. -/
theorem op6675 : Curated100Frontier6675 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_sigmaLocallyCompact⟩

/-- TBE-OP-6676 follows from the rigid tree layer. -/
theorem op6676 : Curated100Frontier6676 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_compact⟩

/-- TBE-OP-6677 follows from the rigid tree layer. -/
theorem op6677 : Curated100Frontier6677 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_completelyMetrizable⟩

/-- TBE-OP-6678 follows from the rigid tree layer. -/
theorem op6678 : Curated100Frontier6678 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_dyadic⟩

/-- TBE-OP-6679 follows from the rigid tree layer. -/
theorem op6679 : Curated100Frontier6679 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_corsonCompact⟩

/-- TBE-OP-6702 follows from the rigid tree layer. -/
theorem op6702 : Curated100Frontier6702 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_sigmaLocallyCompact⟩

/-- TBE-OP-6703 follows from the rigid tree layer. -/
theorem op6703 : Curated100Frontier6703 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-6704 follows from the rigid tree layer. -/
theorem op6704 : Curated100Frontier6704 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_compact⟩

/-- TBE-OP-6707 follows from the rigid tree layer. -/
theorem op6707 : Curated100Frontier6707 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_corsonCompact⟩

/-- TBE-OP-6708 follows from the rigid tree layer. -/
theorem op6708 : Curated100Frontier6708 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_dyadic⟩

/-- TBE-OP-6709 follows from the rigid tree layer. -/
theorem op6709 : Curated100Frontier6709 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-6710 follows from the rigid tree layer. -/
theorem op6710 : Curated100Frontier6710 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_secondCountable⟩

/-- TBE-OP-6711 follows from the rigid tree layer. -/
theorem op6711 : Curated100Frontier6711 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_metrizable⟩

/-- TBE-OP-6713 follows from the rigid tree layer. -/
theorem op6713 : Curated100Frontier6713 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_completelyMetrizable⟩

/-- TBE-OP-6714 follows from the rigid tree layer. -/
theorem op6714 : Curated100Frontier6714 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_dyadic⟩

/-- TBE-OP-6715 follows from the rigid tree layer. -/
theorem op6715 : Curated100Frontier6715 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_metrizable⟩

/-- TBE-OP-6716 follows from the rigid tree layer. -/
theorem op6716 : Curated100Frontier6716 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_compact⟩

/-- TBE-OP-6718 follows from the rigid tree layer. -/
theorem op6718 : Curated100Frontier6718 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_secondCountable⟩

/-- TBE-OP-6734 follows from the rigid tree layer. -/
theorem op6734 : Curated100Frontier6734 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_locallyConnected⟩

/-- TBE-OP-6749 follows from the rigid tree layer. -/
theorem op6749 : Curated100Frontier6749 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_weaklyLocallyCompact⟩

/-- TBE-OP-6752 follows from the rigid tree layer. -/
theorem op6752 : Curated100Frontier6752 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_countablyCompact⟩

/-- TBE-OP-6758 follows from the rigid tree layer. -/
theorem op6758 : Curated100Frontier6758 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_completelyMetrizable⟩

/-- TBE-OP-6767 follows from the rigid tree layer. -/
theorem op6767 : Curated100Frontier6767 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_sigmaLocallyCompact⟩

/-- TBE-OP-6768 follows from the rigid tree layer. -/
theorem op6768 : Curated100Frontier6768 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-6795 follows from the rigid tree layer. -/
theorem op6795 : Curated100Frontier6795 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_weaklyLocallyCompact⟩

/-- TBE-OP-6796 follows from the rigid tree layer. -/
theorem op6796 : Curated100Frontier6796 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_frechetUrysohn⟩

/-- TBE-OP-6798 follows from the rigid tree layer. -/
theorem op6798 : Curated100Frontier6798 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_countablyCompact⟩

/-- TBE-OP-6803 follows from the rigid tree layer. -/
theorem op6803 : Curated100Frontier6803 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_firstCountable⟩

/-- TBE-OP-6805 follows from the rigid tree layer. -/
theorem op6805 : Curated100Frontier6805 :=
  ⟨X, inferInstance, has_rigid, no_firstCountable, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-6810 follows from the rigid tree layer. -/
theorem op6810 : Curated100Frontier6810 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_frechetUrysohn⟩

/-- TBE-OP-6815 follows from the rigid tree layer. -/
theorem op6815 : Curated100Frontier6815 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_firstCountable⟩

/-- TBE-OP-6817 follows from the rigid tree layer. -/
theorem op6817 : Curated100Frontier6817 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_weaklyLocallyCompact⟩

/-- TBE-OP-6821 follows from the rigid tree layer. -/
theorem op6821 : Curated100Frontier6821 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_countablyCompact⟩

/-- TBE-OP-6822 follows from the rigid tree layer. -/
theorem op6822 : Curated100Frontier6822 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_frechetUrysohn⟩

/-- TBE-OP-6824 follows from the rigid tree layer. -/
theorem op6824 : Curated100Frontier6824 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_sequentiallyCompact⟩

/-- TBE-OP-6826 follows from the rigid tree layer. -/
theorem op6826 : Curated100Frontier6826 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_firstCountable⟩

/-- TBE-OP-6835 follows from the rigid tree layer. -/
theorem op6835 : Curated100Frontier6835 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_linearlyOrderable⟩

/-- TBE-OP-6848 follows from the rigid tree layer. -/
theorem op6848 : Curated100Frontier6848 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-6851 follows from the rigid tree layer. -/
theorem op6851 : Curated100Frontier6851 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_locallyConnected⟩

/-- TBE-OP-6857 follows from the rigid tree layer. -/
theorem op6857 : Curated100Frontier6857 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_sequential⟩

/-- TBE-OP-6859 follows from the rigid tree layer. -/
theorem op6859 : Curated100Frontier6859 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-6864 follows from the rigid tree layer. -/
theorem op6864 : Curated100Frontier6864 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_radial⟩

/-- TBE-OP-6869 follows from the rigid tree layer. -/
theorem op6869 : Curated100Frontier6869 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_sequential⟩

/-- TBE-OP-6873 follows from the rigid tree layer. -/
theorem op6873 : Curated100Frontier6873 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_frechetUrysohn⟩

/-- TBE-OP-6874 follows from the rigid tree layer. -/
theorem op6874 : Curated100Frontier6874 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_linearlyOrderable⟩

/-- TBE-OP-6877 follows from the rigid tree layer. -/
theorem op6877 : Curated100Frontier6877 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_sequential⟩

/-- TBE-OP-6879 follows from the rigid tree layer. -/
theorem op6879 : Curated100Frontier6879 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_sequentiallyCompact⟩

/-- TBE-OP-6882 follows from the rigid tree layer. -/
theorem op6882 : Curated100Frontier6882 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_locallyPathConnected⟩

/-- TBE-OP-6886 follows from the rigid tree layer. -/
theorem op6886 : Curated100Frontier6886 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_sequential⟩

/-- TBE-OP-6887 follows from the rigid tree layer. -/
theorem op6887 : Curated100Frontier6887 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_pSpace⟩

/-- TBE-OP-6889 follows from the rigid tree layer. -/
theorem op6889 : Curated100Frontier6889 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_linearlyOrderable⟩

/-- TBE-OP-6891 follows from the rigid tree layer. -/
theorem op6891 : Curated100Frontier6891 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_locallyRelativelyCompact⟩

/-- TBE-OP-6892 follows from the rigid tree layer. -/
theorem op6892 : Curated100Frontier6892 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_locallyCompact⟩

/-- TBE-OP-6896 follows from the rigid tree layer. -/
theorem op6896 : Curated100Frontier6896 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_sequentiallyCompact⟩

/-- TBE-OP-6897 follows from the rigid tree layer. -/
theorem op6897 : Curated100Frontier6897 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_pSpace⟩

/-- TBE-OP-6918 follows from the rigid tree layer. -/
theorem op6918 : Curated100Frontier6918 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_metrizable⟩

/-- TBE-OP-6920 follows from the rigid tree layer. -/
theorem op6920 : Curated100Frontier6920 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_baire⟩

/-- TBE-OP-6924 follows from the rigid tree layer. -/
theorem op6924 : Curated100Frontier6924 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_secondCountable⟩

/-- TBE-OP-6927 follows from the rigid tree layer. -/
theorem op6927 : Curated100Frontier6927 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_radial⟩

/-- TBE-OP-6930 follows from the rigid tree layer. -/
theorem op6930 : Curated100Frontier6930 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_baire⟩

/-- TBE-OP-6936 follows from the rigid tree layer. -/
theorem op6936 : Curated100Frontier6936 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_firstCountable⟩

/-- TBE-OP-6946 follows from the rigid tree layer. -/
theorem op6946 : Curated100Frontier6946 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_pSpace⟩

/-- TBE-OP-6950 follows from the rigid tree layer. -/
theorem op6950 : Curated100Frontier6950 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_radial⟩

/-- TBE-OP-7010 follows from the rigid tree layer. -/
theorem op7010 : Curated100Frontier7010 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_secondCountable⟩

/-- TBE-OP-7019 follows from the rigid tree layer. -/
theorem op7019 : Curated100Frontier7019 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_pseudocompact⟩

/-- TBE-OP-7097 follows from the rigid tree layer. -/
theorem op7097 : Curated100Frontier7097 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_pseudocompact⟩

/-- TBE-OP-7102 follows from the rigid tree layer. -/
theorem op7102 : Curated100Frontier7102 :=
  ⟨X, inferInstance, has_rigid, no_containsBetaNat, no_firstCountable⟩

/-- TBE-OP-7103 follows from the rigid tree layer. -/
theorem op7103 : Curated100Frontier7103 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_secondCountable⟩

/-- TBE-OP-7115 follows from the rigid tree layer. -/
theorem op7115 : Curated100Frontier7115 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_pseudocompact⟩

/-- TBE-OP-7117 follows from the rigid tree layer. -/
theorem op7117 : Curated100Frontier7117 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_baire⟩

/-- TBE-OP-7177 follows from the rigid tree layer. -/
theorem op7177 : Curated100Frontier7177 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_compact⟩

/-- TBE-OP-7180 follows from the rigid tree layer. -/
theorem op7180 : Curated100Frontier7180 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_linearlyOrderable⟩

/-- TBE-OP-7204 follows from the rigid tree layer. -/
theorem op7204 : Curated100Frontier7204 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_sequential⟩

/-- TBE-OP-7218 follows from the rigid tree layer. -/
theorem op7218 : Curated100Frontier7218 :=
  ⟨X, inferInstance, has_rigid, no_containsBetaNat, no_frechetUrysohn⟩

/-- TBE-OP-7221 follows from the rigid tree layer. -/
theorem op7221 : Curated100Frontier7221 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_countableDenseHomogeneous⟩

/-- TBE-OP-7314 follows from the rigid tree layer. -/
theorem op7314 : Curated100Frontier7314 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_scattered⟩

/-- TBE-OP-7315 follows from the rigid tree layer. -/
theorem op7315 : Curated100Frontier7315 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_countableDenseHomogeneous⟩

/-- TBE-OP-7353 follows from the rigid tree layer. -/
theorem op7353 : Curated100Frontier7353 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_countableDenseHomogeneous⟩

/-- TBE-OP-7382 follows from the rigid tree layer. -/
theorem op7382 : Curated100Frontier7382 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_countablyCompact⟩

/-- TBE-OP-7388 follows from the rigid tree layer. -/
theorem op7388 : Curated100Frontier7388 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_pSpace⟩

/-- TBE-OP-7390 follows from the rigid tree layer. -/
theorem op7390 : Curated100Frontier7390 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_hyperconnected⟩

/-- TBE-OP-7482 follows from the rigid tree layer. -/
theorem op7482 : Curated100Frontier7482 :=
  ⟨X, inferInstance, has_rigid, no_containsBetaNat, no_sequential⟩

/-- TBE-OP-7494 follows from the rigid tree layer. -/
theorem op7494 : Curated100Frontier7494 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_sigmaLocallyCompact⟩

/-- TBE-OP-7599 follows from the rigid tree layer. -/
theorem op7599 : Curated100Frontier7599 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_secondCountable⟩

/-- TBE-OP-7631 follows from the rigid tree layer. -/
theorem op7631 : Curated100Frontier7631 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_radial⟩

/-- TBE-OP-7636 follows from the rigid tree layer. -/
theorem op7636 : Curated100Frontier7636 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_stronglyConnected⟩

/-- TBE-OP-7637 follows from the rigid tree layer. -/
theorem op7637 : Curated100Frontier7637 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_locallyCompact⟩

/-- TBE-OP-7639 follows from the rigid tree layer. -/
theorem op7639 : Curated100Frontier7639 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_firstCountable⟩

/-- TBE-OP-7641 follows from the rigid tree layer. -/
theorem op7641 : Curated100Frontier7641 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-7665 follows from the rigid tree layer. -/
theorem op7665 : Curated100Frontier7665 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_secondCountable⟩

/-- TBE-OP-7672 follows from the rigid tree layer. -/
theorem op7672 : Curated100Frontier7672 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-7748 follows from the rigid tree layer. -/
theorem op7748 : Curated100Frontier7748 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7756 follows from the rigid tree layer. -/
theorem op7756 : Curated100Frontier7756 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-7770 follows from the rigid tree layer. -/
theorem op7770 : Curated100Frontier7770 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_sequential⟩

/-- TBE-OP-7772 follows from the rigid tree layer. -/
theorem op7772 : Curated100Frontier7772 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_weaklyLocallyCompact⟩

/-- TBE-OP-7774 follows from the rigid tree layer. -/
theorem op7774 : Curated100Frontier7774 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_pseudocompact⟩

/-- TBE-OP-7781 follows from the rigid tree layer. -/
theorem op7781 : Curated100Frontier7781 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_locallyRelativelyCompact⟩

/-- TBE-OP-7784 follows from the rigid tree layer. -/
theorem op7784 : Curated100Frontier7784 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_biconnected⟩

/-- TBE-OP-7793 follows from the rigid tree layer. -/
theorem op7793 : Curated100Frontier7793 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_secondCountable⟩

/-- TBE-OP-7802 follows from the rigid tree layer. -/
theorem op7802 : Curated100Frontier7802 :=
  ⟨X, inferInstance, has_completelyRegular, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-7854 follows from the rigid tree layer. -/
theorem op7854 : Curated100Frontier7854 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_locallyCompact⟩

/-- TBE-OP-7906 follows from the rigid tree layer. -/
theorem op7906 : Curated100Frontier7906 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_connected⟩

/-- TBE-OP-7907 follows from the rigid tree layer. -/
theorem op7907 : Curated100Frontier7907 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_coreCompact⟩

/-- TBE-OP-7912 follows from the rigid tree layer. -/
theorem op7912 : Curated100Frontier7912 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_locallyConnected⟩

/-- TBE-OP-7920 follows from the rigid tree layer. -/
theorem op7920 : Curated100Frontier7920 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_countableDenseHomogeneous⟩

/-- TBE-OP-7927 follows from the rigid tree layer. -/
theorem op7927 : Curated100Frontier7927 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_sigmaLocallyCompact⟩

/-- TBE-OP-7930 follows from the rigid tree layer. -/
theorem op7930 : Curated100Frontier7930 :=
  ⟨X, inferInstance, has_regular, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-7944 follows from the rigid tree layer. -/
theorem op7944 : Curated100Frontier7944 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7946 follows from the rigid tree layer. -/
theorem op7946 : Curated100Frontier7946 :=
  ⟨X, inferInstance, has_countableTightness, has_rigid, no_firstCountable⟩

/-- TBE-OP-7948 follows from the rigid tree layer. -/
theorem op7948 : Curated100Frontier7948 :=
  ⟨X, inferInstance, has_dSpace, has_rigid, no_baire⟩

/-- TBE-OP-7962 follows from the rigid tree layer. -/
theorem op7962 : Curated100Frontier7962 :=
  ⟨X, inferInstance, has_rigid, no_containsBetaNat, no_radial⟩

/-- TBE-OP-7965 follows from the rigid tree layer. -/
theorem op7965 : Curated100Frontier7965 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7969 follows from the rigid tree layer. -/
theorem op7969 : Curated100Frontier7969 :=
  ⟨X, inferInstance, has_completelyRegular, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-7980 follows from the rigid tree layer. -/
theorem op7980 : Curated100Frontier7980 :=
  ⟨X, inferInstance, has_rigid, has_wellFiltered, no_baire⟩

/-- TBE-OP-8014 follows from the rigid tree layer. -/
theorem op8014 : Curated100Frontier8014 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_secondCountable⟩

/-- TBE-OP-8021 follows from the rigid tree layer. -/
theorem op8021 : Curated100Frontier8021 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_baire⟩

/-- TBE-OP-8022 follows from the rigid tree layer. -/
theorem op8022 : Curated100Frontier8022 :=
  ⟨X, inferInstance, has_rigid, no_coreCompact, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8024 follows from the rigid tree layer. -/
theorem op8024 : Curated100Frontier8024 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_weaklyLocallyCompact⟩

/-- TBE-OP-8032 follows from the rigid tree layer. -/
theorem op8032 : Curated100Frontier8032 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_baire⟩

/-- TBE-OP-8042 follows from the rigid tree layer. -/
theorem op8042 : Curated100Frontier8042 :=
  ⟨X, inferInstance, has_completelyRegular, has_rigid, no_baire⟩

/-- TBE-OP-8043 follows from the rigid tree layer. -/
theorem op8043 : Curated100Frontier8043 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_baire⟩

/-- TBE-OP-8059 follows from the rigid tree layer. -/
theorem op8059 : Curated100Frontier8059 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_baire⟩

/-- TBE-OP-8078 follows from the rigid tree layer. -/
theorem op8078 : Curated100Frontier8078 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_baire⟩

/-- TBE-OP-8113 follows from the rigid tree layer. -/
theorem op8113 : Curated100Frontier8113 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_locallyCompact⟩

/-- TBE-OP-8115 follows from the rigid tree layer. -/
theorem op8115 : Curated100Frontier8115 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_secondCountable⟩

/-- TBE-OP-8125 follows from the rigid tree layer. -/
theorem op8125 : Curated100Frontier8125 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-8131 follows from the rigid tree layer. -/
theorem op8131 : Curated100Frontier8131 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_coreCompact⟩

/-- TBE-OP-8136 follows from the rigid tree layer. -/
theorem op8136 : Curated100Frontier8136 :=
  ⟨X, inferInstance, has_regular, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-8144 follows from the rigid tree layer. -/
theorem op8144 : Curated100Frontier8144 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_firstCountable⟩

/-- TBE-OP-8152 follows from the rigid tree layer. -/
theorem op8152 : Curated100Frontier8152 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_baire⟩

/-- TBE-OP-8165 follows from the rigid tree layer. -/
theorem op8165 : Curated100Frontier8165 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_weaklyLocallyCompact⟩

/-- TBE-OP-8180 follows from the rigid tree layer. -/
theorem op8180 : Curated100Frontier8180 :=
  ⟨X, inferInstance, has_rigid, has_sober, no_baire⟩

/-- TBE-OP-8181 follows from the rigid tree layer. -/
theorem op8181 : Curated100Frontier8181 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_baire⟩

/-- TBE-OP-8201 follows from the rigid tree layer. -/
theorem op8201 : Curated100Frontier8201 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_sequential⟩

/-- TBE-OP-8234 follows from the rigid tree layer. -/
theorem op8234 : Curated100Frontier8234 :=
  ⟨X, inferInstance, has_fullyNormal, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-8235 follows from the rigid tree layer. -/
theorem op8235 : Curated100Frontier8235 :=
  ⟨X, inferInstance, has_normal, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-8250 follows from the rigid tree layer. -/
theorem op8250 : Curated100Frontier8250 :=
  ⟨X, inferInstance, has_regular, has_rigid, no_baire⟩

/-- TBE-OP-8259 follows from the rigid tree layer. -/
theorem op8259 : Curated100Frontier8259 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_baire⟩

/-- TBE-OP-8276 follows from the rigid tree layer. -/
theorem op8276 : Curated100Frontier8276 :=
  ⟨X, inferInstance, has_cardinalityAtMost2ToC, has_rigid, no_firstCountable⟩

/-- TBE-OP-8281 follows from the rigid tree layer. -/
theorem op8281 : Curated100Frontier8281 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_fullyNormal, no_baire⟩

/-- TBE-OP-8291 follows from the rigid tree layer. -/
theorem op8291 : Curated100Frontier8291 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_locallyConnected⟩

/-- TBE-OP-8298 follows from the rigid tree layer. -/
theorem op8298 : Curated100Frontier8298 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_radial⟩

/-- TBE-OP-8305 follows from the rigid tree layer. -/
theorem op8305 : Curated100Frontier8305 :=
  ⟨X, inferInstance, has_countablyParacompact, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8308 follows from the rigid tree layer. -/
theorem op8308 : Curated100Frontier8308 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_pSpace⟩

/-- TBE-OP-8311 follows from the rigid tree layer. -/
theorem op8311 : Curated100Frontier8311 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_alexandrov⟩

/-- TBE-OP-8325 follows from the rigid tree layer. -/
theorem op8325 : Curated100Frontier8325 :=
  ⟨X, inferInstance, has_normal, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8326 follows from the rigid tree layer. -/
theorem op8326 : Curated100Frontier8326 :=
  ⟨X, inferInstance, has_rigid, no_noetherian, not_second_category⟩

/-- TBE-OP-8328 follows from the rigid tree layer. -/
theorem op8328 : Curated100Frontier8328 :=
  ⟨X, inferInstance, has_anticompact, has_fullyNormal, no_baire⟩

/-- TBE-OP-8329 follows from the rigid tree layer. -/
theorem op8329 : Curated100Frontier8329 :=
  ⟨X, inferInstance, has_cardinalityAtMost2ToC, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8368 follows from the rigid tree layer. -/
theorem op8368 : Curated100Frontier8368 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_firstCountable⟩

/-- TBE-OP-8382 follows from the rigid tree layer. -/
theorem op8382 : Curated100Frontier8382 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_firstCountable⟩

/-- TBE-OP-8390 follows from the rigid tree layer. -/
theorem op8390 : Curated100Frontier8390 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_secondCountable⟩

/-- TBE-OP-8394 follows from the rigid tree layer. -/
theorem op8394 : Curated100Frontier8394 :=
  ⟨X, inferInstance, has_fullyNormal, has_rigid, no_baire⟩

/-- TBE-OP-8395 follows from the rigid tree layer. -/
theorem op8395 : Curated100Frontier8395 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_baire⟩

/-- TBE-OP-8405 follows from the rigid tree layer. -/
theorem op8405 : Curated100Frontier8405 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8418 follows from the rigid tree layer. -/
theorem op8418 : Curated100Frontier8418 :=
  ⟨X, inferInstance, has_countableTightness, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8421 follows from the rigid tree layer. -/
theorem op8421 : Curated100Frontier8421 :=
  ⟨X, inferInstance, has_hasCountableDispersionSet, has_rigid, no_radial⟩

/-- TBE-OP-8425 follows from the rigid tree layer. -/
theorem op8425 : Curated100Frontier8425 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_frechetUrysohn⟩

/-- TBE-OP-8430 follows from the rigid tree layer. -/
theorem op8430 : Curated100Frontier8430 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_firstCountable⟩

/-- TBE-OP-8519 follows from the rigid tree layer. -/
theorem op8519 : Curated100Frontier8519 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_realcompact, no_baire⟩

/-- TBE-OP-8539 follows from the rigid tree layer. -/
theorem op8539 : Curated100Frontier8539 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_metrizable⟩

/-- TBE-OP-8545 follows from the rigid tree layer. -/
theorem op8545 : Curated100Frontier8545 :=
  ⟨X, inferInstance, has_sequentiallyDiscrete, has_totallySeparated, no_baire⟩

/-- TBE-OP-8553 follows from the rigid tree layer. -/
theorem op8553 : Curated100Frontier8553 :=
  ⟨X, inferInstance, has_paracompact, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8558 follows from the rigid tree layer. -/
theorem op8558 : Curated100Frontier8558 :=
  ⟨X, inferInstance, has_hereditarilyLindelof, has_rigid, no_firstCountable⟩

/-- TBE-OP-8580 follows from the rigid tree layer. -/
theorem op8580 : Curated100Frontier8580 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8589 follows from the rigid tree layer. -/
theorem op8589 : Curated100Frontier8589 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_radial⟩

/-- TBE-OP-8597 follows from the rigid tree layer. -/
theorem op8597 : Curated100Frontier8597 :=
  ⟨X, inferInstance, has_anticompact, has_completelyRegular, no_baire⟩

/-- TBE-OP-8610 follows from the rigid tree layer. -/
theorem op8610 : Curated100Frontier8610 :=
  ⟨X, inferInstance, has_hereditarilyLindelof, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8621 follows from the rigid tree layer. -/
theorem op8621 : Curated100Frontier8621 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_firstCountable⟩

/-- TBE-OP-8639 follows from the rigid tree layer. -/
theorem op8639 : Curated100Frontier8639 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_pSpace⟩

/-- TBE-OP-8640 follows from the rigid tree layer. -/
theorem op8640 : Curated100Frontier8640 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_radial⟩

/-- TBE-OP-8648 follows from the rigid tree layer. -/
theorem op8648 : Curated100Frontier8648 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8660 follows from the rigid tree layer. -/
theorem op8660 : Curated100Frontier8660 :=
  ⟨X, inferInstance, has_hereditarilySeparable, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8661 follows from the rigid tree layer. -/
theorem op8661 : Curated100Frontier8661 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8672 follows from the rigid tree layer. -/
theorem op8672 : Curated100Frontier8672 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_functionallyHausdorff, no_baire⟩

/-- TBE-OP-8750 follows from the rigid tree layer. -/
theorem op8750 : Curated100Frontier8750 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_alexandrov⟩

/-- TBE-OP-8765 follows from the rigid tree layer. -/
theorem op8765 : Curated100Frontier8765 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-8770 follows from the rigid tree layer. -/
theorem op8770 : Curated100Frontier8770 :=
  ⟨X, inferInstance, has_countablyParacompact, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-8775 follows from the rigid tree layer. -/
theorem op8775 : Curated100Frontier8775 :=
  ⟨X, inferInstance, has_rigid, no_compact, not_second_category⟩

/-- TBE-OP-8784 follows from the rigid tree layer. -/
theorem op8784 : Curated100Frontier8784 :=
  ⟨X, inferInstance, has_anticompact, has_regular, no_baire⟩

/-- TBE-OP-8794 follows from the rigid tree layer. -/
theorem op8794 : Curated100Frontier8794 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_secondCountable⟩

/-- TBE-OP-8795 follows from the rigid tree layer. -/
theorem op8795 : Curated100Frontier8795 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_sequential⟩

/-- TBE-OP-8808 follows from the rigid tree layer. -/
theorem op8808 : Curated100Frontier8808 :=
  ⟨X, inferInstance, has_hereditarilySeparable, has_rigid, no_sequential⟩

/-- TBE-OP-8813 follows from the rigid tree layer. -/
theorem op8813 : Curated100Frontier8813 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_sequential⟩

/-- TBE-OP-8814 follows from the rigid tree layer. -/
theorem op8814 : Curated100Frontier8814 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_radial⟩

/-- TBE-OP-8817 follows from the rigid tree layer. -/
theorem op8817 : Curated100Frontier8817 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_baire⟩

/-- TBE-OP-8833 follows from the rigid tree layer. -/
theorem op8833 : Curated100Frontier8833 :=
  ⟨X, inferInstance, has_rigid, has_weightAtMostC, no_firstCountable⟩

/-- TBE-OP-8840 follows from the rigid tree layer. -/
theorem op8840 : Curated100Frontier8840 :=
  ⟨X, inferInstance, has_cardinalityAtMost2ToC, has_rigid, no_sequential⟩

/-- TBE-OP-8845 follows from the rigid tree layer. -/
theorem op8845 : Curated100Frontier8845 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_sequential⟩

/-- TBE-OP-8862 follows from the rigid tree layer. -/
theorem op8862 : Curated100Frontier8862 :=
  ⟨X, inferInstance, has_completelyRegular, has_extremallyDisconnected, no_baire⟩

/-- TBE-OP-8865 follows from the rigid tree layer. -/
theorem op8865 : Curated100Frontier8865 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-8882 follows from the rigid tree layer. -/
theorem op8882 : Curated100Frontier8882 :=
  ⟨X, inferInstance, has_paracompact, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-8883 follows from the rigid tree layer. -/
theorem op8883 : Curated100Frontier8883 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_sequential⟩

/-- TBE-OP-8895 follows from the rigid tree layer. -/
theorem op8895 : Curated100Frontier8895 :=
  ⟨X, inferInstance, has_rigid, no_frechetUrysohn, not_second_category⟩

/-- TBE-OP-8909 follows from the rigid tree layer. -/
theorem op8909 : Curated100Frontier8909 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_sequential⟩

/-- TBE-OP-8921 follows from the rigid tree layer. -/
theorem op8921 : Curated100Frontier8921 :=
  ⟨X, inferInstance, has_completelyNormal, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-8924 follows from the rigid tree layer. -/
theorem op8924 : Curated100Frontier8924 :=
  ⟨X, inferInstance, has_sequentiallyDiscrete, has_zeroDimensional, no_baire⟩

/-- TBE-OP-9006 follows from the rigid tree layer. -/
theorem op9006 : Curated100Frontier9006 :=
  ⟨X, inferInstance, has_realcompact, has_rigid, no_baire⟩

/-- TBE-OP-9021 follows from the rigid tree layer. -/
theorem op9021 : Curated100Frontier9021 :=
  ⟨X, inferInstance, has_rigid, no_alexandrov, not_second_category⟩

/-- TBE-OP-9039 follows from the rigid tree layer. -/
theorem op9039 : Curated100Frontier9039 :=
  ⟨X, inferInstance, has_completelyNormal, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9046 follows from the rigid tree layer. -/
theorem op9046 : Curated100Frontier9046 :=
  ⟨X, inferInstance, has_rigid, no_radial, not_second_category⟩

/-- TBE-OP-9090 follows from the rigid tree layer. -/
theorem op9090 : Curated100Frontier9090 :=
  ⟨X, inferInstance, has_hereditarilySeparable, has_rigid, no_firstCountable⟩

/-- TBE-OP-9096 follows from the rigid tree layer. -/
theorem op9096 : Curated100Frontier9096 :=
  ⟨X, inferInstance, has_cardinalityAtMost2ToC, has_rigid, no_radial⟩

/-- TBE-OP-9107 follows from the rigid tree layer. -/
theorem op9107 : Curated100Frontier9107 :=
  ⟨X, inferInstance, has_zeroDimensional, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9131 follows from the rigid tree layer. -/
theorem op9131 : Curated100Frontier9131 :=
  ⟨X, inferInstance, has_fullyT4, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9136 follows from the rigid tree layer. -/
theorem op9136 : Curated100Frontier9136 :=
  ⟨X, inferInstance, has_rigid, has_weightAtMostC, no_frechetUrysohn⟩

/-- TBE-OP-9166 follows from the rigid tree layer. -/
theorem op9166 : Curated100Frontier9166 :=
  ⟨X, inferInstance, has_rigid, no_firstCountable, not_second_category⟩

/-- TBE-OP-9169 follows from the rigid tree layer. -/
theorem op9169 : Curated100Frontier9169 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_radial⟩

/-- TBE-OP-9211 follows from the rigid tree layer. -/
theorem op9211 : Curated100Frontier9211 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-9225 follows from the rigid tree layer. -/
theorem op9225 : Curated100Frontier9225 :=
  ⟨X, inferInstance, has_anticompact, has_perfectlyNormal, no_baire⟩

/-- TBE-OP-9251 follows from the rigid tree layer. -/
theorem op9251 : Curated100Frontier9251 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, no_baire⟩

/-- TBE-OP-9267 follows from the rigid tree layer. -/
theorem op9267 : Curated100Frontier9267 :=
  ⟨X, inferInstance, has_anticompact, has_normal, no_baire⟩

/-- TBE-OP-9268 follows from the rigid tree layer. -/
theorem op9268 : Curated100Frontier9268 :=
  ⟨X, inferInstance, has_anticompact, has_realcompact, no_baire⟩

/-- TBE-OP-9280 follows from the rigid tree layer. -/
theorem op9280 : Curated100Frontier9280 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_sequential⟩

/-- TBE-OP-9282 follows from the rigid tree layer. -/
theorem op9282 : Curated100Frontier9282 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_totallyDisconnected, no_baire⟩

/-- TBE-OP-9295 follows from the rigid tree layer. -/
theorem op9295 : Curated100Frontier9295 :=
  ⟨X, inferInstance, has_anticompact, has_fullyT4, no_baire⟩

/-- TBE-OP-9298 follows from the rigid tree layer. -/
theorem op9298 : Curated100Frontier9298 :=
  ⟨X, inferInstance, has_countableTightness, has_rigid, no_sequential⟩

/-- TBE-OP-9313 follows from the rigid tree layer. -/
theorem op9313 : Curated100Frontier9313 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_locallyConnected⟩

/-- TBE-OP-9353 follows from the rigid tree layer. -/
theorem op9353 : Curated100Frontier9353 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_frechetUrysohn⟩

/-- TBE-OP-9373 follows from the rigid tree layer. -/
theorem op9373 : Curated100Frontier9373 :=
  ⟨X, inferInstance, has_anticompact, has_zeroDimensional, no_baire⟩

/-- TBE-OP-9385 follows from the rigid tree layer. -/
theorem op9385 : Curated100Frontier9385 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_radial⟩

/-- TBE-OP-9411 follows from the rigid tree layer. -/
theorem op9411 : Curated100Frontier9411 :=
  ⟨X, inferInstance, has_hereditarilyLindelof, has_rigid, no_sequential⟩

/-- TBE-OP-9413 follows from the rigid tree layer. -/
theorem op9413 : Curated100Frontier9413 :=
  ⟨X, inferInstance, has_hereditarilyLindelof, has_rigid, no_radial⟩

/-- TBE-OP-9414 follows from the rigid tree layer. -/
theorem op9414 : Curated100Frontier9414 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_sequential⟩

/-- TBE-OP-9415 follows from the rigid tree layer. -/
theorem op9415 : Curated100Frontier9415 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_radial⟩

/-- TBE-OP-9428 follows from the rigid tree layer. -/
theorem op9428 : Curated100Frontier9428 :=
  ⟨X, inferInstance, has_rigid, has_weightAtMostC, no_sequential⟩

/-- TBE-OP-9436 follows from the rigid tree layer. -/
theorem op9436 : Curated100Frontier9436 :=
  ⟨X, inferInstance, has_realcompact, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-9458 follows from the rigid tree layer. -/
theorem op9458 : Curated100Frontier9458 :=
  ⟨X, inferInstance, has_rigid, has_weightAtMostC, no_radial⟩

/-- TBE-OP-9529 follows from the rigid tree layer. -/
theorem op9529 : Curated100Frontier9529 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_sober, no_baire⟩

/-- TBE-OP-9530 follows from the rigid tree layer. -/
theorem op9530 : Curated100Frontier9530 :=
  ⟨X, inferInstance, has_rigid, has_semiregular, no_baire⟩

/-- TBE-OP-9548 follows from the rigid tree layer. -/
theorem op9548 : Curated100Frontier9548 :=
  ⟨X, inferInstance, has_anticompact, has_countablyParacompact, no_baire⟩

/-- TBE-OP-9608 follows from the rigid tree layer. -/
theorem op9608 : Curated100Frontier9608 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_locallyCompact⟩

/-- TBE-OP-9640 follows from the rigid tree layer. -/
theorem op9640 : Curated100Frontier9640 :=
  ⟨X, inferInstance, has_anticompact, has_totallySeparated, no_baire⟩

/-- TBE-OP-9654 follows from the rigid tree layer. -/
theorem op9654 : Curated100Frontier9654 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-9658 follows from the rigid tree layer. -/
theorem op9658 : Curated100Frontier9658 :=
  ⟨X, inferInstance, has_perfectlyNormal, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9672 follows from the rigid tree layer. -/
theorem op9672 : Curated100Frontier9672 :=
  ⟨X, inferInstance, has_anticompact, has_paracompact, no_baire⟩

/-- TBE-OP-9682 follows from the rigid tree layer. -/
theorem op9682 : Curated100Frontier9682 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_locallyCompact⟩

/-- TBE-OP-9707 follows from the rigid tree layer. -/
theorem op9707 : Curated100Frontier9707 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_baire⟩

/-- TBE-OP-9709 follows from the rigid tree layer. -/
theorem op9709 : Curated100Frontier9709 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_radial⟩

/-- TBE-OP-9721 follows from the rigid tree layer. -/
theorem op9721 : Curated100Frontier9721 :=
  ⟨X, inferInstance, has_rigid, no_countablyCompact, not_second_category⟩

/-- TBE-OP-9730 follows from the rigid tree layer. -/
theorem op9730 : Curated100Frontier9730 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_firstCountable⟩

/-- TBE-OP-9771 follows from the rigid tree layer. -/
theorem op9771 : Curated100Frontier9771 :=
  ⟨X, inferInstance, has_rigid, no_pseudocompact, not_second_category⟩

/-- TBE-OP-9772 follows from the rigid tree layer. -/
theorem op9772 : Curated100Frontier9772 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_radial⟩

/-- TBE-OP-9790 follows from the rigid tree layer. -/
theorem op9790 : Curated100Frontier9790 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_locallyConnected⟩

/-- TBE-OP-9811 follows from the rigid tree layer. -/
theorem op9811 : Curated100Frontier9811 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_coreCompact⟩

/-- TBE-OP-9871 follows from the rigid tree layer. -/
theorem op9871 : Curated100Frontier9871 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_sequentiallyCompact⟩

/-- TBE-OP-9896 follows from the rigid tree layer. -/
theorem op9896 : Curated100Frontier9896 :=
  ⟨X, inferInstance, has_rigid, no_locallyConnected, not_second_category⟩

/-- TBE-OP-9936 follows from the rigid tree layer. -/
theorem op9936 : Curated100Frontier9936 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_sequentiallyDiscrete, no_scattered⟩

/-- TBE-OP-9983 follows from the rigid tree layer. -/
theorem op9983 : Curated100Frontier9983 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_ultraconnected⟩

/-- TBE-OP-9984 follows from the rigid tree layer. -/
theorem op9984 : Curated100Frontier9984 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_weaklyLocallyCompact⟩

/-- TBE-OP-9996 follows from the rigid tree layer. -/
theorem op9996 : Curated100Frontier9996 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_limitPointCompact⟩

/-- TBE-OP-10016 follows from the rigid tree layer. -/
theorem op10016 : Curated100Frontier10016 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-10059 follows from the rigid tree layer. -/
theorem op10059 : Curated100Frontier10059 :=
  ⟨X, inferInstance, has_anticompact, has_completelyNormal, no_baire⟩

/-- TBE-OP-10073 follows from the rigid tree layer. -/
theorem op10073 : Curated100Frontier10073 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_weaklyLocallyCompact⟩

/-- TBE-OP-10111 follows from the rigid tree layer. -/
theorem op10111 : Curated100Frontier10111 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_sigmaLocallyCompact⟩

/-- TBE-OP-10112 follows from the rigid tree layer. -/
theorem op10112 : Curated100Frontier10112 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_stronglyConnected⟩

/-- TBE-OP-10143 follows from the rigid tree layer. -/
theorem op10143 : Curated100Frontier10143 :=
  ⟨X, inferInstance, has_rigid, no_locallyCompact, not_second_category⟩

/-- TBE-OP-10195 follows from the rigid tree layer. -/
theorem op10195 : Curated100Frontier10195 :=
  ⟨X, inferInstance, has_anticompact, has_hereditarilyParacompact, no_baire⟩

/-- TBE-OP-10236 follows from the rigid tree layer. -/
theorem op10236 : Curated100Frontier10236 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_sequentiallyDiscrete, no_baire⟩

/-- TBE-OP-10245 follows from the rigid tree layer. -/
theorem op10245 : Curated100Frontier10245 :=
  ⟨X, inferInstance, has_rigid, no_connected, not_second_category⟩

/-- TBE-OP-10262 follows from the rigid tree layer. -/
theorem op10262 : Curated100Frontier10262 :=
  ⟨X, inferInstance, has_rigid, no_limitPointCompact, not_second_category⟩

/-- TBE-OP-10300 follows from the rigid tree layer. -/
theorem op10300 : Curated100Frontier10300 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-10344 follows from the rigid tree layer. -/
theorem op10344 : Curated100Frontier10344 :=
  ⟨X, inferInstance, has_rigid, has_sigmaCompact, no_sigmaLocallyCompact⟩

/-- TBE-OP-10360 follows from the rigid tree layer. -/
theorem op10360 : Curated100Frontier10360 :=
  ⟨X, inferInstance, has_sequentiallyDiscrete, has_submetrizable, no_baire⟩

/-- TBE-OP-10377 follows from the rigid tree layer. -/
theorem op10377 : Curated100Frontier10377 :=
  ⟨X, inferInstance, has_rigid, no_coreCompact, not_second_category⟩

/-- TBE-OP-10451 follows from the rigid tree layer. -/
theorem op10451 : Curated100Frontier10451 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_perfectlyNormal, no_baire⟩

/-- TBE-OP-10494 follows from the rigid tree layer. -/
theorem op10494 : Curated100Frontier10494 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, no_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10526 follows from the rigid tree layer. -/
theorem op10526 : Curated100Frontier10526 :=
  ⟨X, inferInstance, has_extremallyDisconnected, no_locallyConnected, not_second_category⟩

/-- TBE-OP-10567 follows from the rigid tree layer. -/
theorem op10567 : Curated100Frontier10567 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-10581 follows from the rigid tree layer. -/
theorem op10581 : Curated100Frontier10581 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_pSpace⟩

/-- TBE-OP-10584 follows from the rigid tree layer. -/
theorem op10584 : Curated100Frontier10584 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-10652 follows from the rigid tree layer. -/
theorem op10652 : Curated100Frontier10652 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_scattered⟩

/-- TBE-OP-10661 follows from the rigid tree layer. -/
theorem op10661 : Curated100Frontier10661 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_coreCompact⟩

/-- TBE-OP-10662 follows from the rigid tree layer. -/
theorem op10662 : Curated100Frontier10662 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_locallyConnected⟩

/-- TBE-OP-10718 follows from the rigid tree layer. -/
theorem op10718 : Curated100Frontier10718 :=
  ⟨X, inferInstance, has_rigid, no_locallyPathConnected, not_second_category⟩

/-- TBE-OP-10719 follows from the rigid tree layer. -/
theorem op10719 : Curated100Frontier10719 :=
  ⟨X, inferInstance, has_rigid, no_locallyRelativelyCompact, not_second_category⟩

/-- TBE-OP-10721 follows from the rigid tree layer. -/
theorem op10721 : Curated100Frontier10721 :=
  ⟨X, inferInstance, has_anticompact, has_submetrizable, no_baire⟩

/-- TBE-OP-10806 follows from the rigid tree layer. -/
theorem op10806 : Curated100Frontier10806 :=
  ⟨X, inferInstance, has_rigid, no_hasNontrivialConvergentSequence, no_pseudocompact⟩

/-- TBE-OP-10831 follows from the rigid tree layer. -/
theorem op10831 : Curated100Frontier10831 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_pSpace⟩

/-- TBE-OP-10894 follows from the rigid tree layer. -/
theorem op10894 : Curated100Frontier10894 :=
  ⟨X, inferInstance, has_rigid, no_pSpace, not_second_category⟩

/-- TBE-OP-10895 follows from the rigid tree layer. -/
theorem op10895 : Curated100Frontier10895 :=
  ⟨X, inferInstance, has_rigid, no_pathConnected, not_second_category⟩

/-- TBE-OP-10929 follows from the rigid tree layer. -/
theorem op10929 : Curated100Frontier10929 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_limitPointCompact⟩

/-- TBE-OP-10930 follows from the rigid tree layer. -/
theorem op10930 : Curated100Frontier10930 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_pseudocompact⟩

/-- TBE-OP-10955 follows from the rigid tree layer. -/
theorem op10955 : Curated100Frontier10955 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_limitPointCompact⟩

/-- TBE-OP-10957 follows from the rigid tree layer. -/
theorem op10957 : Curated100Frontier10957 :=
  ⟨X, inferInstance, has_cardinalityLessThanC, has_rigid, no_pseudocompact⟩

/-- TBE-OP-10975 follows from the rigid tree layer. -/
theorem op10975 : Curated100Frontier10975 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_limitPointCompact⟩

/-- TBE-OP-10976 follows from the rigid tree layer. -/
theorem op10976 : Curated100Frontier10976 :=
  ⟨X, inferInstance, has_countable, has_rigid, no_pseudocompact⟩

/-- TBE-OP-10984 follows from the rigid tree layer. -/
theorem op10984 : Curated100Frontier10984 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_rigid, no_locallyConnected⟩

/-- TBE-OP-10985 follows from the rigid tree layer. -/
theorem op10985 : Curated100Frontier10985 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, no_scattered⟩

/-- TBE-OP-11063 follows from the rigid tree layer. -/
theorem op11063 : Curated100Frontier11063 :=
  ⟨X, inferInstance, has_totallyDisconnected, no_homogeneous, not_second_category⟩

/-- TBE-OP-11064 follows from the rigid tree layer. -/
theorem op11064 : Curated100Frontier11064 :=
  ⟨X, inferInstance, has_totallySeparated, no_homogeneous, not_second_category⟩

/-- TBE-OP-11113 follows from the rigid tree layer. -/
theorem op11113 : Curated100Frontier11113 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_rigid, no_pseudocompact⟩

/-- TBE-OP-11152 follows from the rigid tree layer. -/
theorem op11152 : Curated100Frontier11152 :=
  ⟨X, inferInstance, has_zeroDimensional, no_homogeneous, not_second_category⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6651.Tree

end
end _Consolidated_001

-- Source: TbeOp6671/Rational.lean
section _Consolidated_002

/-!
# Further properties of the rigid rational sequence space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational

open FrontierMined RigidRationalSequence

private theorem not_subsingleton_X : ¬Subsingleton Space := not_subsingleton Space

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set Space) :=
  not_not.mpr meagre

private theorem has_rigid : RigidSpace Space := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Space := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Space :=
  inferInstance

private theorem no_connected : ¬(PreconnectedSpace Space) := by
  intro h
  have := has_totallyDisconnected
  apply not_subsingleton_X
  exact subsingleton_of_preconnected_totallyDisconnected

private theorem has_zeroDimensional : ZeroDimensionalSpace Space := inferInstance

private theorem has_t2 : T2Space Space :=
  inferInstance

private theorem has_urysohn : T25Space Space :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Space :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Space :=
  inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelof
  exact inferInstance

private theorem no_countable : ¬(Countable Space) := by
  intro h
  apply not_lindelof
  exact inferInstance

private theorem no_pathConnected : ¬(PathPreconnectedSpace Space) := by
  intro h
  apply no_connected
  exact inferInstance

private theorem has_kcSpace : KCSpace Space := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_kcSquare : KCSquare Space := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem no_paracompact : ¬(ParacompactSpace Space) := by
  intro h
  apply not_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Space) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Space) := by
  intro h
  apply not_lindelof
  exact inferInstance

private theorem has_regular : RegularSpace Space := by
  have := has_completelyRegular
  exact inferInstance

private theorem no_fullyT4 : ¬(FullyT4Space Space) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space Space ∧ T1Space Space) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_simplyConnected : ¬(SimplyConnectedSpace Space) := by
  intro h
  apply no_connected
  exact CWComplexes.simplyConnected_connected

private theorem has_t1 : T1Space Space := inferInstance

private theorem has_wellFiltered : WellFilteredSpace Space := by
  have := has_regular
  exact regular_wellFilteredSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Space := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_sober : SoberSpace Space := by
  have := has_t2
  exact soberSpace_of_t2Space

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) := by
  intro h
  apply not_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fixedPointProperty : ¬(FixedPointProperty Space) := by
  intro h
  apply no_connected
  exact PolishSpaces.fixedPointProperty_preconnected

private theorem has_dSpace : DSpace Space :=
  dSpace_of_t1Space

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Space < Cardinal.continuum) :=
  cardinalityContinuum_not_less cardinality

private theorem has_nontrivialConvergentSequence : HasNontrivialConvergentSequence Space :=
  inferInstance

private theorem no_anticompact : ¬(AnticompactSpace Space) := by
  intro h
  have hneg : ¬(HasNontrivialConvergentSequence Space) :=
    not_hasNontrivialConvergentSequence_of_anticompactSpace
  exact hneg has_nontrivialConvergentSequence

private theorem no_sequentiallyDiscrete : ¬(SequentiallyDiscreteSpace Space) := by
  intro h
  have hneg : ¬(HasNontrivialConvergentSequence Space) :=
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  exact hneg has_nontrivialConvergentSequence

private theorem no_extremallyDisconnected : ¬(ExtremallyDisconnected Space) := by
  intro h
  have := has_t2
  apply no_sequentiallyDiscrete
  exact SequentiallyDiscreteSpace.of_extremallyDisconnected

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Space := by
  have := has_regular
  exact inferInstance

private theorem has_countableDispersionSet : HasCountableDispersionSet Space := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem no_baire : ¬(BaireSpace Space) := by
  intro h
  apply not_subsingleton_X
  exact subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp not_second_category)

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Space) := by
  intro h
  apply not_sequential
  exact inferInstance

/-- TBE-OP-6668 follows from the rigid rational sequence space. -/
theorem op6668 : Curated100Frontier6668 :=
  ⟨Space, inferInstance, has_rigid, no_connected, not_normal⟩

/-- TBE-OP-6693 follows from the rigid rational sequence space. -/
theorem op6693 : Curated100Frontier6693 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_lindelof⟩

/-- TBE-OP-6694 follows from the rigid rational sequence space. -/
theorem op6694 : Curated100Frontier6694 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_hereditarilySeparable⟩

/-- TBE-OP-6695 follows from the rigid rational sequence space. -/
theorem op6695 : Curated100Frontier6695 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_hereditarilySeparable⟩

/-- TBE-OP-6696 follows from the rigid rational sequence space. -/
theorem op6696 : Curated100Frontier6696 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6699 follows from the rigid rational sequence space. -/
theorem op6699 : Curated100Frontier6699 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6701 follows from the rigid rational sequence space. -/
theorem op6701 : Curated100Frontier6701 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_hereditarilyLindelof⟩

/-- TBE-OP-6706 follows from the rigid rational sequence space. -/
theorem op6706 : Curated100Frontier6706 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_countable⟩

/-- TBE-OP-6712 follows from the rigid rational sequence space. -/
theorem op6712 : Curated100Frontier6712 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_countable⟩

/-- TBE-OP-6727 follows from the rigid rational sequence space. -/
theorem op6727 : Curated100Frontier6727 :=
  ⟨Space, inferInstance, has_rigid, not_normal, no_pathConnected⟩

/-- TBE-OP-6728 follows from the rigid rational sequence space. -/
theorem op6728 : Curated100Frontier6728 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_countablyParacompact⟩

/-- TBE-OP-6737 follows from the rigid rational sequence space. -/
theorem op6737 : Curated100Frontier6737 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_metacompact⟩

/-- TBE-OP-6740 follows from the rigid rational sequence space. -/
theorem op6740 : Curated100Frontier6740 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6741 follows from the rigid rational sequence space. -/
theorem op6741 : Curated100Frontier6741 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6742 follows from the rigid rational sequence space. -/
theorem op6742 : Curated100Frontier6742 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_normal⟩

/-- TBE-OP-6743 follows from the rigid rational sequence space. -/
theorem op6743 : Curated100Frontier6743 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_hereditarilyParacompact⟩

/-- TBE-OP-6744 follows from the rigid rational sequence space. -/
theorem op6744 : Curated100Frontier6744 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_sigmaCompact⟩

/-- TBE-OP-6745 follows from the rigid rational sequence space. -/
theorem op6745 : Curated100Frontier6745 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6754 follows from the rigid rational sequence space. -/
theorem op6754 : Curated100Frontier6754 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_hereditarilySeparable⟩

/-- TBE-OP-6755 follows from the rigid rational sequence space. -/
theorem op6755 : Curated100Frontier6755 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_sigmaCompact⟩

/-- TBE-OP-6757 follows from the rigid rational sequence space. -/
theorem op6757 : Curated100Frontier6757 :=
  ⟨Space, inferInstance, has_rigid, has_t2, no_fullyNormal⟩

/-- TBE-OP-6760 follows from the rigid rational sequence space. -/
theorem op6760 : Curated100Frontier6760 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_hereditarilyLindelof⟩

/-- TBE-OP-6764 follows from the rigid rational sequence space. -/
theorem op6764 : Curated100Frontier6764 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_hereditarilyParacompact⟩

/-- TBE-OP-6765 follows from the rigid rational sequence space. -/
theorem op6765 : Curated100Frontier6765 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_paracompact⟩

/-- TBE-OP-6769 follows from the rigid rational sequence space. -/
theorem op6769 : Curated100Frontier6769 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_fullyNormal⟩

/-- TBE-OP-6770 follows from the rigid rational sequence space. -/
theorem op6770 : Curated100Frontier6770 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_countable⟩

/-- TBE-OP-6779 follows from the rigid rational sequence space. -/
theorem op6779 : Curated100Frontier6779 :=
  ⟨Space, inferInstance, has_rigid, not_normal, no_simplyConnected⟩

/-- TBE-OP-6780 follows from the rigid rational sequence space. -/
theorem op6780 : Curated100Frontier6780 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_normal⟩

/-- TBE-OP-6781 follows from the rigid rational sequence space. -/
theorem op6781 : Curated100Frontier6781 :=
  ⟨Space, inferInstance, has_rigid, has_t1, no_fullyNormal⟩

/-- TBE-OP-6784 follows from the rigid rational sequence space. -/
theorem op6784 : Curated100Frontier6784 :=
  ⟨Space, inferInstance, has_rigid, has_wellFiltered, not_hereditarilySeparable⟩

/-- TBE-OP-6786 follows from the rigid rational sequence space. -/
theorem op6786 : Curated100Frontier6786 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_hereditarilySeparable⟩

/-- TBE-OP-6789 follows from the rigid rational sequence space. -/
theorem op6789 : Curated100Frontier6789 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_hereditarilySeparable⟩

/-- TBE-OP-6790 follows from the rigid rational sequence space. -/
theorem op6790 : Curated100Frontier6790 :=
  ⟨Space, inferInstance, has_rigid, has_sober, not_hereditarilySeparable⟩

/-- TBE-OP-6791 follows from the rigid rational sequence space. -/
theorem op6791 : Curated100Frontier6791 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, no_fullyNormal⟩

/-- TBE-OP-6792 follows from the rigid rational sequence space. -/
theorem op6792 : Curated100Frontier6792 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_countablyParacompact⟩

/-- TBE-OP-6793 follows from the rigid rational sequence space. -/
theorem op6793 : Curated100Frontier6793 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, not_metacompact⟩

/-- TBE-OP-6797 follows from the rigid rational sequence space. -/
theorem op6797 : Curated100Frontier6797 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_perfectlyNormal⟩

/-- TBE-OP-6800 follows from the rigid rational sequence space. -/
theorem op6800 : Curated100Frontier6800 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, not_hereditarilySeparable⟩

/-- TBE-OP-6801 follows from the rigid rational sequence space. -/
theorem op6801 : Curated100Frontier6801 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, no_fullyNormal⟩

/-- TBE-OP-6808 follows from the rigid rational sequence space. -/
theorem op6808 : Curated100Frontier6808 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, no_fullyNormal⟩

/-- TBE-OP-6811 follows from the rigid rational sequence space. -/
theorem op6811 : Curated100Frontier6811 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, no_paracompact⟩

/-- TBE-OP-6812 follows from the rigid rational sequence space. -/
theorem op6812 : Curated100Frontier6812 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, no_paracompact⟩

/-- TBE-OP-6813 follows from the rigid rational sequence space. -/
theorem op6813 : Curated100Frontier6813 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_lindelof⟩

/-- TBE-OP-6814 follows from the rigid rational sequence space. -/
theorem op6814 : Curated100Frontier6814 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_completelyNormal⟩

/-- TBE-OP-6819 follows from the rigid rational sequence space. -/
theorem op6819 : Curated100Frontier6819 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, no_fullyNormal⟩

/-- TBE-OP-6820 follows from the rigid rational sequence space. -/
theorem op6820 : Curated100Frontier6820 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_perfectlyNormal⟩

/-- TBE-OP-6823 follows from the rigid rational sequence space. -/
theorem op6823 : Curated100Frontier6823 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_sigmaCompact⟩

/-- TBE-OP-6825 follows from the rigid rational sequence space. -/
theorem op6825 : Curated100Frontier6825 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_hereditarilySeparable⟩

/-- TBE-OP-6827 follows from the rigid rational sequence space. -/
theorem op6827 : Curated100Frontier6827 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_normal⟩

/-- TBE-OP-6828 follows from the rigid rational sequence space. -/
theorem op6828 : Curated100Frontier6828 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-6830 follows from the rigid rational sequence space. -/
theorem op6830 : Curated100Frontier6830 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_completelyNormal⟩

/-- TBE-OP-6832 follows from the rigid rational sequence space. -/
theorem op6832 : Curated100Frontier6832 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_hereditarilyParacompact⟩

/-- TBE-OP-6833 follows from the rigid rational sequence space. -/
theorem op6833 : Curated100Frontier6833 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_perfectlyNormal⟩

/-- TBE-OP-6849 follows from the rigid rational sequence space. -/
theorem op6849 : Curated100Frontier6849 :=
  ⟨Space, inferInstance, has_rigid, no_fixedPointProperty, not_normal⟩

/-- TBE-OP-6852 follows from the rigid rational sequence space. -/
theorem op6852 : Curated100Frontier6852 :=
  ⟨Space, inferInstance, has_dSpace, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-6856 follows from the rigid rational sequence space. -/
theorem op6856 : Curated100Frontier6856 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_completelyNormal⟩

/-- TBE-OP-6871 follows from the rigid rational sequence space. -/
theorem op6871 : Curated100Frontier6871 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_normal⟩

/-- TBE-OP-6872 follows from the rigid rational sequence space. -/
theorem op6872 : Curated100Frontier6872 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, no_paracompact⟩

/-- TBE-OP-6876 follows from the rigid rational sequence space. -/
theorem op6876 : Curated100Frontier6876 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_countablyParacompact⟩

/-- TBE-OP-6893 follows from the rigid rational sequence space. -/
theorem op6893 : Curated100Frontier6893 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, no_paracompact⟩

/-- TBE-OP-6933 follows from the rigid rational sequence space. -/
theorem op6933 : Curated100Frontier6933 :=
  ⟨Space, inferInstance, has_rigid, has_t1, no_paracompact⟩

/-- TBE-OP-6941 follows from the rigid rational sequence space. -/
theorem op6941 : Curated100Frontier6941 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_cardinalityLessThanC⟩

/-- TBE-OP-6944 follows from the rigid rational sequence space. -/
theorem op6944 : Curated100Frontier6944 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_anticompact⟩

/-- TBE-OP-6949 follows from the rigid rational sequence space. -/
theorem op6949 : Curated100Frontier6949 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, not_metacompact⟩

/-- TBE-OP-6951 follows from the rigid rational sequence space. -/
theorem op6951 : Curated100Frontier6951 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_lindelof⟩

/-- TBE-OP-6954 follows from the rigid rational sequence space. -/
theorem op6954 : Curated100Frontier6954 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_lindelof⟩

/-- TBE-OP-6957 follows from the rigid rational sequence space. -/
theorem op6957 : Curated100Frontier6957 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_lindelof⟩

/-- TBE-OP-6958 follows from the rigid rational sequence space. -/
theorem op6958 : Curated100Frontier6958 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_cardinalityLessThanC⟩

/-- TBE-OP-6960 follows from the rigid rational sequence space. -/
theorem op6960 : Curated100Frontier6960 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_anticompact⟩

/-- TBE-OP-6962 follows from the rigid rational sequence space. -/
theorem op6962 : Curated100Frontier6962 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_lindelof⟩

/-- TBE-OP-6967 follows from the rigid rational sequence space. -/
theorem op6967 : Curated100Frontier6967 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_normal⟩

/-- TBE-OP-6969 follows from the rigid rational sequence space. -/
theorem op6969 : Curated100Frontier6969 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_lindelof⟩

/-- TBE-OP-6973 follows from the rigid rational sequence space. -/
theorem op6973 : Curated100Frontier6973 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_lindelof⟩

/-- TBE-OP-6976 follows from the rigid rational sequence space. -/
theorem op6976 : Curated100Frontier6976 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_cardinalityLessThanC⟩

/-- TBE-OP-6978 follows from the rigid rational sequence space. -/
theorem op6978 : Curated100Frontier6978 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_anticompact⟩

/-- TBE-OP-6993 follows from the rigid rational sequence space. -/
theorem op6993 : Curated100Frontier6993 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, no_fullyNormal⟩

/-- TBE-OP-6996 follows from the rigid rational sequence space. -/
theorem op6996 : Curated100Frontier6996 :=
  ⟨Space, inferInstance, has_regular, has_rigid, no_fullyNormal⟩

/-- TBE-OP-7007 follows from the rigid rational sequence space. -/
theorem op7007 : Curated100Frontier7007 :=
  ⟨Space, inferInstance, has_rigid, has_t1, no_completelyNormal⟩

/-- TBE-OP-7015 follows from the rigid rational sequence space. -/
theorem op7015 : Curated100Frontier7015 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, no_completelyNormal⟩

/-- TBE-OP-7018 follows from the rigid rational sequence space. -/
theorem op7018 : Curated100Frontier7018 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_sequentiallyDiscrete⟩

/-- TBE-OP-7023 follows from the rigid rational sequence space. -/
theorem op7023 : Curated100Frontier7023 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7024 follows from the rigid rational sequence space. -/
theorem op7024 : Curated100Frontier7024 :=
  ⟨Space, inferInstance, has_rigid, has_zeroDimensional, no_extremallyDisconnected⟩

/-- TBE-OP-7027 follows from the rigid rational sequence space. -/
theorem op7027 : Curated100Frontier7027 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_lindelof⟩

/-- TBE-OP-7029 follows from the rigid rational sequence space. -/
theorem op7029 : Curated100Frontier7029 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_lindelof⟩

/-- TBE-OP-7030 follows from the rigid rational sequence space. -/
theorem op7030 : Curated100Frontier7030 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_sequentiallyDiscrete⟩

/-- TBE-OP-7032 follows from the rigid rational sequence space. -/
theorem op7032 : Curated100Frontier7032 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7038 follows from the rigid rational sequence space. -/
theorem op7038 : Curated100Frontier7038 :=
  ⟨Space, inferInstance, has_rigid, has_totallySeparated, no_extremallyDisconnected⟩

/-- TBE-OP-7039 follows from the rigid rational sequence space. -/
theorem op7039 : Curated100Frontier7039 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_fullyNormal⟩

/-- TBE-OP-7040 follows from the rigid rational sequence space. -/
theorem op7040 : Curated100Frontier7040 :=
  ⟨Space, inferInstance, has_rigid, has_t2, no_completelyNormal⟩

/-- TBE-OP-7047 follows from the rigid rational sequence space. -/
theorem op7047 : Curated100Frontier7047 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, no_completelyNormal⟩

/-- TBE-OP-7051 follows from the rigid rational sequence space. -/
theorem op7051 : Curated100Frontier7051 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_sequentiallyDiscrete⟩

/-- TBE-OP-7068 follows from the rigid rational sequence space. -/
theorem op7068 : Curated100Frontier7068 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_normal⟩

/-- TBE-OP-7098 follows from the rigid rational sequence space. -/
theorem op7098 : Curated100Frontier7098 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_hereditarilySeparable⟩

/-- TBE-OP-7107 follows from the rigid rational sequence space. -/
theorem op7107 : Curated100Frontier7107 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_lindelof⟩

/-- TBE-OP-7113 follows from the rigid rational sequence space. -/
theorem op7113 : Curated100Frontier7113 :=
  ⟨Space, inferInstance, cardinality, has_rigid, has_totallySeparated⟩

/-- TBE-OP-7139 follows from the rigid rational sequence space. -/
theorem op7139 : Curated100Frontier7139 :=
  ⟨Space, inferInstance, has_rigid, has_totallyDisconnected, no_extremallyDisconnected⟩

/-- TBE-OP-7144 follows from the rigid rational sequence space. -/
theorem op7144 : Curated100Frontier7144 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_metacompact⟩

/-- TBE-OP-7145 follows from the rigid rational sequence space. -/
theorem op7145 : Curated100Frontier7145 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7159 follows from the rigid rational sequence space. -/
theorem op7159 : Curated100Frontier7159 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_normal⟩

/-- TBE-OP-7174 follows from the rigid rational sequence space. -/
theorem op7174 : Curated100Frontier7174 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_normal⟩

/-- TBE-OP-7185 follows from the rigid rational sequence space. -/
theorem op7185 : Curated100Frontier7185 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_normal⟩

/-- TBE-OP-7197 follows from the rigid rational sequence space. -/
theorem op7197 : Curated100Frontier7197 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_normal⟩

/-- TBE-OP-7200 follows from the rigid rational sequence space. -/
theorem op7200 : Curated100Frontier7200 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_normal⟩

/-- TBE-OP-7212 follows from the rigid rational sequence space. -/
theorem op7212 : Curated100Frontier7212 :=
  ⟨Space, inferInstance, cardinality, has_rigid, has_zeroDimensional⟩

/-- TBE-OP-7230 follows from the rigid rational sequence space. -/
theorem op7230 : Curated100Frontier7230 :=
  ⟨Space, inferInstance, cardinality, has_rigid, has_totallyDisconnected⟩

/-- TBE-OP-7234 follows from the rigid rational sequence space. -/
theorem op7234 : Curated100Frontier7234 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_normal⟩

/-- TBE-OP-7243 follows from the rigid rational sequence space. -/
theorem op7243 : Curated100Frontier7243 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_completelyNormal⟩

/-- TBE-OP-7245 follows from the rigid rational sequence space. -/
theorem op7245 : Curated100Frontier7245 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7251 follows from the rigid rational sequence space. -/
theorem op7251 : Curated100Frontier7251 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_normal⟩

/-- TBE-OP-7263 follows from the rigid rational sequence space. -/
theorem op7263 : Curated100Frontier7263 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7264 follows from the rigid rational sequence space. -/
theorem op7264 : Curated100Frontier7264 :=
  ⟨Space, inferInstance, has_regular, has_rigid, not_metacompact⟩

/-- TBE-OP-7273 follows from the rigid rational sequence space. -/
theorem op7273 : Curated100Frontier7273 :=
  ⟨Space, inferInstance, has_regular, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7332 follows from the rigid rational sequence space. -/
theorem op7332 : Curated100Frontier7332 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_perfectlyNormal⟩

/-- TBE-OP-7399 follows from the rigid rational sequence space. -/
theorem op7399 : Curated100Frontier7399 :=
  ⟨Space, inferInstance, has_completelyRegular, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7410 follows from the rigid rational sequence space. -/
theorem op7410 : Curated100Frontier7410 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_metacompact⟩

/-- TBE-OP-7413 follows from the rigid rational sequence space. -/
theorem op7413 : Curated100Frontier7413 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7430 follows from the rigid rational sequence space. -/
theorem op7430 : Curated100Frontier7430 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_countablyParacompact⟩

/-- TBE-OP-7431 follows from the rigid rational sequence space. -/
theorem op7431 : Curated100Frontier7431 :=
  ⟨Space, inferInstance, has_rigid, has_urysohn, not_metacompact⟩

/-- TBE-OP-7454 follows from the rigid rational sequence space. -/
theorem op7454 : Curated100Frontier7454 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_lindelof⟩

/-- TBE-OP-7510 follows from the rigid rational sequence space. -/
theorem op7510 : Curated100Frontier7510 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_metacompact⟩

/-- TBE-OP-7523 follows from the rigid rational sequence space. -/
theorem op7523 : Curated100Frontier7523 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_paracompact⟩

/-- TBE-OP-7526 follows from the rigid rational sequence space. -/
theorem op7526 : Curated100Frontier7526 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_metacompact⟩

/-- TBE-OP-7531 follows from the rigid rational sequence space. -/
theorem op7531 : Curated100Frontier7531 :=
  ⟨Space, inferInstance, has_rigid, has_uniqueSequentialLimits, not_countablyParacompact⟩

/-- TBE-OP-7539 follows from the rigid rational sequence space. -/
theorem op7539 : Curated100Frontier7539 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_metacompact⟩

/-- TBE-OP-7552 follows from the rigid rational sequence space. -/
theorem op7552 : Curated100Frontier7552 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_metacompact⟩

/-- TBE-OP-7554 follows from the rigid rational sequence space. -/
theorem op7554 : Curated100Frontier7554 :=
  ⟨Space, inferInstance, has_kcSpace, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7569 follows from the rigid rational sequence space. -/
theorem op7569 : Curated100Frontier7569 :=
  ⟨Space, inferInstance, has_kcSquare, has_rigid, not_countablyParacompact⟩

/-- TBE-OP-7570 follows from the rigid rational sequence space. -/
theorem op7570 : Curated100Frontier7570 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_countablyParacompact⟩

/-- TBE-OP-7579 follows from the rigid rational sequence space. -/
theorem op7579 : Curated100Frontier7579 :=
  ⟨Space, inferInstance, has_rigid, has_t2, not_metacompact⟩

/-- TBE-OP-7620 follows from the rigid rational sequence space. -/
theorem op7620 : Curated100Frontier7620 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, no_paracompact⟩

/-- TBE-OP-7627 follows from the rigid rational sequence space. -/
theorem op7627 : Curated100Frontier7627 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_hereditarilyParacompact⟩

/-- TBE-OP-7647 follows from the rigid rational sequence space. -/
theorem op7647 : Curated100Frontier7647 :=
  ⟨Space, inferInstance, has_rigid, has_t1, not_countablyParacompact⟩

/-- TBE-OP-7674 follows from the rigid rational sequence space. -/
theorem op7674 : Curated100Frontier7674 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_hereditarilySeparable⟩

/-- TBE-OP-7752 follows from the rigid rational sequence space. -/
theorem op7752 : Curated100Frontier7752 :=
  ⟨Space, inferInstance, has_rigid, not_hereditarilySeparable, not_lindelof⟩

/-- TBE-OP-7768 follows from the rigid rational sequence space. -/
theorem op7768 : Curated100Frontier7768 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, no_fullyT4⟩

/-- TBE-OP-7812 follows from the rigid rational sequence space. -/
theorem op7812 : Curated100Frontier7812 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, no_hereditarilyLindelof⟩

/-- TBE-OP-7820 follows from the rigid rational sequence space. -/
theorem op7820 : Curated100Frontier7820 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, not_hereditarilySeparable⟩

/-- TBE-OP-7897 follows from the rigid rational sequence space. -/
theorem op7897 : Curated100Frontier7897 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, no_completelyNormal⟩

/-- TBE-OP-7935 follows from the rigid rational sequence space. -/
theorem op7935 : Curated100Frontier7935 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-8260 follows from the rigid rational sequence space. -/
theorem op8260 : Curated100Frontier8260 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_countablyParacompact⟩

/-- TBE-OP-8342 follows from the rigid rational sequence space. -/
theorem op8342 : Curated100Frontier8342 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, no_sigmaCompact⟩

/-- TBE-OP-8420 follows from the rigid rational sequence space. -/
theorem op8420 : Curated100Frontier8420 :=
  ⟨Space, inferInstance, has_countableDispersionSet, has_rigid, not_lindelof⟩

/-- TBE-OP-8431 follows from the rigid rational sequence space. -/
theorem op8431 : Curated100Frontier8431 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_lindelof⟩

/-- TBE-OP-8472 follows from the rigid rational sequence space. -/
theorem op8472 : Curated100Frontier8472 :=
  ⟨Space, inferInstance, has_rigid, has_totallyPathDisconnected, not_metacompact⟩

/-- TBE-OP-8831 follows from the rigid rational sequence space. -/
theorem op8831 : Curated100Frontier8831 :=
  ⟨Space, inferInstance, has_rigid, not_countablyParacompact, not_second_category⟩

/-- TBE-OP-8836 follows from the rigid rational sequence space. -/
theorem op8836 : Curated100Frontier8836 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_metacompact⟩

/-- TBE-OP-8847 follows from the rigid rational sequence space. -/
theorem op8847 : Curated100Frontier8847 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_hereditarilySeparable⟩

/-- TBE-OP-9024 follows from the rigid rational sequence space. -/
theorem op9024 : Curated100Frontier9024 :=
  ⟨Space, inferInstance, has_rigid, no_countable, not_second_category⟩

/-- TBE-OP-9089 follows from the rigid rational sequence space. -/
theorem op9089 : Curated100Frontier9089 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_countablyParacompact⟩

/-- TBE-OP-9094 follows from the rigid rational sequence space. -/
theorem op9094 : Curated100Frontier9094 :=
  ⟨Space, inferInstance, has_rigid, not_metacompact, not_second_category⟩

/-- TBE-OP-9097 follows from the rigid rational sequence space. -/
theorem op9097 : Curated100Frontier9097 :=
  ⟨Space, inferInstance, cardinality, has_rigid, not_sequential⟩

/-- TBE-OP-9138 follows from the rigid rational sequence space. -/
theorem op9138 : Curated100Frontier9138 :=
  ⟨Space, inferInstance, has_rigid, no_hereditarilyLindelof, not_second_category⟩

/-- TBE-OP-9140 follows from the rigid rational sequence space. -/
theorem op9140 : Curated100Frontier9140 :=
  ⟨Space, inferInstance, has_rigid, no_paracompact, not_second_category⟩

/-- TBE-OP-9170 follows from the rigid rational sequence space. -/
theorem op9170 : Curated100Frontier9170 :=
  ⟨Space, inferInstance, has_rigid, not_hereditarilySeparable, not_second_category⟩

/-- TBE-OP-9217 follows from the rigid rational sequence space. -/
theorem op9217 : Curated100Frontier9217 :=
  ⟨Space, inferInstance, has_rigid, not_lindelof, not_second_category⟩

/-- TBE-OP-9253 follows from the rigid rational sequence space. -/
theorem op9253 : Curated100Frontier9253 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_fullyT4⟩

/-- TBE-OP-9255 follows from the rigid rational sequence space. -/
theorem op9255 : Curated100Frontier9255 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_hereditarilyParacompact⟩

/-- TBE-OP-9305 follows from the rigid rational sequence space. -/
theorem op9305 : Curated100Frontier9305 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_hereditarilyLindelof⟩

/-- TBE-OP-9306 follows from the rigid rational sequence space. -/
theorem op9306 : Curated100Frontier9306 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_paracompact⟩

/-- TBE-OP-9323 follows from the rigid rational sequence space. -/
theorem op9323 : Curated100Frontier9323 :=
  ⟨Space, inferInstance, cardinality, has_rigid, not_firstCountable⟩

/-- TBE-OP-9359 follows from the rigid rational sequence space. -/
theorem op9359 : Curated100Frontier9359 :=
  ⟨Space, inferInstance, has_rigid, has_semiregular, not_normal⟩

/-- TBE-OP-9380 follows from the rigid rational sequence space. -/
theorem op9380 : Curated100Frontier9380 :=
  ⟨Space, inferInstance, cardinality, has_rigid, no_frechetUrysohn⟩

/-- TBE-OP-9507 follows from the rigid rational sequence space. -/
theorem op9507 : Curated100Frontier9507 :=
  ⟨Space, inferInstance, has_rigid, not_normal, not_second_category⟩

/-- TBE-OP-9587 follows from the rigid rational sequence space. -/
theorem op9587 : Curated100Frontier9587 :=
  ⟨Space, inferInstance, has_rigid, no_extremallyDisconnected, not_second_category⟩

/-- TBE-OP-9666 follows from the rigid rational sequence space. -/
theorem op9666 : Curated100Frontier9666 :=
  ⟨Space, inferInstance, has_rigid, no_hereditarilyParacompact, not_second_category⟩

/-- TBE-OP-9892 follows from the rigid rational sequence space. -/
theorem op9892 : Curated100Frontier9892 :=
  ⟨Space, inferInstance, has_rigid, no_frechetUrysohn, not_lindelof⟩

/-- TBE-OP-9893 follows from the rigid rational sequence space. -/
theorem op9893 : Curated100Frontier9893 :=
  ⟨Space, inferInstance, has_rigid, no_fullyT4, not_second_category⟩

/-- TBE-OP-9995 follows from the rigid rational sequence space. -/
theorem op9995 : Curated100Frontier9995 :=
  ⟨Space, inferInstance, has_rigid, not_firstCountable, not_lindelof⟩

/-- TBE-OP-10033 follows from the rigid rational sequence space. -/
theorem op10033 : Curated100Frontier10033 :=
  ⟨Space, inferInstance, has_rigid, not_second_category, no_sigmaCompact⟩

/-- TBE-OP-10122 follows from the rigid rational sequence space. -/
theorem op10122 : Curated100Frontier10122 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_countablyParacompact⟩

/-- TBE-OP-10123 follows from the rigid rational sequence space. -/
theorem op10123 : Curated100Frontier10123 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_metacompact⟩

/-- TBE-OP-10141 follows from the rigid rational sequence space. -/
theorem op10141 : Curated100Frontier10141 :=
  ⟨Space, inferInstance, has_rigid, not_lindelof, not_sequential⟩

/-- TBE-OP-10238 follows from the rigid rational sequence space. -/
theorem op10238 : Curated100Frontier10238 :=
  ⟨Space, inferInstance, has_rigid, no_baire, no_completelyNormal⟩

/-- TBE-OP-10365 follows from the rigid rational sequence space. -/
theorem op10365 : Curated100Frontier10365 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_lindelof⟩

/-- TBE-OP-10369 follows from the rigid rational sequence space. -/
theorem op10369 : Curated100Frontier10369 :=
  ⟨Space, inferInstance, has_rigid, no_cardinalityLessThanC, not_second_category⟩

/-- TBE-OP-10686 follows from the rigid rational sequence space. -/
theorem op10686 : Curated100Frontier10686 :=
  ⟨Space, inferInstance, has_rigid, no_baire, not_normal⟩

/-- TBE-OP-10698 follows from the rigid rational sequence space. -/
theorem op10698 : Curated100Frontier10698 :=
  ⟨Space, inferInstance, has_rigid, no_completelyNormal, not_second_category⟩

/-- TBE-OP-10732 follows from the rigid rational sequence space. -/
theorem op10732 : Curated100Frontier10732 :=
  ⟨Space, inferInstance, cardinality, has_rigid, not_second_category⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6671.Rational

end
end _Consolidated_002

-- Source: TbeOp6672/Cut.lean
section _Consolidated_003

/-!
# Further properties of the refined rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut

open FrontierMined RigidTreeRefinement

private theorem has_rigid : RigidSpace X := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace X := inferInstance

private theorem no_completelyRegular : ¬(CompletelyRegularSpace X) := by
  intro h
  apply not_zeroDimensional
  exact inferInstance

private theorem no_regular : ¬(RegularSpace X) := by
  intro h
  apply not_semiregular
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace X :=
  inferInstance

private theorem no_realcompact : ¬(RealcompactSpace X) := by
  intro h
  apply no_completelyRegular
  exact inferInstance

private theorem has_t2 : T2Space X :=
  inferInstance

private theorem has_t1 : T1Space X := by
  have := has_t2
  exact inferInstance

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem no_fullyT4 : ¬(FullyT4Space X) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space X ∧ T1Space X) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_completelyNormal : ¬(CompletelyNormalSpace X) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem has_urysohn : T25Space X :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace X :=
  inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace X) := by
  intro h
  apply no_completelyNormal
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

private theorem has_kcSpace : KCSpace X := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_submetrizable : SubmetrizableSpace X := by
  have := has_functionallyHausdorff
  exact submetrizableSpace_of_countable_of_functionallyHausdorffSpace

private theorem no_paracompact : ¬(ParacompactSpace X) := by
  intro h
  have := has_t2
  apply not_normal
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_kcSquare : KCSquare X := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_lindelof : LindelofSpace X :=
  inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace X) := by
  intro h
  have := has_lindelof
  have := h
  apply no_paracompact
  exact paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace X) := by
  intro h
  have := has_t2
  apply no_completelyNormal
  exact CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

private theorem has_extremallyDisconnected : ExtremallyDisconnected X := inferInstance

private theorem has_sigmaCompact : SigmaCompactSpace X :=
  sigmaCompactSpace_of_countable

private theorem has_metacompact : MetacompactSpace X := by
  have := has_sigmaCompact
  have := has_t2
  exact metacompactSpace_of_sigmaCompactSpace_of_t2Space

private theorem has_countablyMetacompact : CountablyMetacompactSpace X := by
  have := has_metacompact
  exact inferInstance

/-- TBE-OP-6738 follows from the refined rigid tree. -/
theorem op6738 : Curated100Frontier6738 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_completelyRegular⟩

/-- TBE-OP-6782 follows from the refined rigid tree. -/
theorem op6782 : Curated100Frontier6782 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_regular⟩

/-- TBE-OP-6818 follows from the refined rigid tree. -/
theorem op6818 : Curated100Frontier6818 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_completelyRegular⟩

/-- TBE-OP-6853 follows from the refined rigid tree. -/
theorem op6853 : Curated100Frontier6853 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, not_semiregular⟩

/-- TBE-OP-6865 follows from the refined rigid tree. -/
theorem op6865 : Curated100Frontier6865 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, not_zeroDimensional⟩

/-- TBE-OP-6875 follows from the refined rigid tree. -/
theorem op6875 : Curated100Frontier6875 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_realcompact⟩

/-- TBE-OP-6880 follows from the refined rigid tree. -/
theorem op6880 : Curated100Frontier6880 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_completelyRegular⟩

/-- TBE-OP-6884 follows from the refined rigid tree. -/
theorem op6884 : Curated100Frontier6884 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_regular⟩

/-- TBE-OP-6968 follows from the refined rigid tree. -/
theorem op6968 : Curated100Frontier6968 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_regular⟩

/-- TBE-OP-6971 follows from the refined rigid tree. -/
theorem op6971 : Curated100Frontier6971 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_completelyRegular⟩

/-- TBE-OP-6979 follows from the refined rigid tree. -/
theorem op6979 : Curated100Frontier6979 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_completelyRegular⟩

/-- TBE-OP-6980 follows from the refined rigid tree. -/
theorem op6980 : Curated100Frontier6980 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_normal⟩

/-- TBE-OP-6981 follows from the refined rigid tree. -/
theorem op6981 : Curated100Frontier6981 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_realcompact⟩

/-- TBE-OP-6985 follows from the refined rigid tree. -/
theorem op6985 : Curated100Frontier6985 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, not_zeroDimensional⟩

/-- TBE-OP-7042 follows from the refined rigid tree. -/
theorem op7042 : Curated100Frontier7042 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_regular⟩

/-- TBE-OP-7072 follows from the refined rigid tree. -/
theorem op7072 : Curated100Frontier7072 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_fullyNormal⟩

/-- TBE-OP-7075 follows from the refined rigid tree. -/
theorem op7075 : Curated100Frontier7075 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_completelyNormal⟩

/-- TBE-OP-7078 follows from the refined rigid tree. -/
theorem op7078 : Curated100Frontier7078 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_completelyRegular⟩

/-- TBE-OP-7110 follows from the refined rigid tree. -/
theorem op7110 : Curated100Frontier7110 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, not_semiregular⟩

/-- TBE-OP-7137 follows from the refined rigid tree. -/
theorem op7137 : Curated100Frontier7137 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_regular⟩

/-- TBE-OP-7146 follows from the refined rigid tree. -/
theorem op7146 : Curated100Frontier7146 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7148 follows from the refined rigid tree. -/
theorem op7148 : Curated100Frontier7148 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_regular⟩

/-- TBE-OP-7163 follows from the refined rigid tree. -/
theorem op7163 : Curated100Frontier7163 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_realcompact⟩

/-- TBE-OP-7164 follows from the refined rigid tree. -/
theorem op7164 : Curated100Frontier7164 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_regular⟩

/-- TBE-OP-7165 follows from the refined rigid tree. -/
theorem op7165 : Curated100Frontier7165 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_regular⟩

/-- TBE-OP-7171 follows from the refined rigid tree. -/
theorem op7171 : Curated100Frontier7171 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_perfectlyNormal⟩

/-- TBE-OP-7176 follows from the refined rigid tree. -/
theorem op7176 : Curated100Frontier7176 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_zeroDimensional⟩

/-- TBE-OP-7178 follows from the refined rigid tree. -/
theorem op7178 : Curated100Frontier7178 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_completelyRegular⟩

/-- TBE-OP-7187 follows from the refined rigid tree. -/
theorem op7187 : Curated100Frontier7187 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7188 follows from the refined rigid tree. -/
theorem op7188 : Curated100Frontier7188 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_completelyRegular⟩

/-- TBE-OP-7210 follows from the refined rigid tree. -/
theorem op7210 : Curated100Frontier7210 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_realcompact⟩

/-- TBE-OP-7223 follows from the refined rigid tree. -/
theorem op7223 : Curated100Frontier7223 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_realcompact⟩

/-- TBE-OP-7231 follows from the refined rigid tree. -/
theorem op7231 : Curated100Frontier7231 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, not_semiregular⟩

/-- TBE-OP-7238 follows from the refined rigid tree. -/
theorem op7238 : Curated100Frontier7238 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_completelyRegular⟩

/-- TBE-OP-7241 follows from the refined rigid tree. -/
theorem op7241 : Curated100Frontier7241 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, not_semiregular⟩

/-- TBE-OP-7244 follows from the refined rigid tree. -/
theorem op7244 : Curated100Frontier7244 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_paracompact⟩

/-- TBE-OP-7292 follows from the refined rigid tree. -/
theorem op7292 : Curated100Frontier7292 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_regular⟩

/-- TBE-OP-7295 follows from the refined rigid tree. -/
theorem op7295 : Curated100Frontier7295 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_regular⟩

/-- TBE-OP-7297 follows from the refined rigid tree. -/
theorem op7297 : Curated100Frontier7297 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7333 follows from the refined rigid tree. -/
theorem op7333 : Curated100Frontier7333 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_regular⟩

/-- TBE-OP-7344 follows from the refined rigid tree. -/
theorem op7344 : Curated100Frontier7344 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_countablyParacompact⟩

/-- TBE-OP-7363 follows from the refined rigid tree. -/
theorem op7363 : Curated100Frontier7363 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_realcompact⟩

/-- TBE-OP-7368 follows from the refined rigid tree. -/
theorem op7368 : Curated100Frontier7368 :=
  ⟨X, inferInstance, has_rigid, has_t2, not_semiregular⟩

/-- TBE-OP-7374 follows from the refined rigid tree. -/
theorem op7374 : Curated100Frontier7374 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, not_normal⟩

/-- TBE-OP-7387 follows from the refined rigid tree. -/
theorem op7387 : Curated100Frontier7387 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_hereditarilyParacompact⟩

/-- TBE-OP-7436 follows from the refined rigid tree. -/
theorem op7436 : Curated100Frontier7436 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_regular⟩

/-- TBE-OP-7455 follows from the refined rigid tree. -/
theorem op7455 : Curated100Frontier7455 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, not_semiregular⟩

/-- TBE-OP-7456 follows from the refined rigid tree. -/
theorem op7456 : Curated100Frontier7456 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_semiregular⟩

/-- TBE-OP-7496 follows from the refined rigid tree. -/
theorem op7496 : Curated100Frontier7496 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_realcompact⟩

/-- TBE-OP-7511 follows from the refined rigid tree. -/
theorem op7511 : Curated100Frontier7511 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, not_semiregular⟩

/-- TBE-OP-7532 follows from the refined rigid tree. -/
theorem op7532 : Curated100Frontier7532 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_fullyNormal⟩

/-- TBE-OP-7623 follows from the refined rigid tree. -/
theorem op7623 : Curated100Frontier7623 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_realcompact⟩

/-- TBE-OP-7662 follows from the refined rigid tree. -/
theorem op7662 : Curated100Frontier7662 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_realcompact⟩

/-- TBE-OP-7691 follows from the refined rigid tree. -/
theorem op7691 : Curated100Frontier7691 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, not_semiregular⟩

/-- TBE-OP-7696 follows from the refined rigid tree. -/
theorem op7696 : Curated100Frontier7696 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_realcompact⟩

/-- TBE-OP-7795 follows from the refined rigid tree. -/
theorem op7795 : Curated100Frontier7795 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_countablyParacompact⟩

/-- TBE-OP-7916 follows from the refined rigid tree. -/
theorem op7916 : Curated100Frontier7916 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, no_realcompact⟩

/-- TBE-OP-7993 follows from the refined rigid tree. -/
theorem op7993 : Curated100Frontier7993 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, not_semiregular⟩

/-- TBE-OP-8017 follows from the refined rigid tree. -/
theorem op8017 : Curated100Frontier8017 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_realcompact⟩

/-- TBE-OP-8019 follows from the refined rigid tree. -/
theorem op8019 : Curated100Frontier8019 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, not_semiregular⟩

/-- TBE-OP-8247 follows from the refined rigid tree. -/
theorem op8247 : Curated100Frontier8247 :=
  ⟨X, inferInstance, has_rigid, has_t1, not_semiregular⟩

/-- TBE-OP-8608 follows from the refined rigid tree. -/
theorem op8608 : Curated100Frontier8608 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_completelyNormal⟩

/-- TBE-OP-8835 follows from the refined rigid tree. -/
theorem op8835 : Curated100Frontier8835 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_hereditarilyParacompact⟩

/-- TBE-OP-9141 follows from the refined rigid tree. -/
theorem op9141 : Curated100Frontier9141 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_realcompact⟩

/-- TBE-OP-9599 follows from the refined rigid tree. -/
theorem op9599 : Curated100Frontier9599 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_perfectlyNormal⟩

/-- TBE-OP-9686 follows from the refined rigid tree. -/
theorem op9686 : Curated100Frontier9686 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, not_zeroDimensional⟩

/-- TBE-OP-10798 follows from the refined rigid tree. -/
theorem op10798 : Curated100Frontier10798 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_countablyParacompact⟩

/-- TBE-OP-10981 follows from the refined rigid tree. -/
theorem op10981 : Curated100Frontier10981 :=
  ⟨X, inferInstance, has_countablyMetacompact, has_rigid, no_countablyParacompact⟩

/-- TBE-OP-11007 follows from the refined rigid tree. -/
theorem op11007 : Curated100Frontier11007 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_paracompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut

end
end _Consolidated_003

-- Source: TbeOp6672/ProductBase.lean
section _Consolidated_004

/-!
# Further properties of the rigid extension of the power of the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase

open FrontierMined RigidTreeAttachment

attribute [local instance] NaturalsContinuumPower.separableSpace

private theorem has_rigid : RigidSpace Power := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace Power := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Power := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Power :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Power :=
  inferInstance

private theorem has_regular : RegularSpace Power := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Power :=
  inferInstance

private theorem has_urysohn : T25Space Power :=
  inferInstance

private theorem has_t2 : T2Space Power := inferInstance

private theorem has_kcSquare : KCSquare Power :=
  kcSquare_of_t2Space

private theorem has_kcSpace : KCSpace Power :=
  kcSpace_of_t2Space

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Power := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_t1 : T1Space Power :=
  inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Power := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem no_lindelof : ¬(LindelofSpace Power) := by
  intro h
  have := has_regular
  have := h
  apply Power.not_normal
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Power := by
  have := has_regular
  exact inferInstance

private theorem no_cardinalityAtMostC : ¬(Cardinal.mk Power ≤ Cardinal.continuum) := by
  intro h
  apply Power.continuum_lt.ne'
  exact CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h Power.continuum_lt.not_gt

private theorem no_radial : ¬(RadialSpace Power) := by
  intro h
  apply no_cardinalityAtMostC
  exact CompactHausdorff.t2_radial_separable_cardAtMostContinuum

/-- TBE-OP-6777 follows from the rigid extension of the power of the natural numbers. -/
theorem op6777 : Curated100Frontier6777 :=
  ⟨Power, inferInstance, has_rigid, has_zeroDimensional, Power.not_countablyMetacompact⟩

/-- TBE-OP-6785 follows from the rigid extension of the power of the natural numbers. -/
theorem op6785 : Curated100Frontier6785 :=
  ⟨Power, inferInstance, has_rigid, has_totallySeparated, Power.not_countablyMetacompact⟩

/-- TBE-OP-6937 follows from the rigid extension of the power of the natural numbers. -/
theorem op6937 : Curated100Frontier6937 :=
  ⟨Power, inferInstance, has_rigid, has_totallyDisconnected, Power.not_countablyMetacompact⟩

/-- TBE-OP-6977 follows from the rigid extension of the power of the natural numbers. -/
theorem op6977 : Curated100Frontier6977 :=
  ⟨Power, inferInstance, has_rigid, has_totallyDisconnected, Power.not_submetrizable⟩

/-- TBE-OP-7016 follows from the rigid extension of the power of the natural numbers. -/
theorem op7016 : Curated100Frontier7016 :=
  ⟨Power, inferInstance, has_rigid, has_zeroDimensional, Power.not_submetrizable⟩

/-- TBE-OP-7031 follows from the rigid extension of the power of the natural numbers. -/
theorem op7031 : Curated100Frontier7031 :=
  ⟨Power, inferInstance, has_rigid, has_totallySeparated, Power.not_submetrizable⟩

/-- TBE-OP-7121 follows from the rigid extension of the power of the natural numbers. -/
theorem op7121 : Curated100Frontier7121 :=
  ⟨Power, inferInstance, has_completelyRegular, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7240 follows from the rigid extension of the power of the natural numbers. -/
theorem op7240 : Curated100Frontier7240 :=
  ⟨Power, inferInstance, has_regular, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7261 follows from the rigid extension of the power of the natural numbers. -/
theorem op7261 : Curated100Frontier7261 :=
  ⟨Power, inferInstance, has_functionallyHausdorff, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7392 follows from the rigid extension of the power of the natural numbers. -/
theorem op7392 : Curated100Frontier7392 :=
  ⟨Power, inferInstance, has_rigid, has_urysohn, Power.not_countablyMetacompact⟩

/-- TBE-OP-7403 follows from the rigid extension of the power of the natural numbers. -/
theorem op7403 : Curated100Frontier7403 :=
  ⟨Power, inferInstance, has_rigid, has_t2, Power.not_countablyMetacompact⟩

/-- TBE-OP-7542 follows from the rigid extension of the power of the natural numbers. -/
theorem op7542 : Curated100Frontier7542 :=
  ⟨Power, inferInstance, has_kcSquare, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7730 follows from the rigid extension of the power of the natural numbers. -/
theorem op7730 : Curated100Frontier7730 :=
  ⟨Power, inferInstance, has_kcSpace, has_rigid, Power.not_countablyMetacompact⟩

/-- TBE-OP-7792 follows from the rigid extension of the power of the natural numbers. -/
theorem op7792 : Curated100Frontier7792 :=
  ⟨Power, inferInstance, has_rigid, has_totallyPathDisconnected, Power.not_submetrizable⟩

/-- TBE-OP-8023 follows from the rigid extension of the power of the natural numbers. -/
theorem op8023 : Curated100Frontier8023 :=
  ⟨Power, inferInstance, has_rigid, has_t1, Power.not_countablyMetacompact⟩

/-- TBE-OP-8061 follows from the rigid extension of the power of the natural numbers. -/
theorem op8061 : Curated100Frontier8061 :=
  ⟨Power, inferInstance, has_rigid, has_uniqueSequentialLimits, Power.not_countablyMetacompact⟩

/-- TBE-OP-8221 follows from the rigid extension of the power of the natural numbers. -/
theorem op8221 : Curated100Frontier8221 :=
  ⟨Power, inferInstance, has_rigid, has_totallyPathDisconnected, Power.not_countablyMetacompact⟩

/-- TBE-OP-9500 follows from the rigid extension of the power of the natural numbers. -/
theorem op9500 : Curated100Frontier9500 :=
  ⟨Power, inferInstance, has_rigid, Power.continuum_lt.ne', no_lindelof⟩

/-- TBE-OP-9724 follows from the rigid extension of the power of the natural numbers. -/
theorem op9724 : Curated100Frontier9724 :=
  ⟨Power, inferInstance, has_rigid, has_semiregular, Power.not_countablyMetacompact⟩

/-- TBE-OP-10717 follows from the rigid extension of the power of the natural numbers. -/
theorem op10717 : Curated100Frontier10717 :=
  ⟨Power, inferInstance, has_rigid, no_lindelof, no_radial⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.ProductBase

end
end _Consolidated_004

-- Source: TbeOp6672/Stone.lean
section _Consolidated_005

/-!
# Further properties of the rigid extension of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone

open FrontierMined RigidTreeAttachment

attribute [local instance] StoneCechNaturals.separableSpace

private theorem has_rigid : RigidSpace Stone := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace Stone := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Stone := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Stone :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Stone :=
  inferInstance

private theorem has_regular : RegularSpace Stone := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_lindelof : LindelofSpace Stone :=
  inferInstance

private theorem has_normal : NormalSpace Stone := by
  have := has_regular
  have := has_lindelof
  exact inferInstance

private theorem has_paracompact : ParacompactSpace Stone := by
  have := has_regular
  have := has_lindelof
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem has_fullyT4 : FullyT4Space Stone := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_t2 : T2Space Stone := inferInstance

private theorem has_t1 : T1Space Stone :=
  inferInstance

private theorem has_fullyNormal : FullyT4Space Stone ∧ T1Space Stone := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Stone) := by
  intro h
  apply Stone.not_countablyTight
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem has_kcSpace : KCSpace Stone :=
  kcSpace_of_t2Space

private theorem has_kcSquare : KCSquare Stone :=
  kcSquare_of_t2Space

private theorem has_t0 : T0Space Stone :=
  rigid_t0Space

private theorem has_realcompact : RealcompactSpace Stone := by
  have := has_completelyRegular
  have := has_t0
  have := has_lindelof
  exact realcompactSpace_of_lindelofSpace

private theorem has_urysohn : T25Space Stone :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Stone :=
  inferInstance

private theorem has_dSpace : DSpace Stone := by
  have := has_t1
  exact dSpace_of_t1Space

private theorem has_wellFiltered : WellFilteredSpace Stone := by
  have := has_kcSpace
  exact wellFilteredSpace_of_kcSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Stone := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_sober : SoberSpace Stone :=
  soberSpace_of_t2Space

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Stone) := by
  have := Stone.containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_completelyNormal

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Stone) := by
  have := Stone.containsBetaNat
  exact CompactHausdorff.containsBetaNat_t2_not_seqCompact

private theorem has_coherent : CoherentSpace Stone := by
  have := has_kcSpace
  exact coherentSpace_of_kcSpace

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Stone := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Stone := by
  have := has_regular
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Stone) := by
  intro h
  apply no_completelyNormal
  exact inferInstance

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Stone) := by
  intro h
  apply no_perfectlyNormal
  exact perfectlyNormalSpace_of_locallyConnected_zeroDimensional

private theorem no_scattered : ¬(ScatteredSpace Stone) := by
  have := Stone.containsBetaNat
  exact SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat

private theorem no_discrete : ¬(DiscreteTopology Stone) := by
  intro h
  apply no_scattered
  exact inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace Stone) := by
  intro h
  have := has_totallyPathDisconnected
  have := h
  apply no_discrete
  exact TotallyPathDisconnectedSpace.discreteTopology

private theorem has_countableDispersionSet : HasCountableDispersionSet Stone := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_weightAtMostC : WeightAtMostContinuum Stone := by
  have := has_regular
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

private theorem has_cardinalityAtMost2ToC : Cardinal.mk Stone ≤ 2 ^ Cardinal.continuum :=
  cardinalityAtMostTwoToContinuum_of_separable_t2

/-- TBE-OP-6726 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6726 : Curated100Frontier6726 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_zeroDimensional⟩

/-- TBE-OP-6730 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6730 : Curated100Frontier6730 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallySeparated⟩

/-- TBE-OP-6739 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6739 : Curated100Frontier6739 :=
  ⟨Stone, inferInstance, has_rigid, has_totallySeparated, Stone.not_countablyTight⟩

/-- TBE-OP-6783 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6783 : Curated100Frontier6783 :=
  ⟨Stone, inferInstance, has_rigid, has_zeroDimensional, Stone.not_countablyTight⟩

/-- TBE-OP-6787 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6787 : Curated100Frontier6787 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallyDisconnected⟩

/-- TBE-OP-6799 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6799 : Curated100Frontier6799 :=
  ⟨Stone, inferInstance, has_rigid, has_totallyDisconnected, Stone.not_countablyTight⟩

/-- TBE-OP-6890 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6890 : Curated100Frontier6890 :=
  ⟨Stone, inferInstance, has_fullyNormal, has_rigid,
    no_hereditarilySeparable⟩

/-- TBE-OP-7059 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7059 : Curated100Frontier7059 :=
  ⟨Stone, inferInstance, has_completelyRegular, Stone.containsBetaNat, has_rigid⟩

/-- TBE-OP-7063 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7063 : Curated100Frontier7063 :=
  ⟨Stone, inferInstance, has_kcSpace, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7065 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7065 : Curated100Frontier7065 :=
  ⟨Stone, inferInstance, has_kcSquare, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7069 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7069 : Curated100Frontier7069 :=
  ⟨Stone, inferInstance, has_rigid, has_t2, Stone.not_countablyTight⟩

/-- TBE-OP-7073 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7073 : Curated100Frontier7073 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7076 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7076 : Curated100Frontier7076 :=
  ⟨Stone, inferInstance, has_rigid, has_urysohn, Stone.not_countablyTight⟩

/-- TBE-OP-7084 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7084 : Curated100Frontier7084 :=
  ⟨Stone, inferInstance, has_functionallyHausdorff, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7087 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7087 : Curated100Frontier7087 :=
  ⟨Stone, inferInstance, has_regular, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7089 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7089 : Curated100Frontier7089 :=
  ⟨Stone, inferInstance, has_completelyRegular, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7120 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7120 : Curated100Frontier7120 :=
  ⟨Stone, inferInstance, has_dSpace, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7129 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7129 : Curated100Frontier7129 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_fullyNormal, has_rigid⟩

/-- TBE-OP-7130 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7130 : Curated100Frontier7130 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_realcompact, has_rigid⟩

/-- TBE-OP-7131 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7131 : Curated100Frontier7131 :=
  ⟨Stone, inferInstance, has_rigid, has_t1, Stone.not_countablyTight⟩

/-- TBE-OP-7132 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7132 : Curated100Frontier7132 :=
  ⟨Stone, inferInstance, has_rigid, has_wellFiltered, Stone.not_countablyTight⟩

/-- TBE-OP-7142 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7142 : Curated100Frontier7142 :=
  ⟨Stone, inferInstance, has_rigid, has_uniqueSequentialLimits, Stone.not_countablyTight⟩

/-- TBE-OP-7143 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7143 : Curated100Frontier7143 :=
  ⟨Stone, inferInstance, has_rigid, has_sober, Stone.not_countablyTight⟩

/-- TBE-OP-7149 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7149 : Curated100Frontier7149 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_regular, has_rigid⟩

/-- TBE-OP-7154 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7154 : Curated100Frontier7154 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_functionallyHausdorff, has_rigid⟩

/-- TBE-OP-7166 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7166 : Curated100Frontier7166 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_urysohn⟩

/-- TBE-OP-7195 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7195 : Curated100Frontier7195 :=
  ⟨Stone, inferInstance, has_fullyNormal, has_rigid,
    Stone.not_countablyTight⟩

/-- TBE-OP-7196 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7196 : Curated100Frontier7196 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7279 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7279 : Curated100Frontier7279 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_t2⟩

/-- TBE-OP-7417 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7417 : Curated100Frontier7417 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_kcSquare, has_rigid⟩

/-- TBE-OP-7534 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7534 : Curated100Frontier7534 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7541 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7541 : Curated100Frontier7541 :=
  ⟨Stone, inferInstance, has_fullyNormal, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7550 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7550 : Curated100Frontier7550 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_kcSpace, has_rigid⟩

/-- TBE-OP-7605 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7605 : Curated100Frontier7605 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_sequentiallyCompact⟩

/-- TBE-OP-7609 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7609 : Curated100Frontier7609 :=
  ⟨Stone, inferInstance, has_coherent, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7680 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7680 : Curated100Frontier7680 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallyPathDisconnected⟩

/-- TBE-OP-7716 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7716 : Curated100Frontier7716 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_t1⟩

/-- TBE-OP-7735 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7735 : Curated100Frontier7735 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_uniqueSequentialLimits⟩

/-- TBE-OP-7780 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7780 : Curated100Frontier7780 :=
  ⟨Stone, inferInstance, has_rigid, has_semiregular, Stone.not_countablyTight⟩

/-- TBE-OP-7810 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7810 : Curated100Frontier7810 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_locallyConnected⟩

/-- TBE-OP-7829 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7829 : Curated100Frontier7829 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_dSpace, has_rigid⟩

/-- TBE-OP-7855 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7855 : Curated100Frontier7855 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_wellFiltered⟩

/-- TBE-OP-7871 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7871 : Curated100Frontier7871 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_sober⟩

/-- TBE-OP-7921 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7921 : Curated100Frontier7921 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_locallyPathConnected⟩

/-- TBE-OP-8047 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8047 : Curated100Frontier8047 :=
  ⟨Stone, inferInstance, has_rigid, has_totallyPathDisconnected, Stone.not_countablyTight⟩

/-- TBE-OP-8137 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8137 : Curated100Frontier8137 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_sequentiallyCompact⟩

/-- TBE-OP-8551 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8551 : Curated100Frontier8551 :=
  ⟨Stone, inferInstance, has_coherent, Stone.containsBetaNat, has_rigid⟩

/-- TBE-OP-8623 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8623 : Curated100Frontier8623 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_countableDispersionSet, has_rigid⟩

/-- TBE-OP-8637 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8637 : Curated100Frontier8637 :=
  ⟨Stone, inferInstance, has_countableDispersionSet, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-8796 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8796 : Curated100Frontier8796 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-8855 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8855 : Curated100Frontier8855 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_semiregular⟩

/-- TBE-OP-8874 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8874 : Curated100Frontier8874 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_locallyConnected⟩

/-- TBE-OP-9236 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9236 : Curated100Frontier9236 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_weightAtMostC⟩

/-- TBE-OP-9586 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9586 : Curated100Frontier9586 :=
  ⟨Stone, inferInstance, has_rigid, has_weightAtMostC, Stone.not_countablyTight⟩

/-- TBE-OP-9677 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9677 : Curated100Frontier9677 :=
  ⟨Stone, inferInstance, has_cardinalityAtMost2ToC, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-9838 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9838 : Curated100Frontier9838 :=
  ⟨Stone, inferInstance, has_cardinalityAtMost2ToC, Stone.containsBetaNat, has_rigid⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone

end
end _Consolidated_005

-- Source: TbeOp6691/Excluded.lean
section _Consolidated_006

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
end _Consolidated_006

-- Source: TbeOp6691/Included.lean
section _Consolidated_007

/-!
# Further properties of the included-point extension of the rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included

open FrontierMined RigidTreeExtensions

attribute [local instance] ClosedTree.dispersion

private theorem has_biconnected : BiconnectedSpace ClosedTree :=
  inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace ClosedTree ∧
    WeaklyLocallyCompactSpace ClosedTree) := by
  intro h
  apply ClosedTree.not_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_sigmaLocallyCompact h

/-- TBE-OP-6658 follows from the included-point extension of the rigid tree. -/
theorem op6658 : Curated100Frontier6658 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_normal⟩

/-- TBE-OP-6661 follows from the included-point extension of the rigid tree. -/
theorem op6661 : Curated100Frontier6661 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_normal⟩

/-- TBE-OP-6669 follows from the included-point extension of the rigid tree. -/
theorem op6669 : Curated100Frontier6669 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_hereditarilyParacompact⟩

/-- TBE-OP-6688 follows from the included-point extension of the rigid tree. -/
theorem op6688 : Curated100Frontier6688 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_hereditarilyParacompact⟩

/-- TBE-OP-6690 follows from the included-point extension of the rigid tree. -/
theorem op6690 : Curated100Frontier6690 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_fullyT4⟩

/-- TBE-OP-6729 follows from the included-point extension of the rigid tree. -/
theorem op6729 : Curated100Frontier6729 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_ultraconnected⟩

/-- TBE-OP-6732 follows from the included-point extension of the rigid tree. -/
theorem op6732 : Curated100Frontier6732 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_fullyT4⟩

/-- TBE-OP-6736 follows from the included-point extension of the rigid tree. -/
theorem op6736 : Curated100Frontier6736 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_completelyNormal⟩

/-- TBE-OP-6778 follows from the included-point extension of the rigid tree. -/
theorem op6778 : Curated100Frontier6778 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_ultraconnected⟩

/-- TBE-OP-6850 follows from the included-point extension of the rigid tree. -/
theorem op6850 : Curated100Frontier6850 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_completelyNormal⟩

/-- TBE-OP-6895 follows from the included-point extension of the rigid tree. -/
theorem op6895 : Curated100Frontier6895 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_metacompact⟩

/-- TBE-OP-6966 follows from the included-point extension of the rigid tree. -/
theorem op6966 : Curated100Frontier6966 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_compact⟩

/-- TBE-OP-6974 follows from the included-point extension of the rigid tree. -/
theorem op6974 : Curated100Frontier6974 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_paracompact⟩

/-- TBE-OP-7028 follows from the included-point extension of the rigid tree. -/
theorem op7028 : Curated100Frontier7028 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_compact⟩

/-- TBE-OP-7046 follows from the included-point extension of the rigid tree. -/
theorem op7046 : Curated100Frontier7046 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_paracompact⟩

/-- TBE-OP-7050 follows from the included-point extension of the rigid tree. -/
theorem op7050 : Curated100Frontier7050 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_metacompact⟩

/-- TBE-OP-7053 follows from the included-point extension of the rigid tree. -/
theorem op7053 : Curated100Frontier7053 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_locallyRelativelyCompact⟩

/-- TBE-OP-7125 follows from the included-point extension of the rigid tree. -/
theorem op7125 : Curated100Frontier7125 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_locallyRelativelyCompact⟩

/-- TBE-OP-7280 follows from the included-point extension of the rigid tree. -/
theorem op7280 : Curated100Frontier7280 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7383 follows from the included-point extension of the rigid tree. -/
theorem op7383 : Curated100Frontier7383 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7425 follows from the included-point extension of the rigid tree. -/
theorem op7425 : Curated100Frontier7425 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_weaklyLocallyCompact⟩

/-- TBE-OP-7427 follows from the included-point extension of the rigid tree. -/
theorem op7427 : Curated100Frontier7427 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyMetacompact⟩

/-- TBE-OP-7529 follows from the included-point extension of the rigid tree. -/
theorem op7529 : Curated100Frontier7529 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_seqCompact⟩

/-- TBE-OP-7560 follows from the included-point extension of the rigid tree. -/
theorem op7560 : Curated100Frontier7560 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyCompact⟩

/-- TBE-OP-7568 follows from the included-point extension of the rigid tree. -/
theorem op7568 : Curated100Frontier7568 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyParacompact⟩

/-- TBE-OP-7645 follows from the included-point extension of the rigid tree. -/
theorem op7645 : Curated100Frontier7645 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_seqCompact⟩

/-- TBE-OP-7679 follows from the included-point extension of the rigid tree. -/
theorem op7679 : Curated100Frontier7679 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_countablyCompact⟩

/-- TBE-OP-7714 follows from the included-point extension of the rigid tree. -/
theorem op7714 : Curated100Frontier7714 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_countablyParacompact⟩

/-- TBE-OP-7723 follows from the included-point extension of the rigid tree. -/
theorem op7723 : Curated100Frontier7723 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_countablyMetacompact⟩

/-- TBE-OP-7738 follows from the included-point extension of the rigid tree. -/
theorem op7738 : Curated100Frontier7738 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_limitPointCompact⟩

/-- TBE-OP-7858 follows from the included-point extension of the rigid tree. -/
theorem op7858 : Curated100Frontier7858 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_limitPointCompact⟩

/-- TBE-OP-7864 follows from the included-point extension of the rigid tree. -/
theorem op7864 : Curated100Frontier7864 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_weaklyLocallyCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included

end
end _Consolidated_007

-- Source: TbeOp6697/Continuum.lean
section _Consolidated_008

/-!
# Further properties of the rigid tree of cardinality continuum

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum

open FrontierMined LargeRigidTree

private abbrev Index := ℝ
private abbrev X := Space Index
private theorem no_tight : ¬CountablyTightSpace X := not_countablyTight Index
private theorem no_ccc :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc Index
private theorem no_radial : ¬RadialSpace X := not_radial Index
private theorem tree_size : Cardinal.mk X = Cardinal.continuum := real_cardinality

private theorem has_rigid : RigidSpace X := inferInstance

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_anticompact : AnticompactSpace X := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence X) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_cardinalityAtMost2ToC : Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  cardinalityContinuum_atMost tree_size

private theorem has_perfectlyNormal : PerfectlyNormalSpace X := inferInstance

/-- TBE-OP-7746 follows from the rigid tree of cardinality continuum. -/
theorem op7746 : Curated100Frontier7746 :=
  ⟨X, inferInstance, tree_size, has_rigid, has_sequentiallyDiscrete⟩

/-- TBE-OP-9010 follows from the rigid tree of cardinality continuum. -/
theorem op9010 : Curated100Frontier9010 :=
  ⟨X, inferInstance, has_anticompact, tree_size, has_rigid⟩

/-- TBE-OP-9232 follows from the rigid tree of cardinality continuum. -/
theorem op9232 : Curated100Frontier9232 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_tight⟩

/-- TBE-OP-9749 follows from the rigid tree of cardinality continuum. -/
theorem op9749 : Curated100Frontier9749 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_radial⟩

/-- TBE-OP-9901 follows from the rigid tree of cardinality continuum. -/
theorem op9901 : Curated100Frontier9901 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_nontrivialConvergentSequence⟩

/-- TBE-OP-10728 follows from the rigid tree of cardinality continuum. -/
theorem op10728 : Curated100Frontier10728 :=
  ⟨X, inferInstance, has_cardinalityAtMost2ToC, has_rigid, no_ccc⟩

/-- TBE-OP-10950 follows from the rigid tree of cardinality continuum. -/
theorem op10950 : Curated100Frontier10950 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_ccc⟩

/-- TBE-OP-11074 follows from the rigid tree of cardinality continuum. -/
theorem op11074 : Curated100Frontier11074 :=
  ⟨X, inferInstance, tree_size, has_perfectlyNormal, no_tight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum

end
end _Consolidated_008

-- Source: TbeOp6697/Middle.lean
section _Consolidated_009

/-!
# Further properties of the realcompact rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle

open FrontierMined LargeRigidTree

private abbrev Index := ℝ × Set ℝ
private abbrev X := Space Index
private theorem no_lindelof : ¬LindelofSpace X := not_lindelof Index
private theorem no_ccc :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc Index
private theorem tree_size : Cardinal.mk X = 2 ^ Cardinal.continuum := realPowerset_cardinality

private theorem tree_realcompact : RealcompactSpace X :=
  realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    tree_size.le

private theorem no_small_weight : ¬WeightAtMostContinuum X :=
  realPowerset_not_weightAtMostContinuum

private theorem has_rigid : RigidSpace X := inferInstance

private theorem no_separable : ¬(SeparableSpace X) := by
  intro h
  apply no_ccc
  exact countableChainCondition_of_separableSpace

/-- TBE-OP-7201 follows from the realcompact rigid tree. -/
theorem op7201 : Curated100Frontier7201 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_separable⟩

/-- TBE-OP-7256 follows from the realcompact rigid tree. -/
theorem op7256 : Curated100Frontier7256 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_small_weight⟩

/-- TBE-OP-7369 follows from the realcompact rigid tree. -/
theorem op7369 : Curated100Frontier7369 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_ccc⟩

/-- TBE-OP-8253 follows from the realcompact rigid tree. -/
theorem op8253 : Curated100Frontier8253 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_lindelof⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle

end
end _Consolidated_009

-- Source: TbeOp6698/Cells.lean
section _Consolidated_010

/-!
# Further properties of the rigid CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells

open FrontierMined RigidCW NonseparableRigidCW

private theorem has_cwComplex : CWComplexSpace cellData.X := inferInstance

private theorem has_rigid : RigidSpace cellData.X := inferInstance

private theorem has_perfectlyNormal : PerfectlyNormalSpace cellData.X :=
  CWComplexes.cw_perfectlyNormal

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace cellData.X) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

private theorem no_countablyCompact : ¬(CountablyCompactSpace cellData.X) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace cellData.X) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem has_t0 : T0Space cellData.X :=
  rigid_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum cellData.X) := by
  intro h
  have := has_t0
  apply not_mk_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace cellData.X) := by
  intro h
  apply cellData.not_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_secondCountable : ¬(SecondCountableTopology cellData.X) := by
  intro h
  apply cellData.not_firstCountable
  exact inferInstance

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase cellData.X) := by
  intro h
  apply cellData.not_firstCountable
  exact inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace cellData.X) := by
  intro h
  apply cellData.not_lindelof
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace cellData.X ∧ WeaklyLocallyCompactSpace
    cellData.X) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_linearlyOrderable : ¬(∃ o : LinearOrder cellData.X, @OrderTopology cellData.X _
    o.toPreorder) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountable_of_linearlyOrderable_perfectlyNormal h

private theorem has_locallyPathConnected : LocallyPathConnectedSpace cellData.X :=
  CWComplexes.cw_locallyPathConnected

private theorem has_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    cellData.X := by
  have := has_locallyPathConnected
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

private theorem has_sequential : SequentialSpace cellData.X :=
  CWComplexes.cw_sequential

/-- TBE-OP-6719 follows from the rigid CW complex. -/
theorem op6719 : Curated100Frontier6719 :=
  ⟨cellData.X, inferInstance, inferInstance, has_cwComplex, has_rigid⟩

/-- TBE-OP-6902 follows from the rigid CW complex. -/
theorem op6902 : Curated100Frontier6902 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_weaklyLocallyCompact⟩

/-- TBE-OP-6915 follows from the rigid CW complex. -/
theorem op6915 : Curated100Frontier6915 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sequentiallyCompact⟩

/-- TBE-OP-6926 follows from the rigid CW complex. -/
theorem op6926 : Curated100Frontier6926 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7008 follows from the rigid CW complex. -/
theorem op7008 : Curated100Frontier7008 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, not_mk_le⟩

/-- TBE-OP-7147 follows from the rigid CW complex. -/
theorem op7147 : Curated100Frontier7147 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7192 follows from the rigid CW complex. -/
theorem op7192 : Curated100Frontier7192 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_secondCountable⟩

/-- TBE-OP-7274 follows from the rigid CW complex. -/
theorem op7274 : Curated100Frontier7274 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7293 follows from the rigid CW complex. -/
theorem op7293 : Curated100Frontier7293 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7704 follows from the rigid CW complex. -/
theorem op7704 : Curated100Frontier7704 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_linearlyOrderable⟩

/-- TBE-OP-8362 follows from the rigid CW complex. -/
theorem op8362 : Curated100Frontier8362 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-8399 follows from the rigid CW complex. -/
theorem op8399 : Curated100Frontier8399 :=
  ⟨cellData.X, inferInstance, has_rigid, has_sequential, cellData.not_firstCountable⟩

/-- TBE-OP-8572 follows from the rigid CW complex. -/
theorem op8572 : Curated100Frontier8572 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      cellData.not_firstCountable⟩

/-- TBE-OP-10338 follows from the rigid CW complex. -/
theorem op10338 : Curated100Frontier10338 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      no_weightAtMostC⟩

/-- TBE-OP-10690 follows from the rigid CW complex. -/
theorem op10690 : Curated100Frontier10690 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells

end
end _Consolidated_010

-- Source: TbeOp0297.lean
section _Consolidated_011

/-!
# A subparacompact non-D-space under CH

The existence of a regular `T₁` subparacompact space that is not a D-space
(`EisworthSubparacompactNonDSpace`) is the negation of the statement that every regular `T₁`
subparacompact space is a D-space (`GruenhageSubparacompactDSpace`). Under CH the hereditarily
Lindelöf non-D-space of `TsabanDSpace` is regular, `T₁` and subparacompact, so such a space
exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0297

open GeneralAndOrdered SetTheoreticFlagship

/-- A regular `T₁` subparacompact non-D-space exists exactly when not every regular `T₁`
subparacompact space is a D-space. -/
theorem eisworthSubparacompactNonDSpace_iff_not_gruenhageSubparacompactDSpace :
    EisworthSubparacompactNonDSpace ↔ ¬ GruenhageSubparacompactDSpace := by
  constructor
  · rintro ⟨X, _, hR, hT, hS, hD⟩ h
    exact hD (h X hR hT hS)
  · intro h
    by_contra h'
    refine h fun X _ hR hT hS ↦ ?_
    by_contra hD
    exact h' ⟨X, inferInstance, hR, hT, hS, hD⟩

/-- Under CH there is a regular `T₁` subparacompact space that is not a D-space. -/
theorem eisworthSubparacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    EisworthSubparacompactNonDSpace :=
  eisworthSubparacompactNonDSpace_iff_not_gruenhageSubparacompactDSpace.2
    (TsabanDSpace.not_gruenhageSubparacompact_of_ch hCH)

end TopologyByExample.OpenProblems.Solutions.TbeOp0297

end
end _Consolidated_011

-- Source: TbeOp0238.lean
section _Consolidated_012

/-!
# A countably compact free abelian group in ZFC

Problem TBE-OP-0238 (Tomita; Pearl's problem list, Contributed Problems S22) asks whether in ZFC
some nontrivial free abelian group admits a Hausdorff countably compact group topology. Fraga and
Rodrigues (arXiv:2608.17317, preprint) construct such a topology on the free abelian group of
rank `𝔠`; we use it on `ContinuumIndex →₀ ℤ`, written multiplicatively.

The construction is in the modules `TopologyByExample.OpenProblems.Solutions.Wallace.*`, adapted
from the authors' Lean companion (Apache-2.0).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0238

open TopologyByExample.Wallace

/-- Some nontrivial free abelian group admits a Hausdorff countably compact group topology
(Fraga–Rodrigues). -/
theorem proved :
    OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc := by
  obtain ⟨t, htg, ht2, hcc⟩ := continuumFreeGroup_topology
  exact pearlS22_of_topology t htg ht2 hcc

end TopologyByExample.OpenProblems.Solutions.TbeOp0238

end
end _Consolidated_012

-- Source: TbeOp2851.lean
section _Consolidated_013

/-!
# Compact Gδ subsets of regular paratopological groups

A regular T₁ space is Hausdorff, so the dyadicity result for Hausdorff
paratopological groups applies to the regular case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2851

/-- TBE-OP-2851 follows from the Hausdorff case of TBE-OP-1495. -/
public theorem proved : RecentProgress2.ArhangelskiiCompactGDeltaInParatopologicalGroupDyadic :=
  fun G _ _ K hG _ _ hK hGδ ↦ TbeOp1495.proved G K hG inferInstance hK hGδ

end TopologyByExample.OpenProblems.Solutions.TbeOp2851

end _Consolidated_013
