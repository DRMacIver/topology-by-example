/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import TopologyByExample.OpenProblems.Conditional.UnderDiamond
public import TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedJKLM
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedNOPQ
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart10
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart11
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02
public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part02
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.RigidCWComponent
import TopologyByExample.Spaces.TopologistsSineCurveChain
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Consolidated.GeneralPart07
public import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart14`

Consolidated from 28 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp6697/Giant.lean
section _Consolidated_001

/-!
# Further properties of the large rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant

open FrontierMined LargeRigidTree

private abbrev Index := ℝ × Set (Set ℝ)
private abbrev X := Space Index
private theorem no_lindelof : ¬LindelofSpace X := not_lindelof Index
private theorem no_tight : ¬CountablyTightSpace X := not_countablyTight Index
private theorem no_ccc :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc Index
private theorem no_radial : ¬RadialSpace X := not_radial Index
private theorem tree_meagre : IsMeagre (Set.univ : Set X) := meagre Index

private theorem no_small_cardinality : ¬Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  realDoublePowerset_not_cardinality_le

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set X) :=
  not_not.mpr tree_meagre

private theorem has_t1 : T1Space X := inferInstance

private theorem has_anticompact : AnticompactSpace X := inferInstance

private theorem has_kcSquare : KCSquare X :=
  kcSquare_of_t1Space_of_anticompactSpace

private theorem has_rigid : RigidSpace X := inferInstance

private theorem no_separable : ¬(SeparableSpace X) := by
  intro h
  apply no_ccc
  exact countableChainCondition_of_separableSpace

private theorem has_totallySeparated : TotallySeparatedSpace X := inferInstance

private theorem has_t2 : T2Space X :=
  inferInstance

private theorem has_urysohn : T25Space X :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace X :=
  inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace X := inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace X :=
  inferInstance

private theorem has_regular : RegularSpace X := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_kcSpace : KCSpace X :=
  kcSpace_of_anticompactSpace_of_t1Space

private theorem has_fullyT4 : FullyT4Space X := inferInstance

private theorem has_fullyNormal : FullyT4Space X ∧ T1Space X :=
  fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_perfectlyNormal : PerfectlyNormalSpace X := inferInstance

private theorem has_t0 : T0Space X :=
  inferInstance

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum X) := by
  intro h
  have := has_t0
  have := h
  apply no_small_cardinality
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem has_wellFiltered : WellFilteredSpace X :=
  anticompact_wellFilteredSpace

private theorem has_sober : SoberSpace X := by
  have := has_t2
  exact soberSpace_of_t2Space

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem has_totallyDisconnected : TotallyDisconnectedSpace X :=
  inferInstance

private theorem has_dSpace : DSpace X :=
  dSpace_of_t1Space

private theorem has_semiregular : SemiregularSpace X := by
  have := has_regular
  exact inferInstance

private theorem no_countable : ¬(Countable X) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem has_submetrizable : SubmetrizableSpace X := inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace X) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem no_compact : ¬(CompactSpace X) := by
  intro h
  apply no_sigmaCompact
  exact inferInstance

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace X) := by
  intro h
  apply no_radial
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_firstCountable : ¬(FirstCountableTopology X) := by
  intro h
  apply no_frechetUrysohn
  exact inferInstance

private theorem no_countablyCompact : ¬(CountablyCompactSpace X) := by
  intro h
  apply no_firstCountable
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace X) := by
  intro h
  apply no_tight
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace X) := by
  intro h
  apply no_firstCountable
  exact firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

private theorem has_gdeltaSpace : GDeltaSpace X :=
  GDeltaSpace.of_perfectlyNormal

private theorem no_countableSpread : ¬(CountableSpread X) := by
  intro h
  apply no_ccc
  exact ccc_of_countableSpread

private theorem no_countableExtent : ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have := has_gdeltaSpace
  apply no_countableSpread
  exact GDeltaSpace.countableSpread h

private theorem no_limitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  apply no_countableExtent
  exact countableExtent_of_limitPointCompact h

private theorem has_normal : NormalSpace X :=
  inferInstance

private theorem no_pseudocompact : ¬(PseudocompactSpace X) := by
  intro h
  have := has_normal
  have := h
  apply no_limitPointCompact
  exact limitPointCompact_of_normalSpace_of_pseudocompactSpace

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence X) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace X) := by
  intro h
  apply no_lindelof
  exact inferInstance

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk X < Cardinal.continuum) := by
  intro h
  apply no_small_cardinality
  exact cardinalityLessThanContinuum_atMost h

private theorem has_hereditarilyParacompact : HereditarilyParacompactSpace X := inferInstance

private theorem has_coherent : CoherentSpace X :=
  coherentSpace_of_anticompactSpace

private theorem has_paracompact : ParacompactSpace X := inferInstance

private theorem has_metacompact : MetacompactSpace X :=
  inferInstance

private theorem no_subsingleton : ¬Subsingleton X := not_subsingleton X

private theorem no_baire : ¬(BaireSpace X) := by
  intro h
  apply no_subsingleton
  exact subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp not_second_category)

private theorem no_locallyCompact : ¬(LocallyCompactSpace X) := by
  intro h
  have := has_wellFiltered
  apply no_baire
  exact baireSpace_of_locallyCompact_of_wellFiltered

private theorem no_coreCompact : ¬(CoreCompactSpace X) := by
  intro h
  have := has_sober
  have := h
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_completelyNormal : CompletelyNormalSpace X :=
  inferInstance

private theorem no_sequential : ¬(SequentialSpace X) := by
  intro h
  apply no_tight
  exact CompactHausdorff.sequential_countablyTight

private theorem no_containsBetaNat : ¬(ContainsBetaNat X) := by
  intro h
  have hneg : ¬(AnticompactSpace X) :=
    SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat
  exact hneg has_anticompact

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

private theorem has_countableDispersionSet : HasCountableDispersionSet X := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_extremallyDisconnected : ExtremallyDisconnected X := inferInstance

/-- TBE-OP-6751 follows from the large rigid tree. -/
theorem op6751 : Curated100Frontier6751 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_separable⟩

/-- TBE-OP-6753 follows from the large rigid tree. -/
theorem op6753 : Curated100Frontier6753 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_separable⟩

/-- TBE-OP-6756 follows from the large rigid tree. -/
theorem op6756 : Curated100Frontier6756 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_separable⟩

/-- TBE-OP-6759 follows from the large rigid tree. -/
theorem op6759 : Curated100Frontier6759 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_separable⟩

/-- TBE-OP-6761 follows from the large rigid tree. -/
theorem op6761 : Curated100Frontier6761 :=
  ⟨X, inferInstance, has_regular, has_rigid, no_separable⟩

/-- TBE-OP-6763 follows from the large rigid tree. -/
theorem op6763 : Curated100Frontier6763 :=
  ⟨X, inferInstance, has_completelyRegular, has_rigid, no_separable⟩

/-- TBE-OP-6794 follows from the large rigid tree. -/
theorem op6794 : Curated100Frontier6794 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_separable⟩

/-- TBE-OP-6802 follows from the large rigid tree. -/
theorem op6802 : Curated100Frontier6802 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_separable⟩

/-- TBE-OP-6809 follows from the large rigid tree. -/
theorem op6809 : Curated100Frontier6809 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_separable⟩

/-- TBE-OP-6829 follows from the large rigid tree. -/
theorem op6829 : Curated100Frontier6829 :=
  ⟨X, inferInstance, has_fullyNormal, has_rigid, no_lindelof⟩

/-- TBE-OP-6831 follows from the large rigid tree. -/
theorem op6831 : Curated100Frontier6831 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_ccc⟩

/-- TBE-OP-6837 follows from the large rigid tree. -/
theorem op6837 : Curated100Frontier6837 :=
  ⟨X, inferInstance, has_completelyRegular, has_rigid, no_ccc⟩

/-- TBE-OP-6854 follows from the large rigid tree. -/
theorem op6854 : Curated100Frontier6854 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_weightAtMostC⟩

/-- TBE-OP-6855 follows from the large rigid tree. -/
theorem op6855 : Curated100Frontier6855 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_small_cardinality⟩

/-- TBE-OP-6861 follows from the large rigid tree. -/
theorem op6861 : Curated100Frontier6861 :=
  ⟨X, inferInstance, has_rigid, has_wellFiltered, no_separable⟩

/-- TBE-OP-6863 follows from the large rigid tree. -/
theorem op6863 : Curated100Frontier6863 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_separable⟩

/-- TBE-OP-6867 follows from the large rigid tree. -/
theorem op6867 : Curated100Frontier6867 :=
  ⟨X, inferInstance, has_rigid, has_sober, no_separable⟩

/-- TBE-OP-6868 follows from the large rigid tree. -/
theorem op6868 : Curated100Frontier6868 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_separable⟩

/-- TBE-OP-6885 follows from the large rigid tree. -/
theorem op6885 : Curated100Frontier6885 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_separable⟩

/-- TBE-OP-6898 follows from the large rigid tree. -/
theorem op6898 : Curated100Frontier6898 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_ccc⟩

/-- TBE-OP-6899 follows from the large rigid tree. -/
theorem op6899 : Curated100Frontier6899 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_ccc⟩

/-- TBE-OP-6901 follows from the large rigid tree. -/
theorem op6901 : Curated100Frontier6901 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_ccc⟩

/-- TBE-OP-6904 follows from the large rigid tree. -/
theorem op6904 : Curated100Frontier6904 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_ccc⟩

/-- TBE-OP-6906 follows from the large rigid tree. -/
theorem op6906 : Curated100Frontier6906 :=
  ⟨X, inferInstance, has_regular, has_rigid, no_ccc⟩

/-- TBE-OP-6907 follows from the large rigid tree. -/
theorem op6907 : Curated100Frontier6907 :=
  ⟨X, inferInstance, has_fullyNormal, has_rigid, no_separable⟩

/-- TBE-OP-6917 follows from the large rigid tree. -/
theorem op6917 : Curated100Frontier6917 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_small_cardinality⟩

/-- TBE-OP-6919 follows from the large rigid tree. -/
theorem op6919 : Curated100Frontier6919 :=
  ⟨X, inferInstance, has_rigid, has_zeroDimensional, no_ccc⟩

/-- TBE-OP-6923 follows from the large rigid tree. -/
theorem op6923 : Curated100Frontier6923 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_ccc⟩

/-- TBE-OP-6928 follows from the large rigid tree. -/
theorem op6928 : Curated100Frontier6928 :=
  ⟨X, inferInstance, has_dSpace, has_rigid, no_separable⟩

/-- TBE-OP-6940 follows from the large rigid tree. -/
theorem op6940 : Curated100Frontier6940 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_weightAtMostC⟩

/-- TBE-OP-6961 follows from the large rigid tree. -/
theorem op6961 : Curated100Frontier6961 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_weightAtMostC⟩

/-- TBE-OP-6986 follows from the large rigid tree. -/
theorem op6986 : Curated100Frontier6986 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_ccc⟩

/-- TBE-OP-6988 follows from the large rigid tree. -/
theorem op6988 : Curated100Frontier6988 :=
  ⟨X, inferInstance, has_fullyNormal, has_rigid, no_ccc⟩

/-- TBE-OP-6990 follows from the large rigid tree. -/
theorem op6990 : Curated100Frontier6990 :=
  ⟨X, inferInstance, has_completelyRegular, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7021 follows from the large rigid tree. -/
theorem op7021 : Curated100Frontier7021 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_ccc⟩

/-- TBE-OP-7026 follows from the large rigid tree. -/
theorem op7026 : Curated100Frontier7026 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_small_cardinality⟩

/-- TBE-OP-7048 follows from the large rigid tree. -/
theorem op7048 : Curated100Frontier7048 :=
  ⟨X, inferInstance, has_rigid, has_wellFiltered, no_ccc⟩

/-- TBE-OP-7052 follows from the large rigid tree. -/
theorem op7052 : Curated100Frontier7052 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_ccc⟩

/-- TBE-OP-7055 follows from the large rigid tree. -/
theorem op7055 : Curated100Frontier7055 :=
  ⟨X, inferInstance, has_rigid, has_sober, no_ccc⟩

/-- TBE-OP-7056 follows from the large rigid tree. -/
theorem op7056 : Curated100Frontier7056 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_ccc⟩

/-- TBE-OP-7058 follows from the large rigid tree. -/
theorem op7058 : Curated100Frontier7058 :=
  ⟨X, inferInstance, has_completelyRegular, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7064 follows from the large rigid tree. -/
theorem op7064 : Curated100Frontier7064 :=
  ⟨X, inferInstance, has_regular, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7070 follows from the large rigid tree. -/
theorem op7070 : Curated100Frontier7070 :=
  ⟨X, inferInstance, has_fullyNormal, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7071 follows from the large rigid tree. -/
theorem op7071 : Curated100Frontier7071 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7081 follows from the large rigid tree. -/
theorem op7081 : Curated100Frontier7081 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_small_cardinality⟩

/-- TBE-OP-7088 follows from the large rigid tree. -/
theorem op7088 : Curated100Frontier7088 :=
  ⟨X, inferInstance, has_regular, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7109 follows from the large rigid tree. -/
theorem op7109 : Curated100Frontier7109 :=
  ⟨X, inferInstance, has_rigid, has_semiregular, no_separable⟩

/-- TBE-OP-7122 follows from the large rigid tree. -/
theorem op7122 : Curated100Frontier7122 :=
  ⟨X, inferInstance, has_dSpace, has_rigid, no_ccc⟩

/-- TBE-OP-7124 follows from the large rigid tree. -/
theorem op7124 : Curated100Frontier7124 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7128 follows from the large rigid tree. -/
theorem op7128 : Curated100Frontier7128 :=
  ⟨X, inferInstance, has_fullyNormal, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7150 follows from the large rigid tree. -/
theorem op7150 : Curated100Frontier7150 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7170 follows from the large rigid tree. -/
theorem op7170 : Curated100Frontier7170 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_countable⟩

/-- TBE-OP-7179 follows from the large rigid tree. -/
theorem op7179 : Curated100Frontier7179 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_ccc⟩

/-- TBE-OP-7182 follows from the large rigid tree. -/
theorem op7182 : Curated100Frontier7182 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_small_cardinality⟩

/-- TBE-OP-7199 follows from the large rigid tree. -/
theorem op7199 : Curated100Frontier7199 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_separable⟩

/-- TBE-OP-7228 follows from the large rigid tree. -/
theorem op7228 : Curated100Frontier7228 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_small_cardinality⟩

/-- TBE-OP-7237 follows from the large rigid tree. -/
theorem op7237 : Curated100Frontier7237 :=
  ⟨X, inferInstance, has_rigid, no_compact, no_tight⟩

/-- TBE-OP-7260 follows from the large rigid tree. -/
theorem op7260 : Curated100Frontier7260 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_countablyCompact⟩

/-- TBE-OP-7269 follows from the large rigid tree. -/
theorem op7269 : Curated100Frontier7269 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7275 follows from the large rigid tree. -/
theorem op7275 : Curated100Frontier7275 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7282 follows from the large rigid tree. -/
theorem op7282 : Curated100Frontier7282 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_weightAtMostC⟩

/-- TBE-OP-7288 follows from the large rigid tree. -/
theorem op7288 : Curated100Frontier7288 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_weightAtMostC⟩

/-- TBE-OP-7289 follows from the large rigid tree. -/
theorem op7289 : Curated100Frontier7289 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_lindelof⟩

/-- TBE-OP-7291 follows from the large rigid tree. -/
theorem op7291 : Curated100Frontier7291 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7336 follows from the large rigid tree. -/
theorem op7336 : Curated100Frontier7336 :=
  ⟨X, inferInstance, has_dSpace, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7351 follows from the large rigid tree. -/
theorem op7351 : Curated100Frontier7351 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_separable⟩

/-- TBE-OP-7356 follows from the large rigid tree. -/
theorem op7356 : Curated100Frontier7356 :=
  ⟨X, inferInstance, has_rigid, has_wellFiltered, no_weightAtMostC⟩

/-- TBE-OP-7357 follows from the large rigid tree. -/
theorem op7357 : Curated100Frontier7357 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_weightAtMostC⟩

/-- TBE-OP-7359 follows from the large rigid tree. -/
theorem op7359 : Curated100Frontier7359 :=
  ⟨X, inferInstance, has_rigid, has_semiregular, no_ccc⟩

/-- TBE-OP-7364 follows from the large rigid tree. -/
theorem op7364 : Curated100Frontier7364 :=
  ⟨X, inferInstance, has_rigid, no_lindelof, no_separable⟩

/-- TBE-OP-7370 follows from the large rigid tree. -/
theorem op7370 : Curated100Frontier7370 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_hereditarilySeparable⟩

/-- TBE-OP-7371 follows from the large rigid tree. -/
theorem op7371 : Curated100Frontier7371 :=
  ⟨X, inferInstance, has_rigid, has_sober, no_weightAtMostC⟩

/-- TBE-OP-7372 follows from the large rigid tree. -/
theorem op7372 : Curated100Frontier7372 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_weightAtMostC⟩

/-- TBE-OP-7373 follows from the large rigid tree. -/
theorem op7373 : Curated100Frontier7373 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_lindelof⟩

/-- TBE-OP-7378 follows from the large rigid tree. -/
theorem op7378 : Curated100Frontier7378 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_sigmaLocallyCompact⟩

/-- TBE-OP-7394 follows from the large rigid tree. -/
theorem op7394 : Curated100Frontier7394 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_sigmaCompact⟩

/-- TBE-OP-7395 follows from the large rigid tree. -/
theorem op7395 : Curated100Frontier7395 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_weaklyLocallyCompact⟩

/-- TBE-OP-7397 follows from the large rigid tree. -/
theorem op7397 : Curated100Frontier7397 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_limitPointCompact⟩

/-- TBE-OP-7400 follows from the large rigid tree. -/
theorem op7400 : Curated100Frontier7400 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_pseudocompact⟩

/-- TBE-OP-7407 follows from the large rigid tree. -/
theorem op7407 : Curated100Frontier7407 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7434 follows from the large rigid tree. -/
theorem op7434 : Curated100Frontier7434 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_separable⟩

/-- TBE-OP-7462 follows from the large rigid tree. -/
theorem op7462 : Curated100Frontier7462 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_ccc⟩

/-- TBE-OP-7475 follows from the large rigid tree. -/
theorem op7475 : Curated100Frontier7475 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_tight⟩

/-- TBE-OP-7479 follows from the large rigid tree. -/
theorem op7479 : Curated100Frontier7479 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_weightAtMostC⟩

/-- TBE-OP-7486 follows from the large rigid tree. -/
theorem op7486 : Curated100Frontier7486 :=
  ⟨X, inferInstance, has_rigid, no_countable, no_nontrivialConvergentSequence⟩

/-- TBE-OP-7487 follows from the large rigid tree. -/
theorem op7487 : Curated100Frontier7487 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_hereditarilyLindelof⟩

/-- TBE-OP-7491 follows from the large rigid tree. -/
theorem op7491 : Curated100Frontier7491 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_cardinalityLessThanC⟩

/-- TBE-OP-7538 follows from the large rigid tree. -/
theorem op7538 : Curated100Frontier7538 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_lindelof⟩

/-- TBE-OP-7563 follows from the large rigid tree. -/
theorem op7563 : Curated100Frontier7563 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7593 follows from the large rigid tree. -/
theorem op7593 : Curated100Frontier7593 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_small_cardinality⟩

/-- TBE-OP-7601 follows from the large rigid tree. -/
theorem op7601 : Curated100Frontier7601 :=
  ⟨X, inferInstance, has_perfectlyNormal, has_rigid, no_tight⟩

/-- TBE-OP-7603 follows from the large rigid tree. -/
theorem op7603 : Curated100Frontier7603 :=
  ⟨X, inferInstance, has_coherent, has_rigid, no_ccc⟩

/-- TBE-OP-7606 follows from the large rigid tree. -/
theorem op7606 : Curated100Frontier7606 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_lindelof⟩

/-- TBE-OP-7619 follows from the large rigid tree. -/
theorem op7619 : Curated100Frontier7619 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_sigmaCompact⟩

/-- TBE-OP-7652 follows from the large rigid tree. -/
theorem op7652 : Curated100Frontier7652 :=
  ⟨X, inferInstance, has_dSpace, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7675 follows from the large rigid tree. -/
theorem op7675 : Curated100Frontier7675 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_lindelof⟩

/-- TBE-OP-7677 follows from the large rigid tree. -/
theorem op7677 : Curated100Frontier7677 :=
  ⟨X, inferInstance, has_paracompact, has_rigid, no_lindelof⟩

/-- TBE-OP-7685 follows from the large rigid tree. -/
theorem op7685 : Curated100Frontier7685 :=
  ⟨X, inferInstance, has_fullyT4, has_rigid, no_lindelof⟩

/-- TBE-OP-7687 follows from the large rigid tree. -/
theorem op7687 : Curated100Frontier7687 :=
  ⟨X, inferInstance, has_rigid, has_wellFiltered, no_small_cardinality⟩

/-- TBE-OP-7693 follows from the large rigid tree. -/
theorem op7693 : Curated100Frontier7693 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_small_cardinality⟩

/-- TBE-OP-7710 follows from the large rigid tree. -/
theorem op7710 : Curated100Frontier7710 :=
  ⟨X, inferInstance, has_rigid, has_sober, no_small_cardinality⟩

/-- TBE-OP-7711 follows from the large rigid tree. -/
theorem op7711 : Curated100Frontier7711 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_small_cardinality⟩

/-- TBE-OP-7720 follows from the large rigid tree. -/
theorem op7720 : Curated100Frontier7720 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7727 follows from the large rigid tree. -/
theorem op7727 : Curated100Frontier7727 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_small_cardinality⟩

/-- TBE-OP-7734 follows from the large rigid tree. -/
theorem op7734 : Curated100Frontier7734 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_lindelof⟩

/-- TBE-OP-7754 follows from the large rigid tree. -/
theorem op7754 : Curated100Frontier7754 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_tight⟩

/-- TBE-OP-7760 follows from the large rigid tree. -/
theorem op7760 : Curated100Frontier7760 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_tight⟩

/-- TBE-OP-7767 follows from the large rigid tree. -/
theorem op7767 : Curated100Frontier7767 :=
  ⟨X, inferInstance, has_coherent, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7794 follows from the large rigid tree. -/
theorem op7794 : Curated100Frontier7794 :=
  ⟨X, inferInstance, has_rigid, no_coreCompact, no_tight⟩

/-- TBE-OP-7838 follows from the large rigid tree. -/
theorem op7838 : Curated100Frontier7838 :=
  ⟨X, inferInstance, has_rigid, no_frechetUrysohn, no_separable⟩

/-- TBE-OP-7890 follows from the large rigid tree. -/
theorem op7890 : Curated100Frontier7890 :=
  ⟨X, inferInstance, has_fullyT4, has_perfectlyNormal, no_tight⟩

/-- TBE-OP-7901 follows from the large rigid tree. -/
theorem op7901 : Curated100Frontier7901 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_ccc⟩

/-- TBE-OP-7914 follows from the large rigid tree. -/
theorem op7914 : Curated100Frontier7914 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_locallyCompact⟩

/-- TBE-OP-7940 follows from the large rigid tree. -/
theorem op7940 : Curated100Frontier7940 :=
  ⟨X, inferInstance, has_rigid, no_firstCountable, no_separable⟩

/-- TBE-OP-8007 follows from the large rigid tree. -/
theorem op8007 : Curated100Frontier8007 :=
  ⟨X, inferInstance, has_rigid, no_separable, no_sequential⟩

/-- TBE-OP-8050 follows from the large rigid tree. -/
theorem op8050 : Curated100Frontier8050 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_sigmaCompact⟩

/-- TBE-OP-8132 follows from the large rigid tree. -/
theorem op8132 : Curated100Frontier8132 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_ccc⟩

/-- TBE-OP-8148 follows from the large rigid tree. -/
theorem op8148 : Curated100Frontier8148 :=
  ⟨X, inferInstance, has_coherent, has_rigid, no_small_cardinality⟩

/-- TBE-OP-8184 follows from the large rigid tree. -/
theorem op8184 : Curated100Frontier8184 :=
  ⟨X, inferInstance, has_rigid, no_containsBetaNat, no_tight⟩

/-- TBE-OP-8193 follows from the large rigid tree. -/
theorem op8193 : Curated100Frontier8193 :=
  ⟨X, inferInstance, has_rigid, no_nontrivialConvergentSequence, no_sigmaCompact⟩

/-- TBE-OP-8232 follows from the large rigid tree. -/
theorem op8232 : Curated100Frontier8232 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_weightAtMostC⟩

/-- TBE-OP-8241 follows from the large rigid tree. -/
theorem op8241 : Curated100Frontier8241 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_separable⟩

/-- TBE-OP-8242 follows from the large rigid tree. -/
theorem op8242 : Curated100Frontier8242 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_separable⟩

/-- TBE-OP-8293 follows from the large rigid tree. -/
theorem op8293 : Curated100Frontier8293 :=
  ⟨X, inferInstance, has_rigid, has_semiregular, no_weightAtMostC⟩

/-- TBE-OP-8297 follows from the large rigid tree. -/
theorem op8297 : Curated100Frontier8297 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_ccc⟩

/-- TBE-OP-8306 follows from the large rigid tree. -/
theorem op8306 : Curated100Frontier8306 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_hereditarilyLindelof⟩

/-- TBE-OP-8314 follows from the large rigid tree. -/
theorem op8314 : Curated100Frontier8314 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_small_cardinality⟩

/-- TBE-OP-8345 follows from the large rigid tree. -/
theorem op8345 : Curated100Frontier8345 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-8352 follows from the large rigid tree. -/
theorem op8352 : Curated100Frontier8352 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_separable⟩

/-- TBE-OP-8401 follows from the large rigid tree. -/
theorem op8401 : Curated100Frontier8401 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-8409 follows from the large rigid tree. -/
theorem op8409 : Curated100Frontier8409 :=
  ⟨X, inferInstance, has_rigid, no_nontrivialConvergentSequence, no_hereditarilySeparable⟩

/-- TBE-OP-8419 follows from the large rigid tree. -/
theorem op8419 : Curated100Frontier8419 :=
  ⟨X, inferInstance, has_countableDispersionSet, has_rigid, no_separable⟩

/-- TBE-OP-8450 follows from the large rigid tree. -/
theorem op8450 : Curated100Frontier8450 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_ccc⟩

/-- TBE-OP-8451 follows from the large rigid tree. -/
theorem op8451 : Curated100Frontier8451 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_tight⟩

/-- TBE-OP-8538 follows from the large rigid tree. -/
theorem op8538 : Curated100Frontier8538 :=
  ⟨X, inferInstance, has_rigid, no_firstCountable, no_weightAtMostC⟩

/-- TBE-OP-8548 follows from the large rigid tree. -/
theorem op8548 : Curated100Frontier8548 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-8556 follows from the large rigid tree. -/
theorem op8556 : Curated100Frontier8556 :=
  ⟨X, inferInstance, has_rigid, no_tight, not_second_category⟩

/-- TBE-OP-8567 follows from the large rigid tree. -/
theorem op8567 : Curated100Frontier8567 :=
  ⟨X, inferInstance, has_rigid, no_frechetUrysohn, no_weightAtMostC⟩

/-- TBE-OP-8584 follows from the large rigid tree. -/
theorem op8584 : Curated100Frontier8584 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_firstCountable⟩

/-- TBE-OP-8607 follows from the large rigid tree. -/
theorem op8607 : Curated100Frontier8607 :=
  ⟨X, inferInstance, has_rigid, no_cardinalityLessThanC, no_nontrivialConvergentSequence⟩

/-- TBE-OP-8611 follows from the large rigid tree. -/
theorem op8611 : Curated100Frontier8611 :=
  ⟨X, inferInstance, has_rigid, no_nontrivialConvergentSequence, no_hereditarilyLindelof⟩

/-- TBE-OP-8627 follows from the large rigid tree. -/
theorem op8627 : Curated100Frontier8627 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_weightAtMostC⟩

/-- TBE-OP-8635 follows from the large rigid tree. -/
theorem op8635 : Curated100Frontier8635 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_frechetUrysohn⟩

/-- TBE-OP-8638 follows from the large rigid tree. -/
theorem op8638 : Curated100Frontier8638 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_nontrivialConvergentSequence⟩

/-- TBE-OP-8657 follows from the large rigid tree. -/
theorem op8657 : Curated100Frontier8657 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_sequential⟩

/-- TBE-OP-8663 follows from the large rigid tree. -/
theorem op8663 : Curated100Frontier8663 :=
  ⟨X, inferInstance, has_rigid, no_radial, no_separable⟩

/-- TBE-OP-8733 follows from the large rigid tree. -/
theorem op8733 : Curated100Frontier8733 :=
  ⟨X, inferInstance, has_rigid, no_ccc, not_second_category⟩

/-- TBE-OP-8773 follows from the large rigid tree. -/
theorem op8773 : Curated100Frontier8773 :=
  ⟨X, inferInstance, has_rigid, has_semiregular, no_small_cardinality⟩

/-- TBE-OP-8785 follows from the large rigid tree. -/
theorem op8785 : Curated100Frontier8785 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_cardinalityLessThanC⟩

/-- TBE-OP-8786 follows from the large rigid tree. -/
theorem op8786 : Curated100Frontier8786 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_hereditarilyLindelof⟩

/-- TBE-OP-8846 follows from the large rigid tree. -/
theorem op8846 : Curated100Frontier8846 :=
  ⟨X, inferInstance, has_rigid, no_sequential, no_weightAtMostC⟩

/-- TBE-OP-8886 follows from the large rigid tree. -/
theorem op8886 : Curated100Frontier8886 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_small_cardinality⟩

/-- TBE-OP-8910 follows from the large rigid tree. -/
theorem op8910 : Curated100Frontier8910 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_tight⟩

/-- TBE-OP-9013 follows from the large rigid tree. -/
theorem op9013 : Curated100Frontier9013 :=
  ⟨X, inferInstance, has_anticompact, has_rigid, no_lindelof⟩

/-- TBE-OP-9042 follows from the large rigid tree. -/
theorem op9042 : Curated100Frontier9042 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_lindelof⟩

/-- TBE-OP-9065 follows from the large rigid tree. -/
theorem op9065 : Curated100Frontier9065 :=
  ⟨X, inferInstance, has_countableDispersionSet, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-9071 follows from the large rigid tree. -/
theorem op9071 : Curated100Frontier9071 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_separable⟩

/-- TBE-OP-9196 follows from the large rigid tree. -/
theorem op9196 : Curated100Frontier9196 :=
  ⟨X, inferInstance, has_fullyNormal, has_perfectlyNormal, no_tight⟩

/-- TBE-OP-9234 follows from the large rigid tree. -/
theorem op9234 : Curated100Frontier9234 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-9285 follows from the large rigid tree. -/
theorem op9285 : Curated100Frontier9285 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_firstCountable⟩

/-- TBE-OP-9290 follows from the large rigid tree. -/
theorem op9290 : Curated100Frontier9290 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_radial⟩

/-- TBE-OP-9310 follows from the large rigid tree. -/
theorem op9310 : Curated100Frontier9310 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_tight⟩

/-- TBE-OP-9344 follows from the large rigid tree. -/
theorem op9344 : Curated100Frontier9344 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_tight⟩

/-- TBE-OP-9345 follows from the large rigid tree. -/
theorem op9345 : Curated100Frontier9345 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_frechetUrysohn⟩

/-- TBE-OP-9348 follows from the large rigid tree. -/
theorem op9348 : Curated100Frontier9348 :=
  ⟨X, inferInstance, has_rigid, no_ccc, no_nontrivialConvergentSequence⟩

/-- TBE-OP-9349 follows from the large rigid tree. -/
theorem op9349 : Curated100Frontier9349 :=
  ⟨X, inferInstance, has_rigid, no_tight, no_weightAtMostC⟩

/-- TBE-OP-9355 follows from the large rigid tree. -/
theorem op9355 : Curated100Frontier9355 :=
  ⟨X, inferInstance, has_rigid, no_nontrivialConvergentSequence, no_lindelof⟩

/-- TBE-OP-9360 follows from the large rigid tree. -/
theorem op9360 : Curated100Frontier9360 :=
  ⟨X, inferInstance, has_rigid, no_radial, no_weightAtMostC⟩

/-- TBE-OP-9438 follows from the large rigid tree. -/
theorem op9438 : Curated100Frontier9438 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_sequential⟩

/-- TBE-OP-9448 follows from the large rigid tree. -/
theorem op9448 : Curated100Frontier9448 :=
  ⟨X, inferInstance, has_countableDispersionSet, has_rigid, no_ccc⟩

/-- TBE-OP-9453 follows from the large rigid tree. -/
theorem op9453 : Curated100Frontier9453 :=
  ⟨X, inferInstance, has_rigid, no_nontrivialConvergentSequence, no_separable⟩

/-- TBE-OP-9454 follows from the large rigid tree. -/
theorem op9454 : Curated100Frontier9454 :=
  ⟨X, inferInstance, has_rigid, no_nontrivialConvergentSequence, no_weightAtMostC⟩

/-- TBE-OP-9506 follows from the large rigid tree. -/
theorem op9506 : Curated100Frontier9506 :=
  ⟨X, inferInstance, has_rigid, no_lindelof, no_weightAtMostC⟩

/-- TBE-OP-9526 follows from the large rigid tree. -/
theorem op9526 : Curated100Frontier9526 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-9533 follows from the large rigid tree. -/
theorem op9533 : Curated100Frontier9533 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, not_second_category⟩

/-- TBE-OP-9585 follows from the large rigid tree. -/
theorem op9585 : Curated100Frontier9585 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_tight⟩

/-- TBE-OP-9625 follows from the large rigid tree. -/
theorem op9625 : Curated100Frontier9625 :=
  ⟨X, inferInstance, has_rigid, not_second_category, no_weightAtMostC⟩

/-- TBE-OP-9627 follows from the large rigid tree. -/
theorem op9627 : Curated100Frontier9627 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_ccc⟩

/-- TBE-OP-9660 follows from the large rigid tree. -/
theorem op9660 : Curated100Frontier9660 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_nontrivialConvergentSequence⟩

/-- TBE-OP-9661 follows from the large rigid tree. -/
theorem op9661 : Curated100Frontier9661 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_lindelof⟩

/-- TBE-OP-9662 follows from the large rigid tree. -/
theorem op9662 : Curated100Frontier9662 :=
  ⟨X, inferInstance, has_rigid, no_small_cardinality, no_radial⟩

/-- TBE-OP-9708 follows from the large rigid tree. -/
theorem op9708 : Curated100Frontier9708 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_separable⟩

/-- TBE-OP-9711 follows from the large rigid tree. -/
theorem op9711 : Curated100Frontier9711 :=
  ⟨X, inferInstance, has_countableDispersionSet, has_rigid, no_small_cardinality⟩

/-- TBE-OP-9876 follows from the large rigid tree. -/
theorem op9876 : Curated100Frontier9876 :=
  ⟨X, inferInstance, has_completelyNormal, has_rigid, no_small_cardinality⟩

/-- TBE-OP-10039 follows from the large rigid tree. -/
theorem op10039 : Curated100Frontier10039 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_rigid, no_small_cardinality⟩

/-- TBE-OP-10121 follows from the large rigid tree. -/
theorem op10121 : Curated100Frontier10121 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_weightAtMostC⟩

/-- TBE-OP-10132 follows from the large rigid tree. -/
theorem op10132 : Curated100Frontier10132 :=
  ⟨X, inferInstance, has_fullyNormal, has_submetrizable, no_tight⟩

/-- TBE-OP-10361 follows from the large rigid tree. -/
theorem op10361 : Curated100Frontier10361 :=
  ⟨X, inferInstance, has_rigid, no_baire, no_small_cardinality⟩

/-- TBE-OP-10634 follows from the large rigid tree. -/
theorem op10634 : Curated100Frontier10634 :=
  ⟨X, inferInstance, has_hereditarilyParacompact, has_submetrizable, no_tight⟩

/-- TBE-OP-11084 follows from the large rigid tree. -/
theorem op11084 : Curated100Frontier11084 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_perfectlyNormal, no_tight⟩

/-- TBE-OP-11141 follows from the large rigid tree. -/
theorem op11141 : Curated100Frontier11141 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_rigid, no_ccc⟩

/-- TBE-OP-11146 follows from the large rigid tree. -/
theorem op11146 : Curated100Frontier11146 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, no_tight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697.Giant

end
end _Consolidated_001

-- Source: TbeOp6698/Component.lean
section _Consolidated_002

/-!
# Further properties of the component through a vertex of the rigid CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component

open FrontierMined RigidCW NonseparableRigidCW

private theorem no_secondCountable : ¬(SecondCountableTopology RootComponent) := by
  intro h
  apply cellData.component_not_firstCountable root
  exact inferInstance

private theorem has_t0 : T0Space RootComponent := by
  have := (cellData.component_rigid root)
  exact rigid_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum RootComponent) := by
  intro h
  have := has_t0
  apply not_mk_rootComponent_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace RootComponent) := by
  intro h
  apply cellData.component_not_separable root
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace RootComponent) := by
  intro h
  apply cellData.component_not_lindelof root
  exact inferInstance

/-- TBE-OP-8561 follows from the component through a vertex of the rigid CW complex. -/
theorem op8561 : Curated100Frontier8561 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_secondCountable⟩

/-- TBE-OP-8787 follows from the component through a vertex of the rigid CW complex. -/
theorem op8787 : Curated100Frontier8787 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_cw root), no_weightAtMostC⟩

/-- TBE-OP-9374 follows from the component through a vertex of the rigid CW complex. -/
theorem op9374 : Curated100Frontier9374 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_cw root), not_mk_rootComponent_le⟩

/-- TBE-OP-9641 follows from the component through a vertex of the rigid CW complex. -/
theorem op9641 : Curated100Frontier9641 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_firstCountable root)⟩

/-- TBE-OP-9899 follows from the component through a vertex of the rigid CW complex. -/
theorem op9899 : Curated100Frontier9899 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_hereditarilySeparable⟩

/-- TBE-OP-10064 follows from the component through a vertex of the rigid CW complex. -/
theorem op10064 : Curated100Frontier10064 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_hereditarilyLindelof⟩

/-- TBE-OP-10196 follows from the component through a vertex of the rigid CW complex. -/
theorem op10196 : Curated100Frontier10196 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_ccc root)⟩

/-- TBE-OP-10282 follows from the component through a vertex of the rigid CW complex. -/
theorem op10282 : Curated100Frontier10282 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_separable root)⟩

/-- TBE-OP-10552 follows from the component through a vertex of the rigid CW complex. -/
theorem op10552 : Curated100Frontier10552 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root), not_mk_rootComponent_le⟩

/-- TBE-OP-10554 follows from the component through a vertex of the rigid CW complex. -/
theorem op10554 : Curated100Frontier10554 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_lindelof root)⟩

/-- TBE-OP-10655 follows from the component through a vertex of the rigid CW complex. -/
theorem op10655 : Curated100Frontier10655 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_weightAtMostC⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component

end
end _Consolidated_002

-- Source: TbeOp6724/Psi.lean
section _Consolidated_003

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
end _Consolidated_003

-- Source: Wallace/Bridge.lean
section _Consolidated_004

/-!
# The Fraga–Rodrigues topology as an ordered limit topology

Fraga and Rodrigues (arXiv:2608.17317, preprint) build in ZFC a Hausdorff group topology on the
free abelian group `ContinuumIndex →₀ ℤ`, where `ContinuumIndex` is the initial ordinal of `𝔠`
viewed as a well-ordered type. In their Section 5 every injective sequence `s_α` receives a
coordinate `ι(α)` lying strictly above all coordinates occurring in `s_α`, and in Section 8 a
subsequence of `s_α` converges along a free ultrafilter to the basis vector `e_ι(α)`. The ported
interface `SeparationPackage` records the limits but not the support bound; here we recover the
support bound from the concrete construction (`TriangularPreprocess.codedSequence_supportedBelow`)
and package everything as an `OrderedLimitTopology`.

## Main results

* `continuumOrderedLimitTopology`: the ordered limit topology on `ContinuumIndex →₀ ℤ`.
* `exists_lt_iic_countable`: an order fact about the index type used by the catalogue wrappers.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Cardinal

namespace TopologyByExample.Wallace

open TriangularPreprocess

/-- The Fraga–Rodrigues topology on `ContinuumIndex →₀ ℤ`, with its ordered limits. -/
noncomputable def continuumOrderedLimitTopology : OrderedLimitTopology ContinuumIndex where
  topology := continuumFullSeparationPackage.initialTopology
  isTopologicalAddGroup := continuumFullSeparationPackage.initial_isTopologicalAddGroup
  t2Space := continuumFullSeparationPackage.initial_t2Space
  limit := by
    intro s hs
    let C := continuumFullSeparationPackage
    let c : C.Code := C.codeEquiv.symm ⟨s, hs⟩
    have hcoded : (C.codeEquiv c).val = s :=
      congrArg Subtype.val (C.codeEquiv.apply_symm_apply ⟨s, hs⟩)
    refine ⟨C.subsequence c, C.ultrafilter c, C.codeIndex c, C.subsequence_strictMono c,
      C.ultrafilter_free c, ?_, ?_⟩
    · rw [← hcoded]
      exact C.prepared_tendsto_basis c
    · intro n j hj
      rw [← hcoded] at hj
      exact codedSequence_supportedBelow c n j hj
  eventually_eq := continuumFullSeparationPackage.initial_onlyEventuallyConstantConvergentSequences

/-- The index type has two elements `j < i₀` with only countably many elements below `i₀`:
take the least element and the least element above it. -/
theorem exists_lt_iic_countable :
    ∃ j i₀ : ContinuumIndex, j < i₀ ∧ (Set.Iic i₀).Countable := by
  have := continuumIndex_infinite
  obtain ⟨j, hj⟩ : ∃ j : ContinuumIndex, ∀ x, j ≤ x :=
    ⟨wellFounded_lt.min Set.univ Set.univ_nonempty,
      fun x => not_lt.mp (wellFounded_lt.not_lt_min _ (Set.mem_univ x))⟩
  have hne : {x : ContinuumIndex | j < x}.Nonempty := by
    obtain ⟨x, hx⟩ := exists_ne j
    exact ⟨x, lt_of_le_of_ne (hj x) (Ne.symm hx)⟩
  obtain ⟨i₀, hi₀, hmin⟩ : ∃ i₀ : ContinuumIndex, j < i₀ ∧ ∀ x, j < x → ¬ x < i₀ :=
    ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne,
      fun x hx => wellFounded_lt.not_lt_min _ hx⟩
  refine ⟨j, i₀, hi₀, (Set.toFinite ({j, i₀} : Set ContinuumIndex)).countable.mono ?_⟩
  intro x hx
  rcases (Set.mem_Iic.mp hx).lt_or_eq with hlt | heq
  · left
    by_contra hxj
    exact hmin x (lt_of_le_of_ne (hj x) (Ne.symm hxj)) hlt
  · right
    exact heq

end TopologyByExample.Wallace

end
end _Consolidated_004

-- Source: AlexManifolds.lean
section _Consolidated_005

/-!
# Six Alexandroff manifold questions of Todorov and Valov

For both property C and weak infinite-dimensionality, every closed partition
of a compact Hausdorff space admits an ω-map into the class for every open
cover ω. Thus only spaces with at most one point can be Alexandroff manifolds
for these classes. This rules out compact Hausdorff examples in the C and WID
cases of Question 2.6.

The opposite faces of the Hilbert cube witness strong infinite-dimensionality.
We translate the formulation using closed partitions into the equivalent one
using disjoint open sets. The binary-cover test then rules out property C.
This gives a homogeneous counterexample to Question 2.4 and also rules out
nondegenerate subspaces as in Question 2.8.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AlexManifolds

/-- Pass from open separators to the closed partitions used for Polish spaces. -/
theorem weaklyInfiniteDimensionalSpace {X : Type} [TopologicalSpace X]
    (hw : IsWeaklyInfiniteDimensional X) : WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B hab
  obtain ⟨U, V, huv, he⟩ := hw A B hab
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ?_, he⟩
  obtain ⟨hu, hv, hd, ha, hb⟩ := huv n
  exact ⟨(hu.union hv).isClosed_compl, U n, V n, hu, hv, hd, ha, hb, (compl_compl _).symm⟩

/-- The Hilbert cube is a homogeneous metric continuum outside both classes. -/
theorem hilbertCube :
    IsMetricContinuum (ℕ → unitInterval) ∧ IsHomogeneousSpace (ℕ → unitInterval) ∧
    ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) ∧
    ¬ QagtPartQ1.IsCSpace (ℕ → unitInterval) := by
  have h : ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) := fun hw ↦
    PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube (weaklyInfiniteDimensionalSpace hw)
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    PolishSpaces.hilbertCube_homogeneous.out, h, fun hc ↦ h (CoverTests.weak_of_propertyC hc)⟩

open QagtPartQ1

/-- Compact Euclidean subspaces have property C, so they suffice as targets. -/
theorem subsingleton_c {X : Type} [TopologicalSpace X]
    (h : IsAlexandroffManifoldFor (fun Y t ↦ @IsCSpace Y t) X) : Subsingleton X :=
  AlexMap.subsingleton_of_alexandroff h fun _ _ Y _ ↦ AlexFinite.propertyC Y

/-- The same targets are also weakly infinite-dimensional. -/
theorem subsingleton_wid {X : Type} [TopologicalSpace X]
    (h : IsAlexandroffManifoldFor (fun Y t ↦ @IsWeaklyInfiniteDimensional Y t) X) :
    Subsingleton X :=
  AlexMap.subsingleton_of_alexandroff h fun _ _ Y _ ↦
    CoverTests.weak_of_propertyC (AlexFinite.propertyC Y)

/-- TBE-OP-2938, Question 2.4 for weak infinite-dimensionality. -/
theorem not_2938 : ¬ TodorovValovHomogeneousMetricContinuumIsAlexandroffWidManifold := by
  intro h
  obtain ⟨hm, hh, hw, _⟩ := hilbertCube
  exact not_subsingleton _ (subsingleton_wid (h _ hm hh hw))

/-- TBE-OP-3380, Question 2.4 for property C. -/
theorem not_3380 : ¬ TodorovValovHomogeneousMetricContinuumIsAlexandroffCManifold := by
  intro h
  obtain ⟨hm, hh, _, hc⟩ := hilbertCube
  exact not_subsingleton _ (subsingleton_c (h _ hm hh hc))

/-- TBE-OP-3657, Question 2.8 for property C, with nondegeneracy required. -/
theorem not_3657 : ¬ TodorovValovNonCMetricCompactumContainsAlexandroffCManifold := by
  intro h
  obtain ⟨M, _, hm, ha⟩ := h _ inferInstance inferInstance hilbertCube.2.2.2
  exact not_subsingleton ↥M (subsingleton_c ha)

/-- TBE-OP-3658, Question 2.8 for weak infinite-dimensionality, with nondegeneracy required. -/
theorem not_3658 : ¬ TodorovValovSidMetricCompactumContainsAlexandroffWidManifold := by
  intro h
  obtain ⟨M, _, hm, ha⟩ := h _ inferInstance inferInstance hilbertCube.2.2.1
  exact not_subsingleton ↥M (subsingleton_wid ha)

/-- TBE-OP-4498, Question 2.6 for property C. -/
theorem not_4498 : ¬ TodorovValovAlexandroffCManifoldNotMazurkiewicz := by
  rintro ⟨X, t, hc, hm, ha, hn⟩
  have := subsingleton_c ha
  exact hn (AlexMap.mazurkiewicz_of_subsingleton _)

/-- TBE-OP-4499, Question 2.6 for weak infinite-dimensionality. -/
theorem not_4499 : ¬ TodorovValovAlexandroffWidManifoldNotMazurkiewicz := by
  rintro ⟨X, t, hc, hm, ha, hn⟩
  have := subsingleton_wid ha
  exact hn (AlexMap.mazurkiewicz_of_subsingleton _)

end TopologyByExample.OpenProblems.Solutions.AlexManifolds

end
end _Consolidated_005

-- Source: WeakDimension/Graphs.lean
section _Consolidated_006

/-!
# Coloring the intersection graphs of a cofinal sequence of covers

Fix a sequence of finite open covers such that every open cover is refined by
some term. Retain only the finite intersection graph of each term and the
containments of individual members between terms.

Choose a sequence of terms, allowing repetitions. Label each member of each
chosen term. One succeeds if there is a single finite graph in the original
sequence whose vertices can be assigned containing members of the chosen terms,
subject to a rule for each edge. When the two assigned members belong to the
same row, they must have the same label.

Testing all binary labelings detects weak infinite-dimensionality. Testing the
injective labelings detects property C. Both tests use the same graph data.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type}

variable {m : ℕ → ℕ} {B : ∀ k, Fin (m k) → Set X}

/-- A sequence of open covers cofinal under refinement. -/
def Cofinal (B : ∀ k, Fin (m k) → Set X) : Prop :=
  Covers B ∧ ∀ W : Set (Set X), (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
    ∃ k, ∀ i, ∃ w ∈ W, B k i ⊆ w

/-- A sequence of finite covers by balls of radii tending to zero suffices. -/
theorem exists_cofinal (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] : ∃ (m : ℕ → ℕ) (B : ∀ k, Fin (m k) → Set X), Cofinal B := by
  let := TopologicalSpace.metrizableSpaceMetric X
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have aux (n : ℕ) : ∃ (m : ℕ) (c : Fin m → X), ∀ x, ∃ i, x ∈ Metric.ball (c i) (r n) := by
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ Metric.ball x (r n))
      (fun _ ↦ Metric.isOpen_ball) (fun x _ ↦ mem_iUnion.mpr
        ⟨x, Metric.mem_ball_self (by unfold r; positivity)⟩)
    refine ⟨s.card, fun i ↦ (s.equivFin.symm i).val, fun x ↦ ?_⟩
    obtain ⟨c, hc, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨s.equivFin ⟨c, hc⟩, by simpa using hx⟩
  choose m c hc using aux
  refine ⟨m, fun n i ↦ Metric.ball (c n i) (r n),
    fun n ↦ ⟨fun _ ↦ Metric.isOpen_ball, hc n⟩, ?_⟩
  intro W ho hcov
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun w : W ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hcov.ge)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, fun i ↦ ?_⟩
  obtain ⟨w, hw⟩ := hl (c n i) (mem_univ _)
  exact ⟨w.val, w.property, (Metric.ball_subset_ball hn.le).trans hw⟩

/-- Discrete data of the cover sequence, with loops allowed. -/
structure Diagram (m : ℕ → ℕ) where
  /-- Intersection within one row. -/
  meet : ∀ k, Fin (m k) → Fin (m k) → Prop
  /-- Inclusion from one row to another. -/
  inside : ∀ k l, Fin (m k) → Fin (m l) → Prop

/-- Record the graphs and containments of a sequence of set families. -/
def diagram (B : ∀ k, Fin (m k) → Set X) : Diagram m where
  meet k i j := (B k i ∩ B k j).Nonempty
  inside k l i j := B k i ⊆ B l j

/-- Assign each vertex of one graph to a containing target.
On edges assigned to the same row the labels must agree. -/
def Diagram.Fits (D : Diagram m) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L) : Prop :=
  ∃ (k : ℕ) (f : Fin (m k) → Σ n, Fin (m (d n))),
    (∀ i, D.inside k (d (f i).1) i (f i).2) ∧
    ∀ i j, D.meet k i j → (f i).1 = (f j).1 →
      label (f i).1 (f i).2 = label (f j).1 (f j).2

/-- Each chosen row is split into two groups. -/
def Diagram.Binary (D : Diagram m) : Prop :=
  ∀ (d : ℕ → ℕ) (label : ∀ n, Fin (m (d n)) → Bool), D.Fits d label

/-- Each member of each chosen row has its own label in that row. -/
def Diagram.Full (D : Diagram m) : Prop :=
  ∀ d : ℕ → ℕ, D.Fits d (fun _ i ↦ i.val)

private theorem fits_of_selects (hb : Cofinal B) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L)
    (h : Selects (fun n l ↦ ⋃ i, ⋃ _ : label n i = l, B (d n) i)) :
    (diagram B).Fits d label := by
  obtain ⟨V, N, hv, hd, hc⟩ := h
  let W (p : Σ n, Fin (m (d n))) := B (d p.1) p.2 ∩ V p.1 (label p.1 p.2)
  have hopen : ∀ w ∈ range W, IsOpen w := by
    rintro _ ⟨p, rfl⟩
    exact ((hb.1 _).1 _).inter (hv _ _).1
  have hcov : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, _, l, hxl⟩ := hc x
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp ((hv n l).2 hxl)
    exact mem_sUnion.mpr ⟨_, mem_range_self (f := W) ⟨n, i⟩, hi, hxl⟩
  obtain ⟨k, hk⟩ := hb.2 _ hopen hcov
  have aux (i : Fin (m k)) : ∃ p, B k i ⊆ W p := by
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hk i
    exact ⟨p, hp⟩
  choose f hf using aux
  refine ⟨k, f, fun i ↦ (hf i).trans inter_subset_left, ?_⟩
  rintro i j ⟨x, hxi, hxj⟩ hij
  have hi := (hf i hxi).2
  have hj := (hf j hxj).2
  by_contra hn
  exact Set.disjoint_left.mp (hd (f i).1 hn) hi
    (show x ∈ V (f i).1 (label (f j).1 (f j).2) by rw [hij]; exact hj)

private theorem grouped_covers (hb : Cofinal B) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L) :
    Covers (fun n l ↦ ⋃ i, ⋃ _ : label n i = l, B (d n) i) := by
  refine fun n ↦ ⟨fun _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (hb.1 _).1 i, ?_⟩
  intro x
  obtain ⟨i, hi⟩ := (hb.1 (d n)).2 x
  exact ⟨label n i, mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩

private theorem cofinal_refines (hb : Cofinal B) {U : ∀ n, ι n → Set X} (hu : Covers U) :
    ∃ (d : ℕ → ℕ) (g : ∀ n, Fin (m (d n)) → ι n), ∀ n i, B (d n) i ⊆ U n (g n i) := by
  have aux (n : ℕ) : ∃ k, ∀ i, ∃ j, B k i ⊆ U n j := by
    obtain ⟨k, hk⟩ := hb.2 (range (U n))
      (by rintro _ ⟨j, rfl⟩; exact (hu n).1 j) (by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨i, hi⟩ := (hu n).2 x
        exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩)
    refine ⟨k, fun i ↦ ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hk i
    exact ⟨j, hj⟩
  choose d g hg using aux
  exact ⟨d, g, hg⟩

private theorem selects_of_fits {L : Type} (hb : Cofinal B) {U : ∀ n, ι n → Set X}
    (d : ℕ → ℕ) (g : ∀ n, Fin (m (d n)) → ι n) (hg : ∀ n i, B (d n) i ⊆ U n (g n i))
    (label : ∀ n, Fin (m (d n)) → L)
    (hlabel : ∀ n i j, label n i = label n j → g n i = g n j)
    (h : (diagram B).Fits d label) : Selects U := by
  obtain ⟨k, f, hf, hadj⟩ := h
  let code (i : Fin (m k)) : Σ n, ι n := ⟨(f i).1, g (f i).1 (f i).2⟩
  let V (n : ℕ) (a : ι n) := ⋃ i, ⋃ _ : code i = ⟨n, a⟩, B k i
  have agree (i j : Fin (m k)) (hij : (B k i ∩ B k j).Nonempty)
      (he : (f i).1 = (f j).1) : code i = code j := by
    have hl := hadj i j hij he
    unfold code
    cases hi : f i with
    | mk ni ai =>
      cases hj : f j with
      | mk nj aj =>
        rw [hi, hj] at he hl
        change ni = nj at he
        subst nj
        exact congrArg (Sigma.mk ni) (hlabel ni ai aj hl)
  obtain ⟨b, hbound⟩ := (finite_range (fun i ↦ (f i).1)).bddAbove
  refine ⟨V, b + 1, fun n a ↦ ⟨isOpen_iUnion fun i ↦
    isOpen_iUnion fun _ ↦ (hb.1 k).1 i, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, he, hxi⟩ := mem_iUnion₂.mp hx
    have hci : x ∈ U (code i).1 (code i).2 := hg _ _ (hf i hxi)
    rw [he] at hci
    exact hci
  · intro n a b hab
    apply Set.disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxa
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hxb
    have he : (code i).1 = (code j).1 := by rw [hi, hj]
    have hc := hi.symm.trans ((agree i j ⟨x, hxi, hxj⟩ he).trans hj)
    exact hab (eq_of_heq (Sigma.mk.inj hc).2)
  · intro x
    obtain ⟨i, hi⟩ := (hb.1 k).2 x
    exact ⟨(f i).1, Nat.lt_succ_of_le (hbound (mem_range_self i)), (code i).2,
      mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩

/-- Binary labeling of cofinal covers suffices to test weak infinite-dimensionality. -/
theorem weak_iff_binary [CompactSpace X] [NormalSpace X] (hb : Cofinal B) :
    IsWeaklyInfiniteDimensional X ↔ (diagram B).Binary := by
  rw [weak_iff_binaryTest]
  constructor
  · exact fun h d label ↦ fits_of_selects hb d label (h _ (grouped_covers hb d label))
  · intro h U hu
    obtain ⟨d, g, hg⟩ := cofinal_refines hb hu
    exact selects_of_fits hb d g hg g (fun _ _ _ e ↦ e) (h d g)

/-- Testing the ungrouped sequence of covers suffices for property C. -/
theorem propertyC_iff_full [CompactSpace X] (hb : Cofinal B) :
    IsCSpace X ↔ (diagram B).Full := by
  constructor
  · intro h d
    exact fits_of_selects hb d (fun _ i ↦ i.val)
      (selects_of_propertyC h (grouped_covers hb d _))
  · intro h
    apply propertyC_iff_finiteTest.mpr
    intro t U hu
    obtain ⟨d, g, hg⟩ := cofinal_refines hb hu
    exact selects_of_fits hb d g hg (fun _ i ↦ i.val)
      (fun n _ _ e ↦ congrArg (g n) (Fin.ext e)) (h d)

/-- Passing a labeling test transfers across a change of graphs if the new row
projects to an old row, preserving edges and the allowed targets. -/
theorem Diagram.Fits.transfer {D E : Diagram m} {L : Type} {d : ℕ → ℕ}
    {label : ∀ n, Fin (m (d n)) → L} (h : D.Fits d label)
    (tr : ∀ k, ∃ (l : ℕ) (p : Fin (m l) → Fin (m k)),
      (∀ i j, E.meet l i j → D.meet k (p i) (p j)) ∧
      ∀ i n j, D.inside k n (p i) j → E.inside l n i j) :
    E.Fits d label := by
  obtain ⟨k, f, hf, hadj⟩ := h
  obtain ⟨l, p, hp, hsub⟩ := tr k
  exact ⟨l, f ∘ p, fun i ↦ hsub i _ _ (hf (p i)),
    fun i j hij ↦ hadj (p i) (p j) (hp i j hij)⟩

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_006

-- Source: DomainFactors.lean
section _Consolidated_007

/-!
# Fixed point products with a dense point in the second factor

Adjoin a point specializing to all old points in a space whose strict
specialization order admits a rank in the natural numbers. Iteration from the
new point has to stabilize. In a product with the real projective plane, the
first coordinate descends to the plane and the fixed point on the plane
leaves a fiber invariant.

Use the natural numbers with the upper topology for the failures of monotone
convergence, well-filteredness and sobriety.
Use the two-level noncoherent Alexandrov space for failure of coherence.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DomainFactors

open TopologyByExample.FixedPointProducts FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem fixed_extension (rank : Y → ℕ)
    (h : ∀ a b, SpecLE a b → rank b ≤ rank a → a = b) :
    FixedPointProperty (ClosedExtension Y) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let s : Y → ClosedExtension Y := ClosedExtension.some
  let t : ClosedExtension Y := ClosedExtension.point
  have step (a : Y) (ha : s a ⤳ f (s a)) :
      ∃ b : Y, f (s a) = s b ∧ s b ⤳ f (s b) ∧ SpecLE b a := by
    cases he : f (s a) with
    | point => exact (ClosedExtension.not_some_specializes_point a (he ▸ ha)).elim
    | coe b =>
      have hb := ha
      rw [he] at hb
      have he' := hb.map hf
      rw [he] at he'
      exact ⟨b, rfl, he', specLE_iff_specializes.mpr
        (ClosedExtension.isEmbedding_some.isInducing.specializes_iff.mp hb)⟩
  cases he : f t with
  | point => exact ⟨t, he⟩
  | coe x =>
    have hp : ∃ n : ℕ, ∃ a, rank a = n ∧ s a ⤳ f (s a) := by
      have hs := (ClosedExtension.point_specializes (s x)).map hf
      change f t ⤳ f (s x) at hs
      rw [he] at hs
      exact ⟨rank x, x, rfl, hs⟩
    obtain ⟨a, ha, hstep⟩ := Nat.find_spec hp
    obtain ⟨b, hb, hb', hba⟩ := step a hstep
    have hab : rank a ≤ rank b := ha.trans_le (Nat.find_min' hp ⟨b, rfl, hb'⟩)
    exact ⟨s a, hb.trans (congrArg s (h b a hba hab))⟩

private theorem fixed_prod [T1Space X] (hx : FixedPointProperty X)
    (hy : FixedPointProperty (ClosedExtension Y)) :
    FixedPointProperty (X × ClosedExtension Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx'⟩ := hx.out (fun x ↦ (f (x, ClosedExtension.point)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨y, hy'⟩ := hy.out (fun y ↦ (f (x, y)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have he := (ClosedExtension.point_specializes y).map
    (hf.fst.comp (continuous_const (y := x) |>.prodMk continuous_id))
  exact ⟨(x, y), Prod.ext (he.eq.symm.trans hx') hy'⟩

private abbrev N := RealProjectivePlane × ClosedExtension NatUpperSpace
private abbrev K := RealProjectivePlane × ClosedExtension NonCoherentAlexandrovSpace

private theorem n_fixed : FixedPointProperty N := by
  have := RealProjectivePlane.t2Space
  apply fixed_prod PolishSpaces.realProjectivePlane_fixedPointProperty
  apply fixed_extension NatUpperSpace.val
  intro a b h h'
  exact NatUpperSpace.ext (le_antisymm (NatUpperSpace.specLE_iff.mp h) h')

private theorem k_fixed : FixedPointProperty K := by
  have := RealProjectivePlane.t2Space
  apply fixed_prod PolishSpaces.realProjectivePlane_fixedPointProperty
  apply fixed_extension (fun x ↦ if x.val.isLeft then 0 else 1)
  intro a b h h'
  rcases NonCoherentAlexandrovSpace.specLE_iff.mp h with h | ⟨ha, hb⟩
  · exact h
  have hn : ¬b.val.isLeft := by
    cases hval : b.val <;> simp_all
  simp [hn, ha] at h'

private theorem n_not_d : ¬DSpace N := by
  have := RealProjectivePlane.nonempty
  exact fun h ↦ NatUpperSpace.not_dSpace (ClosedExtension.dSpace_iff.mp (dSpace_prod_iff.mp h).2)

private theorem n_not_filtered : ¬WellFilteredSpace N := by
  have := RealProjectivePlane.nonempty
  exact fun _ ↦ NatUpperSpace.not_wellFilteredSpace (ClosedExtension.wellFilteredSpace_iff.mp
    (wellFilteredSpace_of_prod_right (X := RealProjectivePlane)))

private theorem n_not_sober : ¬SoberSpace N :=
  fun _ ↦ n_not_filtered wellFilteredSpace_of_soberSpace

private theorem k_not_coherent : ¬CoherentSpace K := by
  have := RealProjectivePlane.nonempty
  exact fun _ ↦ NonCoherentAlexandrovSpace.not_coherentSpace
    (ClosedExtension.coherentSpace_iff.mp (coherentSpace_of_prod_right (X := RealProjectivePlane)))


public section

/-- TBE-OP-8360. Fixed-point property, not torsion-free fundamental group, not well-filtered. -/
theorem op8360 : Curated100Frontier8360 := by
  exact ⟨N, inferInstance, n_fixed,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup,
    n_not_filtered⟩

/-- TBE-OP-8364. Fixed-point property, not aspherical, not well-filtered. -/
theorem op8364 : Curated100Frontier8364 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_filtered⟩

/-- TBE-OP-8387. Fixed-point property, not sober, not torsion-free fundamental group. -/
theorem op8387 : Curated100Frontier8387 := by
  exact ⟨N, inferInstance, n_fixed,
    n_not_sober,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-8392. Fixed-point property, not aspherical, not sober. -/
theorem op8392 : Curated100Frontier8392 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_sober⟩

/-- TBE-OP-8518. Fixed-point property, not aspherical, not $d$-space. -/
theorem op8518 : Curated100Frontier8518 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_d⟩

/-- TBE-OP-8524. Fixed-point property, not $d$-space, not torsion-free fundamental group. -/
theorem op8524 : Curated100Frontier8524 := by
  exact ⟨N, inferInstance, n_fixed,
    n_not_d,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-8729. Fixed-point property, not aspherical, not coherent. -/
theorem op8729 : Curated100Frontier8729 := by
  exact ⟨K, inferInstance, k_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    k_not_coherent⟩

/-- TBE-OP-8731. Fixed-point property, not coherent, not torsion-free fundamental group. -/
theorem op8731 : Curated100Frontier8731 := by
  exact ⟨K, inferInstance, k_fixed,
    k_not_coherent,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

end

end TopologyByExample.OpenProblems.Solutions.DomainFactors

end _Consolidated_007

-- Source: SineColumn.lean
section _Consolidated_008

/-!
# A meagre anticompact fixed point space without pseudocompactness

Start with the noncompact chain of closed topologist's sine curves. The
column refinement preserves its fixed point property. An unbounded continuous
real function on the original space stays continuous in the refinement.
Products with the real projective plane supply the homotopy obstructions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SineColumn

open TopologyByExample.FixedPointProducts ColumnRefinement FrontierMined
open Spaces.TopologistsSineCurveChain

private structure Profile (X : Type) [TopologicalSpace X] : Prop where
  nonempty : Nonempty X
  fixed : FixedPointProperty X
  anti : AnticompactSpace X
  submetric : SubmetrizableSpace X
  nonpseudo : ¬PseudocompactSpace X
  semi : ¬SemiregularSpace X
  countMeta : ¬CountablyMetacompactSpace X
  meagre : IsMeagre (univ : Set X)

private theorem example_space : ∃ (X : Type) (_ : TopologicalSpace X), Profile X := by
  have := fixedPoint
  have := separableSpace
  have : Nontrivial Space := by
    by_contra h
    have := not_nontrivial_iff_subsingleton.mp h
    exact not_compact inferInstance
  have : PreconnectedSpace Space := PolishSpaces.fixedPointProperty_preconnected
  have : ConnectedSpace Space := { toNonempty := inferInstance }
  have hn : ¬PseudocompactSpace Space := by
    intro _
    have : CountablyCompactSpace Space :=
      countablyCompactSpace_of_limitPointCompact
        limitPointCompact_of_normalSpace_of_pseudocompactSpace
    exact not_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace
  obtain ⟨R, hr, hd⟩ := exists_countable_dense Space
  obtain ⟨p, -⟩ := Frame.exists_frame hr hd
  refine ⟨Space, p.topology, @Profile.mk Space p.topology inferInstance p.fixedPointProperty
    p.anticompact p.submetrizableSpace ?_ p.not_semiregular p.not_countablyMetacompact p.meagre⟩
  intro hp
  exact hn (@PseudocompactSpace.of_surjective Space Space p.topology _ hp id
    (continuous_id_of_le p.finer) Function.surjective_id)

private theorem product_space : ∃ (X : Type) (_ : TopologicalSpace X),
    FixedPointProperty X ∧ ¬PseudocompactSpace X ∧
    ¬TorsionFreeFundamentalGroupSpace X ∧ ¬AsphericalSpace X := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.nonempty
  have := h.submetric
  have := h.anti
  have := RealProjectivePlane.nonempty
  have := RealProjectivePlane.pathPreconnectedSpace
  refine ⟨RealProjectivePlane × X, inferInstance,
    fixedPoint_prod PolishSpaces.realProjectivePlane_fixedPointProperty h.fixed, ?_,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical⟩
  exact fun _ ↦ h.nonpseudo (pseudocompactSpace_of_prod_right (X := RealProjectivePlane))

public section

/-- TBE-OP-8753. Fixed-point property, neither Baire nor pseudocompact. -/
theorem op8753 : Curated100Frontier8753 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.nonempty
  exact ⟨X, t, h.fixed, fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre,
    h.nonpseudo⟩

/-- TBE-OP-9330. A meagre fixed-point space without pseudocompactness. -/
theorem op9330 : Curated100Frontier9330 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.nonpseudo, not_not_intro h.meagre⟩

/-- TBE-OP-9752. A sequentially discrete fixed-point space without pseudocompactness. -/
theorem op9752 : Curated100Frontier9752 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.submetric
  have := h.anti
  exact ⟨X, t, h.fixed, AnticompactSpace.sequentiallyDiscreteSpace, h.nonpseudo⟩

/-- TBE-OP-10223. The fundamental group can have torsion in this class. -/
theorem op10223 : Curated100Frontier10223 := by
  obtain ⟨X, t, hf, hn, ht, -⟩ := product_space
  exact ⟨X, t, hf, hn, ht⟩

/-- TBE-OP-10232. Asphericity can also fail. -/
theorem op10232 : Curated100Frontier10232 := by
  obtain ⟨X, t, hf, hn, -, ha⟩ := product_space
  exact ⟨X, t, hf, ha, hn⟩

/-- TBE-OP-10545. An anticompact fixed-point space without pseudocompactness. -/
theorem op10545 : Curated100Frontier10545 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.anti, h.fixed, h.nonpseudo⟩

/-- TBE-OP-10591. The same example fails metacompactness. -/
theorem op10591 : Curated100Frontier10591 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.nonpseudo⟩

/-- TBE-OP-10636. The same example fails countable paracompactness. -/
theorem op10636 : Curated100Frontier10636 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.nonpseudo⟩

/-- TBE-OP-10673. Nontrivial convergent sequences are absent. -/
theorem op10673 : Curated100Frontier10673 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.anti
  exact ⟨X, t, h.fixed, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.nonpseudo⟩

/-- TBE-OP-10705. The same example fails countable metacompactness. -/
theorem op10705 : Curated100Frontier10705 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.countMeta, h.nonpseudo⟩

/-- TBE-OP-10993. The same example fails normality. -/
theorem op10993 : Curated100Frontier10993 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.submetric
  exact ⟨X, t, h.fixed, fun _ ↦ h.semi inferInstance, h.nonpseudo⟩

/-- TBE-OP-10994. The same example fails semiregularity. -/
theorem op10994 : Curated100Frontier10994 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.nonpseudo, h.semi⟩

end

end TopologyByExample.OpenProblems.Solutions.SineColumn

end _Consolidated_008

-- Source: TbeOp2326.lean
section _Consolidated_009

/-!
# Noncosmic σ-compact images of pointwise function spaces

These examples answer Problems 4.11–4.13 and 4.15 of V. V. Tkachuk, *Condensations of
Cₚ(X) onto σ-compact spaces*, Applied General Topology 10 (2009), 39–48, p. 47.
The Eberlein, Corson and perfectly normal cases are also Problems 71–73 on p. 36 of
his survey *Sixteen years of Cₚ-theory*.

For an uncountable discrete set, the differences from the value at infinity on its one-point
compactification vanish cofinitely. On the double arrow, jumps across adjacent pairs have
the same property. In both cases, thresholding the differences gives a continuous map
onto the finite-support cube. This cube is σ-compact and has no countable network.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FiniteCoordinates

/-- The Eberlein compact case of Tkachuk's question. -/
theorem TbeOp2326.disproved : ¬ TkachukCpVol4.EberleinCpSigmaCompactImageCosmic := not_eberlein

/-- The Corson compact case of the same question. -/
theorem TbeOp2769.disproved : ¬ TkachukCpVol4.CorsonCpSigmaCompactImageCosmic := not_corson

/-- Even the Lindelöf Σ hypothesis on the domain function space is insufficient. -/
theorem TbeOp2317.disproved :
    ¬ TkachukCpOpenProblems.LindelofSigmaCpSurjectionOntoSigmaCompactIsCosmic := by
  let D := WithDiscreteTopology ℝ
  have : Uncountable D := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance
  obtain ⟨φ, hc, hs⟩ := fort_surjection D
  intro h
  exact no_network D (h (OnePoint D) (Y D) φ inferInstance
    (OnePointLindelofSigma.lindelofSigma_cp_onePoint D) inferInstance (sigmaCompact D) hc hs).2.2

/-- The perfectly normal compact case from the problem book. -/
theorem TbeOp1899.disproved :
    ¬ TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork :=
  not_perfect_countableNetwork

/-- The perfectly normal compact case from the survey. -/
theorem TbeOp3517.disproved : ¬ QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic :=
  not_perfect_cosmic

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_009

-- Source: OkunevImage/Surjection.lean
section _Consolidated_010

/-!
# A surjection between pointwise function spaces

Let K be the double arrow and let D be the underlying set of the unit interval given the
discrete topology. From a sequence in Cₚ(K), reserve two terms for the offset and the scale.
The remaining pairs of terms specify positive and negative finite profiles via their jumps
across the split points of K. Their geometric series give the two parts of any function
in Cₚ(A(D)) after subtracting its value at infinity and normalizing its range. Since
Cₚ(ℕ × K) is the full sequence space of Cₚ(K), this gives a continuous surjection.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.OkunevSeries

open FiniteCoordinates (Y)

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

private abbrev Params (D : Type) := ℝ × ℝ × (Bool → ℕ → Y D)

private def flatten (p : Params D) : CpSpace (_root_.OnePoint D) :=
  ⟨fun x ↦ p.1 + p.2.1 * (decode (p.2.2 true) x - decode (p.2.2 false) x),
    continuous_const.add (continuous_const.mul
      ((continuous_decode_right _).sub (continuous_decode_right _)))⟩

private theorem continuous_flatten : Continuous (flatten (D := D)) := by
  refine (continuous_pi fun x ↦ continuous_fst.add (continuous_snd.fst.mul (?_ : Continuous
    fun p : Params D ↦ decode (p.2.2 true) x - decode (p.2.2 false) x))).subtype_mk _
  exact ((continuous_decode_left x).comp ((continuous_apply true).comp continuous_snd.snd)).sub
    ((continuous_decode_left x).comp ((continuous_apply false).comp continuous_snd.snd))

private theorem surjective_flatten : Surjective (flatten (D := D)) := by
  classical
  intro f
  let a := f.val ∞
  let g (x : _root_.OnePoint D) : ℝ := f.val x - a
  have hc : Continuous g := f.property.sub continuous_const
  obtain ⟨m, hm⟩ := (isCompact_range hc.abs).bddAbove
  let M := max m 1
  have hM : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right ..)
  have hm' (x) : |g x / M| ≤ 1 := by
    rw [abs_div, abs_of_pos hM, div_le_one hM]
    exact (hm (mem_range_self x)).trans (le_max_left ..)
  let h (d : D) := g d / M
  have ht : Tendsto h cofinite (𝓝 0) := by
    have hh := ((continuous_iff_from_discrete g).mp hc).div_const M
    simpa [g, a, h] using hh
  have hp (d) : max (h d) 0 ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_right .., max_le ((le_abs_self _).trans (hm' _)) zero_le_one⟩
  have hn (d) : max (-h d) 0 ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_right .., max_le ((neg_le_abs _).trans (hm' _)) zero_le_one⟩
  obtain ⟨v, hv⟩ := encode (fun d ↦ max (h d) 0) hp
    (by simpa using ht.max (tendsto_const_nhds (x := (0 : ℝ))))
  obtain ⟨w, hw⟩ := encode (fun d ↦ max (-h d) 0) hn
    (by simpa using ht.neg.max (tendsto_const_nhds (x := (0 : ℝ))))
  refine ⟨(a, M, fun b ↦ cond b v w), Subtype.ext (funext fun x ↦ ?_)⟩
  induction x using OnePoint.rec with
  | infty => simp [flatten, a]
  | coe d =>
    change a + M * (decode v d - decode w d) = f.val d
    rw [hv, hw]
    have hh : max (h d) 0 - max (-h d) 0 = h d := by by_cases h0 : 0 ≤ h d <;> grind
    rw [hh]
    dsimp [h, g]
    field_simp
    ring

/-- The discrete label set of cardinality continuum. -/
abbrev Labels := WithDiscreteTopology unitInterval

/-- A real-valued function on a countable sum packs a scale, an offset and two sequences
of finite-support jump profiles. -/
theorem cp_surjection :
    ∃ φ : CpSpace (ℕ × DoubleArrow) → CpSpace (_root_.OnePoint Labels),
      Continuous φ ∧ Surjective φ := by
  classical
  let e := WithTopology.equiv unitInterval ⊥
  obtain ⟨J, hJ, hsJ⟩ := FiniteCoordinates.double_surjection
  let lift (v : Y unitInterval) : Y Labels := ⟨fun d ↦ v.val (e d),
    v.property.preimage e.injective.injOn⟩
  have hl : Continuous lift := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro d
    exact (continuous_apply (e d)).comp
      (continuous_subtypeVal (p := fun z : unitInterval → unitInterval ↦ {i | z i ≠ 0}.Finite))
  have hsl : Surjective lift := by
    intro v
    exact ⟨⟨fun d ↦ v.val (e.symm d), v.property.preimage e.symm.injective.injOn⟩,
      Subtype.ext (funext fun d ↦ by simp [lift])⟩
  let Φ := lift ∘ J
  have hΦ := hl.comp hJ
  have hsΦ := hsl.comp hsJ
  let K := DoubleArrow
  let T := Bool ⊕ (Bool × ℕ)
  let : Denumerable T := Denumerable.ofEncodableOfInfinite T
  let idx : T ≃ ℕ := Denumerable.eqv T
  let k₀ : K := ⊥
  let sec (i : T) (f : CpSpace (ℕ × K)) : CpSpace K :=
    ⟨fun k ↦ f.val (idx i, k), f.property.comp (continuous_const.prodMk continuous_id)⟩
  have hsec (i : T) : Continuous (sec i) := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro k
    exact (continuous_apply (idx i, k)).comp continuous_subtypeVal
  let P (f : CpSpace (ℕ × K)) : Params Labels :=
    (f.val (idx (.inl true), k₀), f.val (idx (.inl false), k₀),
      fun b n ↦ Φ (sec (.inr (b, n)) f))
  have hP : Continuous P := by
    exact ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (((continuous_apply _).comp continuous_subtypeVal).prodMk
        (continuous_pi fun b ↦ continuous_pi fun n ↦ hΦ.comp (hsec (.inr (b, n)))))
  have hsP : Surjective P := by
    rintro ⟨a, M, p⟩
    choose w hw using fun b n ↦ hsΦ (p b n)
    let F : T → CpSpace K := Sum.elim
      (fun b ↦ ⟨fun _ ↦ cond b a M, continuous_const⟩) (fun i ↦ w i.1 i.2)
    let f : CpSpace (ℕ × K) := ⟨fun x ↦ (F (idx.symm x.1)).val x.2,
      continuous_prod_of_discrete_left.mpr (fun j ↦ (F (idx.symm j)).property)⟩
    refine ⟨f, Prod.ext ?_ (Prod.ext ?_ ?_)⟩
    · simp [P, f, F, Sum.elim]
    · simp [P, f, F, Sum.elim]
    · funext b n
      apply (congrArg Φ ?_).trans (hw b n)
      exact Subtype.ext (funext fun k ↦ by simp [sec, f, F, Sum.elim])
  exact ⟨flatten ∘ P, continuous_flatten.comp hP, surjective_flatten.comp hsP⟩

end TopologyByExample.OpenProblems.Solutions.OkunevSeries

end
end _Consolidated_010

-- Source: CpIntervalPseudocompact/Main.lean
section _Consolidated_011

/-!
# Cofinally Polish and pseudocomplete `C_p(X, [0, 1])` is pseudocompact

For a Tychonoff space `X` we prove that each of the following makes `C(X, [0, 1])` `ω`-full in
`[0, 1]^X` (every function on a countable subset of `X` extends continuously), and hence makes
`C_p(X, [0, 1])` pseudocompact:

* `C_p(X, [0, 1])` has a dense cofinally Polish subspace (`omegaFull_of_dense_isCofinallyPolish`);
* `C_p(X, [0, 1])` is cofinally Polish (`omegaFull_of_isCofinallyPolish`);
* `C_p(X, [0, 1])` is pseudocomplete (`omegaFull_of_isPseudocomplete`).

These are implications of Theorem 4.3 of A. V. Osipov, *On properties close to Polish cofinality
in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint,
read in full. Osipov's proof cites results we did not read (V. V. Tkachuk, RACSAM 115 (2021),
Theorem 3.3, for the dense cofinally Polish case; T. Banakh and O. Hryniv, Visnyk Lviv. Univ.
(2018), T. Banakh and S. Gabriyelyan, Topology Appl. 272 (2020), and Lemma 3.1 of another paper
of Osipov, for the pseudocomplete case). The proof here does not use them; it is the agents' own,
borrowing from Osipov's proof of the pseudocomplete case the idea of wrapping `[0, 1]` around the
circle: for a countable `A ⊆ X`, the map `f ↦ (2π f(a))_{a ∈ A}` into the torus `𝕋^A` sends open
sets of the dense subspace to somewhere dense sets, and a back-and-forth construction
(`exists_eq_of_isPseudocomplete`) then shows that every point of `𝕋^A` is a difference of two
such images; composing with `θ ↦ (1 - cos θ) / 2` extends any function on `A`. The results are
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3 (CpUnitInterval IsCofinallyPolish)
open OpenProblems.TkachukCpOpenProblems (IsPseudocomplete)

/-- If a map `φ` from a nonempty regular pseudocomplete space to a metrizable topological group
is continuous, has dense range, and sends nonempty open sets to somewhere dense sets, then every
element `u` of the group satisfies `φ p = u + φ q` for some `p`, `q`. -/
theorem exists_eq_add_of_isPseudocomplete {P Y : Type*} [TopologicalSpace P] [RegularSpace P]
    [Nonempty P] [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y] [MetrizableSpace Y]
    (hP : IsPseudocomplete P) {φ : P → Y} (hφ : Continuous φ)
    (sd : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (hd : DenseRange φ) (u : Y) : ∃ p q, φ p = u + φ q := by
  let τ := Homeomorph.addLeft u
  refine exists_eq_of_isPseudocomplete hP hP hφ (continuous_const.add hφ) sd
    (fun W hW hWn ↦ ?_) ?_
  · have himg : (fun q ↦ u + φ q) '' W = τ '' (φ '' W) := by
      rw [image_image]; rfl
    rw [himg, ← τ.image_closure, ← τ.image_interior]
    exact (sd W hW hWn).image _
  · have : (fun q ↦ u + φ q) = τ ∘ φ := rfl
    rw [this]
    exact τ.surjective.denseRange.comp hd τ.continuous

variable {X : Type} [TopologicalSpace X]

/-- The constant function `0` shows that `C_p(X, [0, 1])` is nonempty. -/
instance : Nonempty (CpUnitInterval X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩

/-- If `C_p(X, [0, 1])` is pseudocomplete, then `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`. -/
theorem omegaFull_of_isPseudocomplete [T35Space X] (h : IsPseudocomplete (CpUnitInterval X)) :
    OmegaFull X := by
  intro A hA s
  have : Countable A := hA.to_subtype
  refine exists_cp_eq_on_of_forall_angle A (fun u ↦ ?_) s
  obtain ⟨p, q, hpq⟩ := exists_eq_add_of_isPseudocomplete h (continuous_angleMap A)
    (fun V hV hVn ↦ by
      simpa using nonempty_interior_closure_angleMap dense_univ A hV (by simpa using hVn))
    (by simpa [DenseRange, image_univ] using dense_angleMap_image dense_univ A) u
  exact ⟨p, q, fun a ↦ congrFun hpq a⟩

/-- If `C_p(X, [0, 1])` has a dense cofinally Polish subspace, then `C(X, [0, 1])` is `ω`-full
in `[0, 1]^X`. -/
theorem omegaFull_of_dense_isCofinallyPolish [T35Space X] {D : Set (CpUnitInterval X)}
    (hD : Dense D) (hDc : IsCofinallyPolish D) : OmegaFull X := by
  intro A hA s
  have : Countable A := hA.to_subtype
  -- the restriction map to `A`, onto its range `M`
  let r : D → (A → Icc (0 : ℝ) 1) := fun d a ↦ d.val.val a
  have hr : Continuous r := continuous_pi fun a ↦
    ((continuous_apply (a : X)).comp continuous_subtypeVal).comp continuous_subtypeVal
  obtain ⟨P, _, g, h, hP, hg, hgs, hh, -, hhg⟩ :=
    hDc (range r) (rangeFactorization r) inferInstance inferInstance
      (hr.subtype_mk _) rangeFactorization_surjective
  have hP' : IsPseudocomplete P := isPseudocomplete_of_polishSpace
  have hDne : D.Nonempty := hD.nonempty
  have : Nonempty P := ⟨g ⟨hDne.some, hDne.some_mem⟩⟩
  let φ : P → A → Real.Angle := fun p a ↦ angleOf ((h p).val a)
  have hφ : Continuous φ := continuous_pi fun a ↦ continuous_angleOf.comp
    ((continuous_apply a).comp (continuous_subtypeVal.comp hh))
  have hφg : ∀ d : D, φ (g d) = angleMap A d.val := fun d ↦ by
    funext a
    simp only [φ, angleMap, hhg d]
    rfl
  -- images of open sets of `P` are images of relatively open sets of `D`
  have himg : ∀ V : Set P, φ '' V = angleMap A '' (Subtype.val '' (g ⁻¹' V)) := by
    intro V
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨d, rfl⟩ := hgs p
      exact ⟨d.val, ⟨d, hp, rfl⟩, (hφg d).symm⟩
    · rintro ⟨_, ⟨d, hd, rfl⟩, rfl⟩
      exact ⟨g d, hd, hφg d⟩
  refine exists_cp_eq_on_of_forall_angle A (fun u ↦ ?_) s
  obtain ⟨p, q, hpq⟩ := exists_eq_add_of_isPseudocomplete hP' hφ (fun V hV hVn ↦ by
      obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 (hV.preimage hg)
      have hval : Subtype.val '' (g ⁻¹' V) = O ∩ D := by
        rw [← hOV]
        ext x
        simp [and_comm]
      obtain ⟨p, hp⟩ := hVn
      obtain ⟨d, rfl⟩ := hgs p
      rw [himg, hval]
      refine nonempty_interior_closure_angleMap hD A hO ⟨d.val, ?_, d.property⟩
      have : d.val ∈ Subtype.val '' (g ⁻¹' V) := ⟨d, hp, rfl⟩
      rw [hval] at this
      exact this.1)
    (by
      have : range φ = angleMap A '' D := by
        rw [← image_univ, himg, preimage_univ, image_univ, Subtype.range_coe]
      rw [DenseRange, this]
      exact dense_angleMap_image hD A) u
  obtain ⟨d₁, rfl⟩ := hgs p
  obtain ⟨d₂, rfl⟩ := hgs q
  rw [hφg, hφg] at hpq
  exact ⟨d₁.val, d₂.val, fun a ↦ congrFun hpq a⟩

/-- A cofinally Polish space is cofinally Polish as the subspace `univ` of itself. -/
theorem isCofinallyPolish_univ {Z : Type} [TopologicalSpace Z] (h : IsCofinallyPolish Z) :
    IsCofinallyPolish (univ : Set Z) := by
  intro M _ f hM hM' hf hfs
  obtain ⟨P, _, g, k, hP, hg, hgs, hk, hks, hkg⟩ :=
    h M (fun z ↦ f ⟨z, trivial⟩) hM hM' (hf.comp (continuous_id.subtype_mk _))
      (fun m ↦ by obtain ⟨⟨z, -⟩, rfl⟩ := hfs m; exact ⟨z, rfl⟩)
  exact ⟨P, inferInstance, g ∘ Subtype.val, k, hP, hg.comp continuous_subtypeVal,
    fun p ↦ by obtain ⟨z, rfl⟩ := hgs p; exact ⟨⟨z, trivial⟩, rfl⟩, hk, hks,
    fun z ↦ hkg z.val⟩

/-- If `C_p(X, [0, 1])` is cofinally Polish, then `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`. -/
theorem omegaFull_of_isCofinallyPolish [T35Space X] (h : IsCofinallyPolish (CpUnitInterval X)) :
    OmegaFull X :=
  omegaFull_of_dense_isCofinallyPolish dense_univ (isCofinallyPolish_univ h)

end TopologyByExample.CpIntervalPseudocompact

end
end
end _Consolidated_011

-- Source: PerfectNormal/Reductions.lean
section _Consolidated_012

/-!
# Fourteen perfectly normal space questions reduce to three sentences

The noncompactness questions TBE-OP-4862–4867 and 4871–4872 are equivalent.
TBE-OP-4826, 4829, 4945 and 5001 reduce to the compact nonseparability question.
TBE-OP-4827 and 4828 ask for nonseparability under countable or sequential compactness.

The equivalences are in the ambient universe. The last section makes each faithfulness
proof explicit. The companion modules `Independence` and `Nonseparable` use
`IndependentOfZFC.congr` to transfer the three certificates to the other eleven questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open Set Topology TopologicalSpace

open FrontierMined TopologyByExample.Forcing

variable {X : Type} [TopologicalSpace X]

private theorem seq_of_countablyCompact [PerfectlyNormalSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  infer_instance

private theorem not_lindelof [CountablyCompactSpace X] (hn : ¬ CompactSpace X) :
    ¬ LindelofSpace X :=
  fun _ ↦ hn ⟨IsLindelof.isCompact CountablyCompactSpace.isCountablyCompact_univ isLindelof_univ⟩

/-- The three covering properties agree in the countably compact setting. -/
theorem op4862 :
    OtherPropsFrontier08T6AndNotLindelofAndCountCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, not_lindelof hn, hc⟩

/-- First countability supplies the stronger compactness condition. -/
theorem op4863 :
    OtherPropsFrontier09T6AndNotLindelofAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4862]
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A perfectly normal countably compact space is sequentially compact. -/
theorem op4865 :
    OtherPropsFrontier11T6AndNotCompactAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- Noncompactness suffices to rule out σ-compactness. -/
theorem op4866 :
    OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ not_lindelof hn inferInstance, hc⟩

/-- The sequential version of the σ-compactness question. -/
theorem op4867 :
    OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4866]
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A cone converts failure of compactness into failure of weak local compactness. -/
theorem op4871 :
    OtherPropsFrontier20T6AndCountCompactAndNotWlc ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hc, hn⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    have : Nonempty Y := by
      by_contra! he
      exact hn inferInstance
    exact ⟨UniformCone Y, inferInstance, UniformCone.perfectlyNormalSpace_iff.2 h,
      UniformCone.countablyCompactSpace_iff.2 hc,
      fun hw ↦ hn (UniformCone.weaklyLocallyCompactSpace_iff.1 hw)⟩

/-- The cone reduction also yields sequential compactness. -/
theorem op4872 :
    OtherPropsFrontier21T6AndSeqCompactAndNotWlc ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4871]
  constructor
  · rintro ⟨Y, _, h, _, hn⟩
    exact ⟨Y, inferInstance, h, inferInstance, hn⟩
  · rintro ⟨Y, _, h, _, hn⟩
    exact ⟨Y, inferInstance, h, seq_of_countablyCompact, hn⟩

/-- A σ-compact nonseparable space has a compact nonseparable subspace. -/
theorem op4826 :
    OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    by_contra he
    apply hn
    apply separableSpace_of_sigmaCompactSpace
    intro K hK
    by_contra hk
    exact he ⟨K, inferInstance, inferInstance, hk, isCompact_iff_compactSpace.mp hK⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩

/-- Taking the separation quotient preserves nonseparability and perfect normality. -/
theorem op4945 :
    CompactHausdorffFrontierNotSeparablePerfectlyNormal ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨Y, _, hc, _, h, hn⟩
    exact ⟨Y, inferInstance, h, hn, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨SeparationQuotient Y, inferInstance, inferInstance, inferInstance, inferInstance,
      fun _ ↦ hn SeparationQuotient.separableSpace_of_separableSpace⟩

/-- The countable and sequential variants of nonseparability coincide. -/
theorem op4828 :
    OtherPropsFrontier19T6AndNotSeparableAndSeqCompact ↔
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A compact nonseparable example also settles the countably compact case. -/
theorem op4827_of_op4829 :
    OtherPropsFrontier23T6AndNotSeparableAndCompact →
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  rintro ⟨Y, _, h, hn, _⟩
  exact ⟨Y, inferInstance, h, hn, inferInstance⟩

/-- The only possible discrepancy between the separability questions forces 4864. -/
theorem op4829_or_op4864_of_op4827 :
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact →
    OtherPropsFrontier23T6AndNotSeparableAndCompact ∨
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rintro ⟨Y, _, h, hn, hc⟩
  by_cases hK : CompactSpace Y
  · exact Or.inl ⟨Y, inferInstance, h, hn, hK⟩
  · exact Or.inr ⟨Y, inferInstance, h, hK, hc⟩

/-- Countable tightness lets a countable dense set in the closure be approximated from within. -/
theorem separable_of_closure [CountablyTightSpace X] (A : Set X)
    [SeparableSpace (closure A)] : SeparableSpace A := by
  obtain ⟨D, hDc, hDA, hD⟩ := exists_countable_dense_subset (closure A)
  choose C hCA hCc hmem using fun d : D ↦ CountablyTightSpace.out A d.val (hDA d.property)
  let : Countable D := hDc.to_subtype
  let T := ⋃ d : D, C d
  have hT : T.Countable := countable_iUnion hCc
  have hTA : T ⊆ A := iUnion_subset hCA
  have hDT : D ⊆ closure T := fun d hd ↦
    closure_mono (subset_iUnion C ⟨d, hd⟩) (hmem ⟨d, hd⟩)
  have hAT : A ⊆ closure T := subset_closure.trans (hD.trans
    (closure_minimal hDT isClosed_closure))
  refine ⟨⟨Subtype.val ⁻¹' T, hT.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hTA]
  exact hAT x.property

/-- The closure of a nonseparable subspace of a perfectly normal compactum is a witness. -/
theorem op5001 :
    CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  rw [← op4945]
  constructor
  · rintro ⟨Y, _, hc, hn, h, ht⟩
    have : FirstCountableTopology Y :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    have : CountablyTightSpace Y := CompactHausdorff.sequential_countablyTight
    by_contra he
    refine hn ⟨fun A ↦ ?_⟩
    have : SeparableSpace (closure A) := by
      by_contra ha
      exact he ⟨closure A, inferInstance, isCompact_iff_compactSpace.mp isClosed_closure.isCompact,
        inferInstance, inferInstance, ha⟩
    exact separable_of_closure A
  · rintro ⟨Y, _, hc, ht, h, hn⟩
    exact ⟨Y, inferInstance, hc, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable, h, ht⟩

/-- A countably compact perfectly normal noncompact space has a noncompact separable
closed subspace. As in the proof of Weiss’s theorem, extract a countable set whose
closure contains uncountably many terms of a right-separated sequence. -/
theorem exists_countable_noncompact_closure [PerfectlyNormalSpace X] [CountablyCompactSpace X]
    (h : ¬ CompactSpace X) : ∃ D : Set X, D.Countable ∧ ¬ IsCompact (closure D) := by
  obtain ⟨y, V, hopen, hmem, hsep⟩ := exists_closure_rightSeparated (not_lindelof h)
  obtain ⟨G, hG, he⟩ := isGδ_iff_eq_iInter_nat.mp (isOpen_iUnion hopen).isClosed_compl.isGδ
  have hU : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hcov : (univ : Set OmegaOne) = ⋃ n, {α | y α ∈ (G n)ᶜ} := by
    refine (eq_univ_of_forall fun α ↦ ?_).symm
    have hy : y α ∈ ⋃ n, (G n)ᶜ := hU ▸ mem_iUnion.mpr ⟨α, hmem α⟩
    simpa using hy
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! hall
    exact not_countable_univ (hcov ▸ countable_iUnion hall)
  obtain ⟨C, hC, hc, hunc⟩ := exists_countable_closure_uncountable
    (fun _ hs ↦ hs.isGδ) y V hopen hmem hsep hm
  refine ⟨y '' C, hc.image _, fun hK ↦ ?_⟩
  have hsubset : y '' C ⊆ (G m)ᶜ := image_subset_iff.mpr hC
  have hcover : closure (y '' C) ⊆ ⋃ α, V α := by
    rw [hU]
    exact (closure_minimal hsubset (hG m).isClosed_compl).trans (subset_iUnion (fun n ↦ (G n)ᶜ) m)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover V hopen hcover
  obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
  refine hunc ((OmegaOne.countable_Iic b).mono fun α ha ↦ ?_)
  obtain ⟨β, hβ, ht⟩ := mem_iUnion₂.mp (hs ha.2)
  exact le_trans (le_of_not_gt fun hlt ↦ hsep β α hlt (subset_closure ht)) (hb hβ)

/-- In the noncompactness question it suffices to consider separable Hausdorff witnesses. -/
theorem small_witness :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact ↔
      ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ PerfectlyNormalSpace Y ∧
        SeparableSpace Y ∧ CountablyCompactSpace Y ∧ ¬ CompactSpace Y := by
  constructor
  · rintro ⟨Y, _, _, hn, _⟩
    obtain ⟨D, hD, hnc⟩ := exists_countable_noncompact_closure hn
    have : CountablyCompactSpace (closure D) :=
      isCountablyCompact_iff_countablyCompactSpace.mp isClosed_closure.isCountablyCompact
    have : SeparableSpace (closure D) := by
      refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
      rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr subset_closure]
      exact x.property
    exact ⟨SeparationQuotient (closure D), inferInstance, inferInstance, inferInstance,
      inferInstance, inferInstance, fun hk ↦ hnc (isCompact_iff_compactSpace.mpr
        (SeparationQuotient.compactSpace_iff.mp hk))⟩
  · rintro ⟨Y, _, _, h, _, hc, hn⟩
    exact ⟨Y, inferInstance, h, hn, hc⟩

/-- Three further existence questions follow from the same separable closed subspace. -/
theorem consequences_of_op4864 (h : OtherPropsFrontier10T6AndNotCompactAndCountCompact) :
    OtherPropsFrontier06T6AndSeparableAndNotLindelof ∧
    OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 ∧
    OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB := by
  obtain ⟨Y, _, _, hp, hs, hc, hn⟩ := small_witness.mp h
  have hf : FirstCountableTopology Y :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact ⟨⟨Y, inferInstance, hp, hs, not_lindelof hn⟩,
    ⟨Y, inferInstance, hc, hf, not_lindelof hn, inferInstance, hs⟩,
    ⟨Y, inferInstance, hn, inferInstance, hf, hs, seq_of_countablyCompact⟩⟩

/-! ## Faithfulness for the other eleven catalogue propositions -/

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4862 in the ambient universe. -/
theorem faithful4862 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier08T6AndNotLindelofAndCountCompact :=
  faithful4864.trans op4862.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4863 in the ambient universe. -/
theorem faithful4863 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier09T6AndNotLindelofAndSeqCompact :=
  faithful4864.trans op4863.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4865 in the ambient universe. -/
theorem faithful4865 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier11T6AndNotCompactAndSeqCompact :=
  faithful4864.trans op4865.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4866 in the ambient universe. -/
theorem faithful4866 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact :=
  faithful4864.trans op4866.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4867 in the ambient universe. -/
theorem faithful4867 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact :=
  faithful4864.trans op4867.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4871 in the ambient universe. -/
theorem faithful4871 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier20T6AndCountCompactAndNotWlc :=
  faithful4864.trans op4871.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4872 in the ambient universe. -/
theorem faithful4872 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier21T6AndSeqCompactAndNotWlc :=
  faithful4864.trans op4872.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-4826 in the ambient universe. -/
theorem faithful4826 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact :=
  faithful4829.trans op4826.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-4945 in the ambient universe. -/
theorem faithful4945 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      CompactHausdorffFrontierNotSeparablePerfectlyNormal :=
  faithful4829.trans op4945.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-5001 in the ambient universe. -/
theorem faithful5001 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable :=
  faithful4829.trans op5001.symm

/-- The sentence for TBE-OP-4827 also expresses TBE-OP-4828 in the ambient universe. -/
theorem faithful4828 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4827 ↔
      OtherPropsFrontier19T6AndNotSeparableAndSeqCompact :=
  faithful4827.trans op4828.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_012

-- Source: AbelianPotentialDensity.lean
section _Consolidated_013

/-!
# Zariski density does not suffice for potential density

This formalizes the doubling obstruction of D. Dikranjan and D. Shakhmatov, *Hewitt–Marczewski–
Pondiczery type theorem for abelian groups and Markov's potential density*, Lemma 3.1 and
Example 3.3. It answers both parts of Question 45 in their chapter in *Open Problems in
Topology II*. A large Boolean factor ensures the cardinal bound for the original set.
Doubling kills this factor and leaves only countably many points of the set in a group
too large for those points to be dense.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function TopologyByExample.GroupTopologies
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.TopologicalGroups
open TopologyByExample.OpenProblems.Solutions.AbelianZariski
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity

private abbrev J := Set (Set ℤ)
private abbrev L := J → ℤ
private abbrev B := L → ZMod 2
private abbrev G := Multiplicative (B × L)
private def axis (k : ℤ) : G := Multiplicative.ofAdd (0, fun _ => k)
private def largeSet : Set G := {g | ∃ k : ℤ, g.toAdd.2 = fun _ => k}

private theorem axis_injective : Injective axis := fun _ _ h =>
  congrArg (fun g : G => g.toAdd.2 ∅) h

private theorem axis_subset : range axis ⊆ largeSet := by
  rintro _ ⟨k, rfl⟩
  exact ⟨k, rfl⟩

private theorem size_bound : #G ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ #largeSet) := by
  classical
  let encode (v : L) (w : L) : ZMod 2 := if v = w then 1 else 0
  have hein : Injective encode := by
    intro v w h
    by_contra hvw
    simpa [encode, Ne.symm hvw] using congrFun h v
  have hLB : #L ≤ #B := Cardinal.mk_le_of_injective hein
  have hBS : #B ≤ #largeSet := by
    let embed (b : B) : largeSet := ⟨Multiplicative.ofAdd (b, 0), 0, rfl⟩
    exact Cardinal.mk_le_of_injective (f := embed) fun _ _ h =>
      congrArg (fun g : largeSet => g.val.toAdd.1) h
  have hL : ℵ₀ ≤ #L := Cardinal.aleph0_le_mk _
  calc
    #G = #B * #L := by change #(B × L) = _; simp
    _ = #B := by rw [Cardinal.mul_eq_max (hL.trans hLB) hL, max_eq_left hLB]
    _ ≤ #largeSet := hBS
    _ ≤ _ := ((Cardinal.cantor _).trans (Cardinal.cantor _)).le

private theorem largeSet_zariski {F : Set G} (hs : largeSet ⊆ F) (hF : IsAlgebraicSet F) :
    F = univ := by
  apply algebraic_eq_univ_of_finite_inter (infinite_range_of_injective axis_injective) _
    (axis_subset.trans hs) hF
  intro w
  obtain ⟨c, n, h⟩ := exists_const_mul_zpow w
  by_cases hn : n = 0
  · by_cases hc : c = 1
    · left
      exact eq_univ_of_forall fun x => by simpa [elementarySet, h, hn] using hc
    · right
      have hz : elementarySet w = ∅ := by ext x; simp [elementarySet, h, hn, hc]
      simp [hz]
  · right
    apply Set.Subsingleton.finite
    rintro x ⟨⟨i, rfl⟩, hi⟩ y ⟨⟨j, rfl⟩, hj⟩
    have hi' : c * axis i ^ n = 1 := (h _).symm.trans hi
    have hj' : c * axis j ^ n = 1 := (h _).symm.trans hj
    have he := congrArg (fun g : G => g.toAdd.2 ∅) (mul_left_cancel (hi'.trans hj'.symm))
    change n • i = n • j at he
    exact congrArg axis (by simpa [zsmul_eq_mul, hn] using he)

/-- The points of a Hausdorff closure are distinguished by traces of neighborhoods on
any family whose range they belong to the closure of. -/
private theorem trace_injective {X I : Type} [TopologicalSpace X] [T2Space X] (f : I → X) :
    InjOn (fun x : X => {s : Set I | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ f ⁻¹' U = s})
      (closure (range f)) := by
  intro x _ y hy h
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hxy
  have ht : f ⁻¹' U ∈ {s : Set I | ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ f ⁻¹' W = s} :=
    (Set.ext_iff.mp h (f ⁻¹' U)).mp ⟨U, hU, hxU, rfl⟩
  obtain ⟨W, hW, hyW, hpre⟩ := ht
  obtain ⟨_, ⟨hw, hv⟩, i, rfl⟩ := mem_closure_iff.mp hy (W ∩ V) (hW.inter hV) ⟨hyW, hyV⟩
  exact Set.disjoint_left.mp hd (show i ∈ f ⁻¹' U from hpre ▸ hw) hv

private theorem not_dense (t : TopologicalSpace G) (hG : @IsTopologicalGroup G t _)
    (hT : @T2Space G t) (hd : @Dense G t largeSet) : False := by
  let := t
  let := hG
  let := hT
  classical
  let double (g : G) := g * g
  have hc : Continuous double := continuous_id.mul continuous_id
  have hsub : double '' largeSet ⊆ range axis := by
    rintro _ ⟨g, ⟨k, hk⟩, rfl⟩
    refine ⟨k + k, ?_⟩
    change ((0 : B), fun _ : J => k + k) = g.toAdd + g.toAdd
    apply Prod.ext
    · funext i
      change 0 = g.toAdd.1 i + g.toAdd.1 i
      rw [← two_mul, show (2 : ZMod 2) = 0 by decide, zero_mul]
    · funext i
      change k + k = g.toAdd.2 i + g.toAdd.2 i
      rw [hk]
  have hcl (g : G) : double g ∈ closure (range axis) :=
    closure_mono hsub (image_closure_subset_closure_image hc ⟨g, hd g, rfl⟩)
  let code (s : Set J) : G := Multiplicative.ofAdd (0, fun j => if j ∈ s then 1 else 0)
  have hcode : Injective (double ∘ code) := by
    intro s t he
    ext j
    have he' := congrArg (fun g : G => g.toAdd.2 j) he
    change (if j ∈ s then (1 : ℤ) else 0) + (if j ∈ s then 1 else 0) =
      (if j ∈ t then 1 else 0) + (if j ∈ t then 1 else 0) at he'
    by_cases hs : j ∈ s <;> by_cases ht : j ∈ t <;> simp_all
  apply cantor_injective fun s : Set J =>
    {a : Set ℤ | ∃ U : Set G, IsOpen U ∧ double (code s) ∈ U ∧ axis ⁻¹' U = a}
  intro s t h
  exact hcode (trace_injective axis (hcl (code s)) (hcl (code t)) h)

/-- Question 45(i) (TBE-OP-1971) fails even when the Zariski-dense set contains an infinite
cyclic subgroup. -/
theorem not_potentially_dense :
    ¬ DikranjanShakhmatovPotentialDensityAbelian := by
  intro h
  obtain ⟨t, hG, hT, hd⟩ := h G largeSet
    ((infinite_range_of_injective axis_injective).mono axis_subset) size_bound
    (fun _ hF hs => largeSet_zariski hs hF)
  exact @not_dense t hG hT hd

/-- Question 45(ii) (TBE-OP-3312) also has a negative answer for the same group and subset. -/
theorem not_potentially_dense_precompact :
    ¬ DikranjanShakhmatovPotentialDensityPrecompactAbelian := by
  classical
  intro h
  obtain ⟨t, hG, hT, hd⟩ := h G largeSet
    ((infinite_range_of_injective axis_injective).mono axis_subset) size_bound (by
      intro S hs x
      have hF : IsAlgebraicSet (⋃ w ∈ S, elementarySet w) := by
        refine ⟨{S}, ?_⟩
        change (⋃ w ∈ S, elementarySet w) = ⋂ s ∈ ({S} : Set _), ⋃ w ∈ s, elementarySet w
        simp
      exact largeSet_zariski hs hF ▸ mem_univ x)
  exact @not_dense t hG.1 hT hd

end TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity

end
end _Consolidated_013

-- Source: TbeOp5060.lean
section _Consolidated_014

/-!
# TBE-OP-5060: a disconnected non-metrizable space with uncountable compact-open homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821`.
The witness is the Fort space `FortTwoToC.Space`, the one-point compactification of a discrete
space of cardinality $2^{\mathfrak c}$. It is compact Hausdorff, so its homeomorphism group is a
topological group in the compact-open topology (a library theorem); its homeomorphism group is
uncountable (`TbeOp5608.disproved`); it is not connected, since a point of the discrete part is
clopen; and it is not metrizable, since a compact metrizable space is second countable, hence of
weight at most $\mathfrak c$, which fails here (library facts).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5060

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5060 holds, witnessed by the Fort space on a set of cardinality `2 ^ 𝔠`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821 := by
  refine ⟨FortTwoToC.Space, inferInstance, HomeoGroups.compact_t2_compactOpenHomeoGroup,
    fun h ↦ ?_, TbeOp5608.disproved, fun h ↦ ?_, inferInstance⟩
  · let y : WithDiscreteTopology (Set ℝ) := (WithTopology.equiv (Set ℝ) ⊥).symm ∅
    have hopen : IsOpen ({OnePoint.some y} : Set FortTwoToC.Space) := by
      have := (OnePoint.isOpen_image_coe (s := {y})).2 (isOpen_discrete _)
      simpa [Set.image_singleton] using this
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h0 | h1
    · exact (Set.singleton_nonempty _).ne_empty h0
    · have : (OnePoint.infty : FortTwoToC.Space) ∈ ({OnePoint.some y} : Set FortTwoToC.Space) :=
        h1 ▸ Set.mem_univ _
      exact OnePoint.infty_ne_coe y this
  · let := TopologicalSpace.metrizableSpaceMetric FortTwoToC.Space
    exact FortTwoToC.not_weightAtMostContinuum
      CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp5060

end
end _Consolidated_014

-- Source: TbeOp5097.lean
section _Consolidated_015

/-!
# TBE-OP-5097: a disconnected T₀, non-T₁ space without open orbits, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751`.
The witness is the library's `FortissimoSierpinski` space. Its homeomorphism group is not abelian
(`TbeOp5609.disproved`). By library facts it is not connected and not $R_0$ (so not $T_1$), and it
is almost discrete (exactly one non-isolated point), hence scattered and $T_0$, and an almost
discrete space does not have open orbits (a library theorem).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5097

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5097 holds, witnessed by the fortissimo–Sierpiński space. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751 := by
  have : AlmostDiscreteSpace FortissimoSierpinski := FortissimoSierpinski.almostDiscreteSpace
  have : ScatteredSpace FortissimoSierpinski := AlmostDiscreteSpace.scatteredSpace
  exact ⟨FortissimoSierpinski, inferInstance, TbeOp5609.disproved,
    FortissimoSierpinski.not_preconnectedSpace, almostDiscrete_not_openOrbits, inferInstance,
    fun _ ↦ FortissimoSierpinski.not_r0Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5097

end
end _Consolidated_015

-- Source: TbeOp0891.lean
section _Consolidated_016

/-!
# A first-countable regular space excluded from sequential groups

Question 20(c) of Hrušák and Shibakov, *Convergent sequences in groups and ideals*,
QAGT 41 (2023), p. 41, includes the variant asking for regularity and first countability.
Under the Hausdorff convention on p. 30, this variant follows from the example used in
TBE-OP-4868. The right uniformity makes any topological group completely regular,
and complete regularity passes to subspaces.

The normal first-countable variant in the same question remains separate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0891

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew has no embedding into any
topological group, so in particular none into a sequential Hausdorff group. -/
theorem solution : QagtPartQ3.HrusakShibakovFirstCountableRegularNotEmbedInSeqGroupZfc := by
  refine ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, TbeOp4868.firstCountableTopology,
    inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, hG, -, -, he⟩
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  exact DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace
    he.isInducing.completelyRegularSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0891

end
end _Consolidated_016

-- Source: TbeOp0138.lean
section _Consolidated_017

/-!
# Countable π-character or a copy of the Stone–Čech remainder

Nyikos's Related Problem (2) for Classic Problem I in Pearl, ed., *Problems from Topology
Proceedings* (2003), p. 70, agrees with the compact-space dichotomy in TBE-OP-2647.
The only additional spaces to check are finite nonempty Hausdorff spaces, where each
singleton is open. The equivalence with CH in TBE-OP-2647 uses Šapirovskiĭ's mapping theorem
and the weight obstruction to embedding the remainder in the Cantor cube of weight ℵ₁.

The independence certificate uses the set-theoretic sentence for CH. Its link to the
topological assertion is the equivalence in Lean's type theory in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0138

open Set TopologyByExample.Forcing PearlTopologyProceedings1 PearlTopologyProceedings2

/-- The dichotomy for infinite compacta is equivalent to the one for nonempty compacta. -/
theorem iff_rudinB3 :
    PearlClassic1CompactCountablePiBaseOrBetaNat ↔
      RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  constructor
  · intro h X _ hX hc ht
    rcases finite_or_infinite X with hfin | hinf
    · obtain ⟨x⟩ := hX
      refine Or.inr ⟨x, Sapirovskii.topPiCharacterAt_le_aleph0_iff.mpr
        ⟨{({x} : Set X)}, ⟨?_, ?_⟩, countable_singleton _⟩⟩
      · rintro U (rfl : U = {x})
        exact ⟨isOpen_discrete _, singleton_nonempty _⟩
      · exact fun _ _ hx ↦ ⟨{x}, mem_singleton _, singleton_subset_iff.mpr hx⟩
    · exact (h X hinf hc ht).symm
  · exact fun h X _ _ hc ht ↦ (h X inferInstance hc ht).symm

/-- The infinite compact-space dichotomy holds exactly under the continuum hypothesis. -/
theorem iff_ch :
    PearlClassic1CompactCountablePiBaseOrBetaNat ↔ Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  iff_rudinB3.trans TbeOp2647.iff_ch

/-- The sentence for CH represents the dichotomy in the ambient universe and is true
in one countable transitive model of ZFC and false in another. -/
def independentOfZFC : IndependentOfZFC PearlClassic1CompactCountablePiBaseOrBetaNat :=
  TbeOp2647.independentOfZFC.congr iff_rudinB3.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0138

end
end _Consolidated_017

-- Source: TbeOp0226.lean
section _Consolidated_018

/-!
# A function space with no dense subspace of countable functional tightness

For the countable-support subspace X of the Cantor cube of weight ω₁, take any dense
D in Cₚ(X). Evaluation at the full-cube point constructed in the preceding module agrees on
each countable subset of D with evaluation on X, since its functions depend on a common
countable initial segment. It is discontinuous on D by the finite tests. This disproves
TBE-OP-3529. Countable tightness implies countable functional tightness, giving the negative
answers to the duplicate ordinary-tightness questions TBE-OP-0226 and TBE-OP-1888.

The Σ-product example was studied under CH by Aguilar-Velázquez and Rojas-Hernández
(Topology Appl. 362 (2025), 109220). Hernández-Hernández, Ramírez-Chávez and Rojas-Hernández
asked for a ZFC example for functional tightness in Problem 7.2 (Topology Appl. 370 (2025),
109434). Theorem 3.9 of Aguilar-Velázquez and Tkachuk (Acta Math. Hungar. 178 (2026),
279–288) uses extended evaluation and an enumeration under Martin’s axiom. Here compactness of
finite powers of each initial face supplies the functions at each stage in ZFC.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SigmaTightness

/-- Functions on countably tight spaces are continuous if their restrictions to countable
subsets are continuous. -/
theorem functional_of_tight {Y : Type} [TopologicalSpace Y] (h : CountablyTightSpace Y) :
    TkachukCpOpenProblems.HasCountableFunctionalTightness Y := by
  classical
  intro f hf
  apply continuous_iff_isClosed.mpr
  intro F hF
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨S, hS, hSc, hxs⟩ := h.out (f ⁻¹' F) x hx
  let A := insert x S
  let z : A := ⟨x, mem_insert ..⟩
  let T : Set A := (Subtype.val ⁻¹' S)
  have he : Subtype.val '' T = S := by
    ext y
    exact ⟨fun ⟨s, hs, hsy⟩ ↦ hsy ▸ hs, fun hs ↦
      ⟨⟨y, mem_insert_of_mem _ hs⟩, hs, rfl⟩⟩
  have hz : z ∈ closure T := closure_subtype.mpr (he ▸ hxs)
  exact closure_minimal (show T ⊆ (fun y : A ↦ f y.val) ⁻¹' F from fun _ hy ↦ hS hy)
    (hF.preimage (hf A (hSc.insert x))) hz

/-- Extended evaluation at the selected point is continuous on countable subspaces and fails
to be continuous on the whole dense subspace. -/
theorem no_functional_tightness (D : Set (CpSpace X)) (hd : Dense D)
    (u : CpSpace X → I) (hu : ∀ f, Bound f (u f)) :
    ¬TkachukCpOpenProblems.HasCountableFunctionalTightness D := by
  classical
  let : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨g, hg⟩ := hd.nonempty
  let z : D := ⟨g, hg⟩
  obtain ⟨p, hp⟩ := exists_bad_point D hd g u hu
  let E (f : D) := f.val.val (truncate (u f.val) p)
  have hcount (A : Set D) (hA : A.Countable) : Continuous (fun t : A ↦ E t.val) := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hA.image (fun f ↦ u f.val))
    have he : (fun t : A ↦ E t.val) = (fun t : A ↦ t.val.val.val (truncate b p)) := by
      funext t
      exact hu _ _ _ fun i hi ↦ (truncate_of_le p hi).trans
        (truncate_of_le p (hi.trans (hb (mem_image_of_mem _ t.property)))).symm
    rw [he]
    have ev : Continuous (fun f : CpSpace X ↦ f.val (truncate b p)) :=
      (continuous_apply _).comp continuous_subtypeVal
    have evD : Continuous (fun f : D ↦ f.val.val (truncate b p)) := ev.comp continuous_subtypeVal
    exact evD.comp continuous_subtypeVal
  intro h
  have hE := h E hcount
  choose f hf he hclose using hp
  let net (k : Finset X × ℕ) : D := ⟨f k.1 k.2, hf k.1 k.2⟩
  have hnet : Tendsto net atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    filter_upwards [eventually_ge_atTop (({x} : Finset X), N)] with k hk
    exact (hclose _ _ x (hk.1 (Finset.mem_singleton_self x))).trans_le
      ((by gcongr; exact_mod_cast hk.2 : 1 / ((k.2 : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1)).trans hN.le)
  have hev : Tendsto (E ∘ net) atTop (𝓝 (E z)) := hE.continuousAt.tendsto.comp hnet
  have hh : E z + 1 ≤ E z := le_of_tendsto_of_tendsto tendsto_const_nhds hev
    (Eventually.of_forall fun k ↦ (he k.1 k.2).le)
  linarith

end TopologyByExample.OpenProblems.Solutions.SigmaTightness

namespace TopologyByExample.OpenProblems.Solutions

/-- Every dense subspace of the function space on the countable-support cube has
uncountable functional tightness. -/
theorem SigmaTightness.no_dense_countable_functional_tightness
    (D : Set (CpSpace SigmaTightness.X)) (hd : Dense D) :
    ¬ TkachukCpOpenProblems.HasCountableFunctionalTightness D := by
  classical
  choose S hSc hS using SigmaTightness.exists_support
  choose u hu using fun f ↦ OmegaOne.bddAbove_of_countable (hSc f)
  exact SigmaTightness.no_functional_tightness D hd u fun f x y h ↦
    hS f x y (h.mono fun _ hi ↦ hu f hi)

/-- Negative answer to Tkachuk's question about ordinary tightness (2023 survey). -/
theorem TbeOp0226.disproved : ¬ QagtPartQ3.TkachukCpHasDenseCountablyTightSubspace := by
  intro h
  obtain ⟨D, hd, ht⟩ := h SigmaTightness.X inferInstance
  exact SigmaTightness.no_dense_countable_functional_tightness D hd
    (SigmaTightness.functional_of_tight ht)

/-- Negative answer to the 2011 book formulation about ordinary tightness. -/
theorem TbeOp1888.disproved : ¬ TkachukCpOpenProblems.CpHasDenseCountablyTightSubspace :=
  TbeOp0226.disproved

/-- Negative answer to the stronger question about functional tightness. -/
theorem TbeOp3529.disproved :
    ¬ TkachukCpOpenProblems.CpHasDenseCountableFunctionalTightnessSubspace := by
  intro h
  obtain ⟨D, hd, ht⟩ := h SigmaTightness.X inferInstance
  exact SigmaTightness.no_dense_countable_functional_tightness D hd ht

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_018

-- Source: TbeOp5020.lean
section _Consolidated_019

/-!
# TBE-OP-5020: a CDH, not strongly locally homogeneous space, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8`.
The witness is the either-or space, represented as the sum of the open extension of the discrete
reals and a two-point discrete space. Its homeomorphism group is not abelian
(`TbeOp5597.disproved`). It is countable dense homogeneous because both summands are: the open
extension of an uncountable discrete space is not separable (so countable dense homogeneity holds
vacuously) and a discrete space is countable dense homogeneous. It is not strongly locally
homogeneous, since strong local homogeneity implies open orbits, which pass to summands, while the
open extension has exactly one non-isolated point and so does not have open orbits (library
theorems). It is $T_0$.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5020

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- The open extension of the discrete reals is countable dense homogeneous (it is not
separable). -/
theorem cdh_openExtension :
    CountableDenseHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ)) := by
  refine not_separable_countableDenseHomogeneous fun h ↦ ?_
  have : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) :=
    OpenExtension.separableSpace_iff.1 h
  have : Countable (WithDiscreteTopology ℝ) :=
    TopologicalSpace.separableSpace_iff_countable.1 this
  exact DiscreteReals.not_countable this

/-- The either-or space is countable dense homogeneous. -/
theorem cdh_eitherOr :
    CountableDenseHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have := cdh_openExtension
  have : CountableDenseHomogeneousSpace Bool := PolishSpaces.countableDenseHomogeneous_of_discrete
  exact PolishSpaces.sum_countableDenseHomogeneous

/-- The either-or space is not strongly locally homogeneous. -/
theorem not_slh_eitherOr :
    ¬ StronglyLocallyHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  intro _
  have h : OpenOrbitsSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    HomeoGroups.slh_openOrbits
  exact almostDiscrete_not_openOrbits (OpenProblemTheorems.openOrbitsSpace_sum_iff.1 h).1

/-- TBE-OP-5020 holds, witnessed by the either-or space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8 :=
  ⟨_, inferInstance, TbeOp5597.disproved, cdh_eitherOr, not_slh_eitherOr, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5020

end
end _Consolidated_019

-- Source: TbeOp5072.lean
section _Consolidated_020

/-!
# TBE-OP-5072: a T₁ non-Hausdorff, non-bihomogeneous space, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B`.
The witness is the modified Fort space on `ℝ`. Its homeomorphism group is not abelian
(`TbeOp5666.disproved`). It is $T_1$ and not Hausdorff: any two open sets containing the two new
points meet (library facts). It is not bihomogeneous: a bihomogeneous space is homogeneous, and a
homogeneous scattered space is discrete (library theorems), while the modified Fort space is
scattered and not extremally disconnected, hence not discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5072

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5072 holds, witnessed by the modified Fort space on `ℝ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B := by
  refine ⟨ModifiedFort ℝ, inferInstance, TbeOp5666.disproved, fun _ ↦ ?_, inferInstance,
    inferInstance, fun _ ↦ ?_⟩
  · have : HomogeneousSpace (ModifiedFort ℝ) := PolishSpaces.bihomogeneous_homogeneous
    have : DiscreteTopology (ModifiedFort ℝ) := PolishSpaces.homogeneous_scattered_discrete
    exact ModifiedFort.not_extremallyDisconnected (X := ℝ) inferInstance
  · obtain ⟨U, V, hU, hV, h0, h1, hUV⟩ :=
      t2_separation (fun h ↦ Bool.false_ne_true
        ((ModifiedFort.infty_inj (X := ℝ) (b := false) (c := true)).1 h))
    exact Set.disjoint_iff.1 hUV (ModifiedFort.nonempty_inter_of_infty_mem hU hV h0 h1).some_mem

end TopologyByExample.OpenProblems.Solutions.TbeOp5072

end
end _Consolidated_020

-- Source: TbeOp5689.lean
section _Consolidated_021

/-!
# TBE-OP-5689: the open long ray is strongly locally homogeneous

We prove `FrontierMined.PartialMatchOpenLongRayHasStronglyLocallyHomogeneous`. Every point `x` of
an open set `W` of the open long ray lies in an open interval `(l, u) ⊆ W`. The closed interval
`[l, u]` has a countable order-dense subset, so it is order-isomorphic to `[0, 1]`. Given two
points `a, b ∈ (l, u)`, transport to `[0, 1]` the order automorphism `t ↦ t ^ c` with
`c > 0` chosen so that it sends the image of `a` to that of `b`; it fixes the endpoints. Extended
by the identity outside `[l, u]` this gives an order automorphism of the open long ray, hence a
homeomorphism, which sends `a` to `b` and is the identity outside `(l, u)`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5689

open Set TopologyByExample TopologyByExample.OpenProblems

section Extend

variable {X : Type*} [LinearOrder X] {l u : X}

/-- An order automorphism of `[l, u]` fixes `l`. -/
theorem orderIso_left (ψ : Icc l u ≃o Icc l u) (hl : l ∈ Icc l u) : ψ ⟨l, hl⟩ = ⟨l, hl⟩ := by
  refine le_antisymm ?_ (ψ ⟨l, hl⟩).property.1
  calc ψ ⟨l, hl⟩ ≤ ψ (ψ.symm ⟨l, hl⟩) := ψ.monotone (ψ.symm ⟨l, hl⟩).property.1
    _ = ⟨l, hl⟩ := ψ.apply_symm_apply _

/-- An order automorphism of `[l, u]` fixes `u`. -/
theorem orderIso_right (ψ : Icc l u ≃o Icc l u) (hu : u ∈ Icc l u) : ψ ⟨u, hu⟩ = ⟨u, hu⟩ := by
  refine le_antisymm (ψ ⟨u, hu⟩).property.2 ?_
  calc (⟨u, hu⟩ : Icc l u) = ψ (ψ.symm ⟨u, hu⟩) := (ψ.apply_symm_apply _).symm
    _ ≤ ψ ⟨u, hu⟩ := ψ.monotone (ψ.symm ⟨u, hu⟩).property.2

open scoped Classical in
/-- Extend an order automorphism of `[l, u]` by the identity. -/
def extendFun (ψ : Icc l u ≃o Icc l u) (z : X) : X :=
  if hz : z ∈ Icc l u then (ψ ⟨z, hz⟩).val else z

theorem extendFun_of_mem (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∈ Icc l u) :
    extendFun ψ z = (ψ ⟨z, hz⟩).val := by simp [extendFun, hz]

theorem extendFun_of_notMem (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∉ Icc l u) :
    extendFun ψ z = z := by simp [extendFun, hz]

theorem strictMono_extendFun (ψ : Icc l u ≃o Icc l u) : StrictMono (extendFun ψ) := by
  intro z₁ z₂ h
  by_cases h₁ : z₁ ∈ Icc l u <;> by_cases h₂ : z₂ ∈ Icc l u
  · rw [extendFun_of_mem ψ h₁, extendFun_of_mem ψ h₂]
    exact ψ.strictMono (show (⟨z₁, h₁⟩ : Icc l u) < ⟨z₂, h₂⟩ from h)
  · rw [extendFun_of_mem ψ h₁, extendFun_of_notMem ψ h₂]
    have hu : u < z₂ := by
      by_contra hc
      exact h₂ ⟨h₁.1.trans h.le, not_lt.1 hc⟩
    exact (ψ ⟨z₁, h₁⟩).property.2.trans_lt hu
  · rw [extendFun_of_notMem ψ h₁, extendFun_of_mem ψ h₂]
    have hl : z₁ < l := by
      by_contra hc
      exact h₁ ⟨not_lt.1 hc, h.le.trans h₂.2⟩
    exact hl.trans_le (ψ ⟨z₂, h₂⟩).property.1
  · rw [extendFun_of_notMem ψ h₁, extendFun_of_notMem ψ h₂]
    exact h

theorem surjective_extendFun (ψ : Icc l u ≃o Icc l u) : Function.Surjective (extendFun ψ) := by
  intro y
  by_cases hy : y ∈ Icc l u
  · refine ⟨(ψ.symm ⟨y, hy⟩).val, ?_⟩
    rw [extendFun_of_mem ψ (ψ.symm ⟨y, hy⟩).property]
    simp
  · exact ⟨y, extendFun_of_notMem ψ hy⟩

/-- The order automorphism of `X` extending one of `[l, u]` by the identity. -/
def extend (ψ : Icc l u ≃o Icc l u) : X ≃o X :=
  (strictMono_extendFun ψ).orderIsoOfSurjective _ (surjective_extendFun ψ)

theorem extend_apply (ψ : Icc l u ≃o Icc l u) (z : X) : extend ψ z = extendFun ψ z := rfl

/-- The extension is the identity outside `(l, u)`. -/
theorem extend_of_notMem_Ioo (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∉ Ioo l u) :
    extend ψ z = z := by
  rw [extend_apply]
  by_cases hz' : z ∈ Icc l u
  · rw [extendFun_of_mem ψ hz']
    rcases eq_or_lt_of_le hz'.1 with rfl | hl
    · rw [orderIso_left ψ hz']
    · rcases eq_or_lt_of_le hz'.2 with rfl | hu
      · rw [orderIso_right ψ hz']
      · exact absurd ⟨hl, hu⟩ hz
  · exact extendFun_of_notMem ψ hz'

end Extend

/-- For `0 < s, t < 1` the automorphism `x ↦ x ^ c`, `c = log t / log s`, of `[0, 1]` sends
`s` to `t`. -/
theorem exists_orderIso_unitInterval {s t : unitInterval} (hs0 : 0 < (s : ℝ)) (hs1 : (s : ℝ) < 1)
    (ht0 : 0 < (t : ℝ)) (ht1 : (t : ℝ) < 1) : ∃ g : unitInterval ≃o unitInterval, g s = t := by
  have hls : Real.log s < 0 := Real.log_neg hs0 hs1
  have hlt : Real.log t < 0 := Real.log_neg ht0 ht1
  have hc : 0 < Real.log t / Real.log s := div_pos_of_neg_of_neg hlt hls
  refine ⟨TbeOp5594.iccPow _ hc, Subtype.ext ?_⟩
  change (s : ℝ) ^ (Real.log t / Real.log s) = t
  rw [Real.rpow_def_of_pos hs0, mul_div_cancel₀ _ hls.ne, Real.exp_log ht0]

/-- Every nontrivial closed interval of the open long ray is order-isomorphic to `[0, 1]`. -/
theorem nonempty_orderIso_Icc {l u : OpenLongRay} (h : l < u) :
    Nonempty (Icc l u ≃o unitInterval) := by
  obtain ⟨D, hD, hd⟩ := LongRay.exists_countable_dense l.val u.val
  refine nonempty_orderIso_Icc_of_countable_dense h (D := Subtype.val ⁻¹' D)
    (hD.preimage Subtype.val_injective) fun x y hx hxy hy ↦ ?_
  obtain ⟨d, hdD, hxd, hdy⟩ := hd x.val y.val hx hxy hy
  exact ⟨⟨d, x.property.trans hxd⟩, hdD, hxd, hdy⟩

/-- TBE-OP-5689 holds: the open long ray is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchOpenLongRayHasStronglyLocallyHomogeneous := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨l, u, hxlu, hluW⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hxW)
  refine ⟨Ioo l u, isOpen_Ioo, hxlu, hluW, fun a ha b hb ↦ ?_⟩
  obtain ⟨e⟩ := nonempty_orderIso_Icc (hxlu.1.trans hxlu.2)
  have hl : l ∈ Icc l u := ⟨le_rfl, (hxlu.1.trans hxlu.2).le⟩
  have hu : u ∈ Icc l u := ⟨(hxlu.1.trans hxlu.2).le, le_rfl⟩
  have he0 : e ⟨l, hl⟩ = 0 :=
    le_antisymm ((e.monotone (e.symm 0).property.1).trans_eq (e.apply_symm_apply 0))
      unitInterval.nonneg'
  have he1 : e ⟨u, hu⟩ = 1 :=
    le_antisymm unitInterval.le_one'
      ((e.apply_symm_apply 1).symm.trans_le (e.monotone (e.symm 1).property.2))
  have hmem {z : OpenLongRay} (hz : z ∈ Ioo l u) : z ∈ Icc l u := Ioo_subset_Icc_self hz
  have hpos {z : OpenLongRay} (hz : z ∈ Ioo l u) : 0 < (e ⟨z, hmem hz⟩ : ℝ) := by
    have := e.strictMono (show (⟨l, hl⟩ : Icc l u) < ⟨z, hmem hz⟩ from hz.1)
    rw [he0] at this
    exact this
  have hlt {z : OpenLongRay} (hz : z ∈ Ioo l u) : (e ⟨z, hmem hz⟩ : ℝ) < 1 := by
    have := e.strictMono (show (⟨z, hmem hz⟩ : Icc l u) < ⟨u, hu⟩ from hz.2)
    rw [he1] at this
    exact this
  obtain ⟨g, hg⟩ := exists_orderIso_unitInterval (hpos ha) (hlt ha) (hpos hb) (hlt hb)
  let ψ : Icc l u ≃o Icc l u := e.trans (g.trans e.symm)
  refine ⟨(extend ψ).toHomeomorph, ?_, fun z hz ↦ extend_of_notMem_Ioo ψ hz⟩
  change extendFun ψ a = b
  rw [extendFun_of_mem ψ (hmem ha)]
  simp [ψ, hg]

end TopologyByExample.OpenProblems.Solutions.TbeOp5689

end
end
end _Consolidated_021

-- Source: TbeOp5096.lean
section _Consolidated_022

/-!
# TBE-OP-5096: a non-metrizable Hausdorff space with non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x083NotAbelianHomeomorphismGroupAndNotOpenOrbitHD222CE`,
witnessed by the K-topology `KTopology` (the real line with the topology generated by the usual
open sets and the complement of `K = {1/n}`). It is Hausdorff and not regular (library facts),
hence not metrizable.
Its homeomorphism group is not abelian (`TbeOp5644.disproved`). Its orbits are not all open: a
connected space with open orbits is homogeneous, and a homogeneous σ-compact Hausdorff Baire space
is locally compact (library theorems), while the K-topology is σ-compact, Baire and not locally
compact (a locally compact Hausdorff space is regular).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5096

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5096 holds, witnessed by the K-topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x083NotAbelianHomeomorphismGroupAndNotOpenOrbitHD222CE := by
  have : PreconnectedSpace KTopology := KTopology.preconnectedSpace
  have : BaireSpace KTopology := KTopology.baireSpace
  refine ⟨KTopology, inferInstance, TbeOp5644.disproved,
    fun _ ↦ KTopology.not_regularSpace inferInstance, fun _ ↦ ?_, inferInstance, inferInstance⟩
  have : HomogeneousSpace KTopology := HomeoGroups.openOrbits_connected_homogeneous
  have : LocallyCompactSpace KTopology :=
    PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact
  exact KTopology.not_regularSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5096

end
end _Consolidated_022

-- Source: TbeOp5048.lean
section _Consolidated_023

/-!
# TBE-OP-5048: a T₁ non-metrizable, non-SLH space with uncountable homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x035NotCountableHomeomorphismGroupAndNotStronglH3810D5`,
witnessed by the K-topology `KTopology` (the real line with the topology generated by the usual
open sets and the complement of `K = {1/n}`). It is Hausdorff and not regular (library facts),
hence not metrizable.
Its homeomorphism group is uncountable (`TbeOp5646.disproved`). It is not strongly locally
homogeneous: a strongly locally homogeneous connected T₁ space that is not totally path
disconnected is path connected (a library theorem), and the K-topology is connected, not totally
path disconnected and not path connected (library facts).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5048

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5048 holds, witnessed by the K-topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x035NotCountableHomeomorphismGroupAndNotStronglH3810D5 := by
  have : PreconnectedSpace KTopology := KTopology.preconnectedSpace
  refine ⟨KTopology, inferInstance, TbeOp5646.disproved,
    fun _ ↦ KTopology.not_regularSpace inferInstance, fun _ ↦ ?_, inferInstance, inferInstance⟩
  exact KTopology.not_pathPreconnectedSpace
    (HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected
      KTopology.not_totallyPathDisconnectedSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp5048

end
end _Consolidated_023

-- Source: TbeOp5788.lean
section _Consolidated_024

/-!
# TBE-OP-5788: the uncountable star is not Lindelöf

We prove `¬ FrontierMined.PartialMatchUncountableStarHasLindelof`. In the wedge of `ω₁` unit
intervals with the weak topology, every set of tips of spokes meets each spoke in at most one
point, so it is closed (TBE-OP-5588). The tips thus form an uncountable closed discrete set, which
cannot exist in a Lindelöf space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5788

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  CWStar

/-- TBE-OP-5788: the uncountable star is not Lindelöf. -/
theorem disproved : ¬ FrontierMined.PartialMatchUncountableStarHasLindelof :=
  fun h ↦ not_countable_univ (by
    simpa using (@Sweep29BDiscrete.countable_of_forall_isClosed _ _ h _ fun _ ht ↦
      TbeOp5588.isClosed_of_subset_range_tip ht).preimage
        (TbeOp5588.tip_injective (ι := OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5788

end
end _Consolidated_024

-- Source: HedgehogSweep.lean
section _Consolidated_025

/-!
# The countable metric hedgehog as a Polish witness

The fixed-point obstruction for locally compact, locally connected, noncompact Polish spaces
rules out local compactness. This also rules out homogeneity, since the hedgehog is Baire and
σ-compact, and rules out a real-line embedding by local connectedness. Exchanging two spines
gives a nonidentity homeomorphism, as in the coordinate swap for complete Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HedgehogSweep

open TopologyByExample.Spaces.CountableMetricHedgehog
open PolishSpaces FrontierMined

/-- A noncompact locally connected Polish space with the fixed-point property cannot be
locally compact. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Hedgehog := by
  intro h
  let := isCompletelyMetrizableSpace
  let := separable
  let := locallyConnected
  exact not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact not_compact fpp

/-- TBE-OP-5583. Each of the countably many spines is compact. -/
theorem op5583 : PartialMatchCountableMetricHedgehogHasSigmaCompact :=
  sigmaCompactSpace

/-- TBE-OP-5582. Homogeneity would imply local compactness by the Baire theorem. -/
theorem op5582 : ¬ PartialMatchCountableMetricHedgehogHasHomogeneous := by
  intro h
  let : HomogeneousSpace Hedgehog := h
  let := sigmaCompactSpace
  let := isCompletelyMetrizableSpace
  exact not_locallyCompact homogeneous_sigmaCompact_t2_baire_locallyCompact

/-- TBE-OP-5578. Bihomogeneity would imply homogeneity. -/
theorem op5578 : ¬ PartialMatchCountableMetricHedgehogHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace Hedgehog := h
  exact op5582 bihomogeneous_homogeneous

/-- TBE-OP-5376. The hedgehog is locally connected and has a countable dispersion set. -/
theorem op5376 :
    PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 :=
  ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5581.proved, not_locallyCompact,
    locallyConnected, separable⟩

/-- TBE-OP-5387. The contraction also gives path connectedness. -/
theorem op5387 :
    PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 := by
  let : ContractibleSpace Hedgehog := TbeOp5579.proved
  exact ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5581.proved,
    not_locallyCompact, contractible_pathPreconnected, separable⟩

/-- TBE-OP-5437. The hedgehog is contractible, noncompact and has the fixed-point property. -/
theorem op5437 :
    PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact :=
  ⟨Hedgehog, inferInstance, not_compact, isCompletelyMetrizableSpace, TbeOp5579.proved,
    fpp, separable⟩

private noncomputable def flipSpines (x : E) : E :=
  x + lp.single 1 0 (x 1 - x 0) + lp.single 1 1 (x 0 - x 1)

private theorem flipSpines_apply (x : E) (n : ℕ) :
    flipSpines x n = x (Equiv.swap 0 1 n) := by
  unfold flipSpines
  rw [lp.coeFn_add, lp.coeFn_add, Pi.add_apply, Pi.add_apply, lp.coeFn_single, lp.coeFn_single]
  rcases n with _ | _ | k
  · simp
  · simp
  · simp [Equiv.swap_apply_of_ne_of_ne (by omega : k + 2 ≠ 0) (by omega : k + 2 ≠ 1)]

private theorem not_rigid : ¬ RigidSpace Hedgehog := by
  intro hr
  have hc (n : ℕ) : Continuous (fun x : E ↦ x n) :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 n).continuous
  have hflip : Continuous flipSpines :=
    (continuous_id.add ((lp.isometry_single (p := 1) 0).continuous.comp
      ((hc 1).sub (hc 0)))).add
      ((lp.isometry_single (p := 1) 1).continuous.comp ((hc 0).sub (hc 1)))
  have hmem (x : Hedgehog) : flipSpines x.val ∈ carrier := by
    constructor
    · intro i
      rw [flipSpines_apply]
      exact x.property.1 _
    · intro i j hij
      rw [flipSpines_apply, flipSpines_apply]
      exact x.property.2 _ _ ((Equiv.swap 0 1).injective.ne hij)
  let f : Hedgehog → Hedgehog := fun x ↦ ⟨flipSpines x.val, hmem x⟩
  have hf : Continuous f := (hflip.comp continuous_subtypeVal).subtype_mk _
  have hi : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply lp.ext
    funext n
    change flipSpines (flipSpines x.val) n = x.val n
    rw [flipSpines_apply, flipSpines_apply, Equiv.swap_apply_self]
  let e : Hedgehog ≃ₜ Hedgehog := ⟨hi.toPerm f, hf, hf⟩
  let p : Hedgehog := ⟨lp.single 1 0 1, fun i ↦ by
    by_cases h : i = 0
    · subst i; simp
    · rw [lp.single_apply_ne 1 0 _ h]; exact ⟨le_rfl, zero_le_one⟩, fun i j hij ↦ by
    by_cases h : i = 0
    · exact Or.inr (lp.single_apply_ne _ _ _ (hij.symm.trans_eq h))
    · exact Or.inl (lp.single_apply_ne _ _ _ h)⟩
  have h := congrArg (fun g : Hedgehog ≃ₜ Hedgehog ↦ (g p).val 0) (RigidSpace.out e)
  change flipSpines p.val 0 = p.val 0 at h
  rw [flipSpines_apply] at h
  simp [p] at h

private theorem not_embeddable : ¬ EmbeddableInRealLine Hedgehog := by
  intro h
  let := locallyConnected
  exact not_locallyCompact locallyConnected_embeddableInRealLine_locallyCompact

/-- TBE-OP-5466. An order topology would give a real-line embedding. -/
theorem op5466 :
    PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C := by
  let := separable
  let : FixedPointProperty Hedgehog := fpp
  let : PreconnectedSpace Hedgehog := fixedPointProperty_preconnected
  exact ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5579.proved, TbeOp5581.proved,
    fun h ↦ not_embeddable (connected_linearlyOrderable_separable_embeddableInRealLine h),
    locallyConnected, not_rigid, separable⟩

/-- TBE-OP-5474. The hedgehog has dimension at most one but cannot embed in the line. -/
theorem op5474 :
    PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F :=
  ⟨Hedgehog, inferInstance, isCompletelyMetrizableSpace, TbeOp5579.proved, TbeOp5580.proved,
    not_embeddable, locallyConnected, not_rigid, separable⟩

end TopologyByExample.OpenProblems.Solutions.HedgehogSweep

end
end _Consolidated_025

-- Source: TbeOp5514.lean
section _Consolidated_026

/-!
# Rational translations of the oscillatory graph and Polish frontier witnesses

Rational horizontal translations lift to self-homeomorphisms of the graph. At a rational pole
the translated singular term is a scalar multiple of the original one. Removing the two
singular terms leaves remainders that are continuous at the corresponding poles. In particular,
translation by one has no fixed point.

Now take the square of the graph. Its compact connected subsets project to
singletons in both coordinates. Every countable subset misses some entire horizontal
copy of the graph, which stays connected and nontrivial in the complement. The square
also inherits countable-dimensionality from the graph.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions

open OscillatoryGraph PolishSpaces FrontierMined

namespace OscillatoryTranslations

private theorem continuous_translated_height (a : ℚ) :
    Continuous (fun z : Space ↦ oscillation (projection z + a)) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  have hshift : Continuous (fun z : Space ↦ projection z + a) :=
    continuous_projection.add continuous_const
  by_cases hx : ∃ i, projection p = rational i
  · obtain ⟨i, hi⟩ := hx
    obtain ⟨j, hj⟩ := rational_surjective ((Denumerable.eqv ℚ).symm i + a)
    have hij : rational j = rational i + a := by simpa [rational] using hj
    have hi' : ContinuousAt (remainder i) (projection p) := hi ▸ continuousAt_remainder i
    have hj' : ContinuousAt (remainder j) (projection p + a) := by
      rw [hi, ← hij]
      exact continuousAt_remainder j
    have he (z : Space) : oscillation (projection z + a) =
        (weight j / weight i) * (z.val.2 - remainder i (projection z)) +
          remainder j (projection z + a) := by
      have hy : oscillation (projection z) = z.val.2 := (Set.mem_graphOn.mp z.property).2
      rw [← hy, oscillation_eq_term_add_remainder i (projection z),
        oscillation_eq_term_add_remainder j (projection z + a), add_sub_cancel_right]
      rw [term, term, hij, add_sub_add_right_eq_sub]
      field_simp [(weight_pos i).ne']
    have hrem : ContinuousAt (fun z : Space ↦ remainder i (projection z)) p :=
      hi'.comp continuous_projection.continuousAt
    have hlast : ContinuousAt (fun z : Space ↦ remainder j (projection z + a)) p :=
      hj'.comp (f := fun z : Space ↦ projection z + a) hshift.continuousAt
    have hy : ContinuousAt (fun z : Space ↦ z.val.2) p :=
      (continuous_snd.comp continuous_subtypeVal).continuousAt
    simp_rw [he]
    fun_prop
  · have havoids (j : ℕ) : projection p + a ≠ rational j := by
      intro hj
      obtain ⟨i, hi⟩ := rational_surjective ((Denumerable.eqv ℚ).symm j - a)
      apply hx
      refine ⟨i, ?_⟩
      rw [hi, Rat.cast_sub]
      change projection p = rational j - a
      linarith
    exact (continuousAt_oscillation havoids).comp (f := fun z : Space ↦ projection z + a)
      hshift.continuousAt

private theorem continuous_translate (a : ℚ) :
    Continuous (fun z : Space ↦ point (projection z + a)) := by
  exact ((continuous_projection.add continuous_const).prodMk
    (continuous_translated_height a)).subtype_mk _

/-- Translating the horizontal coordinate by a rational lifts to a homeomorphism of the graph. -/
public noncomputable def translate (a : ℚ) : Space ≃ₜ Space where
  toFun z := point (projection z + a)
  invFun z := point (projection z + (-a : ℚ))
  left_inv z := by simp [point_projection]
  right_inv z := by simp [point_projection]
  continuous_toFun := continuous_translate a
  continuous_invFun := continuous_translate (-a)

/-- Any two rational poles belong to the same homeomorphism orbit. -/
public theorem poles_same_orbit (i j : ℕ) :
    ∃ e : Space ≃ₜ Space, e (point (rational i)) = point (rational j) := by
  refine ⟨translate ((Denumerable.eqv ℚ).symm j - (Denumerable.eqv ℚ).symm i), ?_⟩
  apply projection_injective
  change rational i + ((_ : ℚ) : ℝ) = rational j
  simp [rational]

/-- Translation by one is fixed-point free. -/
public theorem not_fixedPointProperty : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translate 1) (translate 1).continuous
  have he := congrArg projection hp
  change projection p + ((1 : ℚ) : ℝ) = projection p at he
  norm_num at he

end OscillatoryTranslations

/-- The graph is a connected, totally path-disconnected Polish space admitting a
fixed-point-free self-homeomorphism. -/
public theorem TbeOp5398.proved :
    PolishSpacesRowMUA4x046ConnectedAndNotPathConnectedAndTotallyPathDisconneH35F2D0 := by
  have hnp : ¬PathPreconnectedSpace Space := fun h ↦ OscillatoryGraph.not_subsingleton
    ⟨fun a b ↦ TotallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b)⟩
  exact ⟨Space, inferInstance, inferInstance, inferInstance,
    OscillatoryTranslations.not_fixedPointProperty, hnp, inferInstance, inferInstance⟩

private theorem square_punctiform : PunctiformSpace (Space × Space) := by
  let : PunctiformSpace Space := TbeOp5694.proved
  exact prod_punctiform

private theorem square_no_dispersion : ¬HasCountableDispersionSet (Space × Space) := by
  have hnoiso : ¬HasIsolatedPoint Space :=
    fun _ ↦ OscillatoryGraph.not_subsingleton connected_t1_hasIsolatedPoint_subsingleton
  have hntd : ¬TotallyDisconnectedSpace Space :=
    fun _ ↦ OscillatoryGraph.not_subsingleton subsingleton_of_preconnected_totallyDisconnected
  exact prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hnoiso hntd

private theorem square_countable_dimensional : CountableDimensionalSpace (Space × Space) := by
  let : CountableDimensionalSpace Space := TbeOp5690.proved
  exact prod_countableDimensional

/-- Each compact connected subset of the square lies in one point, while the complement of
any countable set contains a whole nontrivial connected slice. -/
public theorem TbeOp5514.proved :
    PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet :=
  ⟨Space × Space, inferInstance, inferInstance, inferInstance, square_no_dispersion,
    square_punctiform, inferInstance⟩

/-- The countable-dimensional square realizes the corresponding Polish-space row. -/
public theorem TbeOp5478.proved :
    PolishSpacesRowMUA3x127PunctiformAndNotHasCountableDispersionSetAndCountaH580848 :=
  ⟨Space × Space, inferInstance, inferInstance, square_countable_dimensional,
    square_no_dispersion, square_punctiform, inferInstance⟩

/-- Countable-dimensionality of a separable metric space gives weak infinite-dimensionality. -/
public theorem TbeOp5435.proved :
    PolishSpacesRowMUA3x083PunctiformAndNotHasCountableDispersionSetAndWeaklyH2686FE := by
  let := square_countable_dimensional
  exact ⟨Space × Space, inferInstance, inferInstance, square_no_dispersion, square_punctiform,
    inferInstance, countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩

/-- The original graph is connected and punctiform and contains two disjoint nondegenerate
connected subspaces above disjoint open intervals. -/
public theorem TbeOp5459.proved :
    PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform :=
  ⟨Space, inferInstance, not_biconnectedSpace, inferInstance, inferInstance, TbeOp5694.proved,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_026

-- Source: TbeOp0336/Baire.lean
section _Consolidated_027

/-!
# A patch with separated fibers and a clopen refinement

Baire category supplies the patch. A compactness argument lets us exclude far
collisions on an entire clopen neighborhood of a component.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y}

/-- Quantitative separation of the two points in a fiber. -/
def Gap (f : X → Y) (ε : ℝ) (z : Y) : Prop :=
  ∀ x y, f x = z → f y = z → x ≠ y → ε ≤ dist x y

omit [CompactSpace X] [TopologicalSpace Y] [T2Space Y] in
private theorem far_iff (h : IsExactlyKToOne 2 f) (ε : ℝ) (he : 0 < ε) (z : Y) :
    Gap f ε z ↔ ∃ x y, f x = z ∧ f y = z ∧ ε ≤ dist x y := by
  constructor
  · intro hg
    obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z
    exact ⟨x, y, hx, hy, hg _ _ hx hy hxy⟩
  · rintro ⟨x, y, hx, hy, hd⟩ a b ha hb hab
    have hxy : x ≠ y := dist_pos.mp (he.trans_le hd)
    rcases pair_unique h hxy (hy.trans hx.symm) (ha.trans hx.symm) with rfl | rfl <;>
      rcases pair_unique h hxy (hy.trans hx.symm) (hb.trans hx.symm) with rfl | rfl <;>
      first | contradiction | exact hd | rwa [dist_comm]

private theorem closed_gap (hf : Continuous f) (h : IsExactlyKToOne 2 f)
    (ε : ℝ) (he : 0 < ε) : IsClosed {z | Gap f ε z} := by
  let C : Set (X × X) := {w | f w.1 = f w.2} ∩ {w | ε ≤ dist w.1 w.2}
  have hc : IsClosed C := (isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)).inter
    (isClosed_le continuous_const continuous_dist)
  have eq : {z | Gap f ε z} = (f ∘ Prod.fst) '' C := by
    ext z
    rw [mem_ofPred_eq, far_iff h ε he]
    constructor
    · rintro ⟨x, y, hx, hy, hd⟩
      exact ⟨(x, y), ⟨hx.trans hy.symm, hd⟩, hx⟩
    · rintro ⟨⟨x, y⟩, ⟨hx, hd⟩, heq⟩
      exact ⟨x, y, heq, hx.symm.trans heq, hd⟩
  rw [eq]
  exact (hc.isCompact.image (hf.comp continuous_fst)).isClosed

/-- A relatively open patch of a compact set has a common positive gap. -/
theorem patch [CompactSpace Y] (hf : Continuous f) (h : IsExactlyKToOne 2 f)
    {K : Set Y} (hk : Reduced f K) :
    ∃ (ε : ℝ) (V W : Set Y), 0 < ε ∧ IsOpen V ∧ IsOpen W ∧ (K ∩ W).Nonempty ∧
      closure W ⊆ V ∧ ∀ z ∈ K ∩ V, Gap f ε z := by
  let := isCompact_iff_compactSpace.mp hk.closed.isCompact
  let := hk.conn.1.to_subtype
  let C (n : ℕ) : Set K := Subtype.val ⁻¹' {z | Gap f (1 / (n + 1 : ℝ)) z}
  have hc (n) : IsClosed (C n) :=
    (closed_gap hf h _ (by positivity)).preimage continuous_subtypeVal
  have cov : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun z => mem_iUnion.mpr ?_
    obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z.val
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hxy)
    exact ⟨n, (far_iff h _ (by positivity : (0 : ℝ) < 1 / (n + 1)) _).mpr
      ⟨x, y, hx, hy, hn.le⟩⟩
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hc cov
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := C n))
  have hzv : z.val ∈ V := (show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz)
  obtain ⟨F, hf', cf, hfv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hzv)
  refine ⟨1 / (n + 1), V, interior F, by positivity, hv, isOpen_interior,
    ⟨z.val, z.property, mem_interior_iff_mem_nhds.mpr hf'⟩,
    (closure_minimal interior_subset cf).trans hfv, ?_⟩
  rintro y ⟨hy, hyv⟩
  exact interior_subset (show (⟨y, hy⟩ : K) ∈ interior (C n) from he ▸
    (show (⟨y, hy⟩ : K) ∈ Subtype.val ⁻¹' V from hyv))

/-- If a compact component contains no pair from a closed relation then a clopen
neighborhood of it still avoids that relation. -/
theorem clopen_square {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    {R : Set (Z × Z)} (hr : IsClosed R) (z : Z)
    (h : ∀ a ∈ connectedComponent z, ∀ b ∈ connectedComponent z, (a, b) ∉ R) :
    ∃ U : Set Z, IsClopen U ∧ z ∈ U ∧ ∀ a ∈ U, ∀ b ∈ U, (a, b) ∉ R := by
  let I := {s : Set Z // IsClopen s ∧ z ∈ s}
  let : Nonempty I := ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
  let V (s : I) := s.val ×ˢ s.val
  have hd : Directed (· ⊇ ·) V := by
    intro s t
    exact ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1, s.property.2, t.property.2⟩,
      fun _ h => ⟨h.1.1, h.2.1⟩, fun _ h => ⟨h.1.2, h.2.2⟩⟩
  have hc (s : I) : IsClosed (V s) := s.property.1.1.prod s.property.1.1
  have hu : (⋂ i, V i) ⊆ Rᶜ := by
    rintro ⟨a, b⟩ hab
    refine h a ?_ b ?_ <;> rw [connectedComponent_eq_iInter_isClopen]
    · exact mem_iInter.mpr fun i => (mem_iInter.mp hab i).1
    · exact mem_iInter.mpr fun i => (mem_iInter.mp hab i).2
  obtain ⟨s, hs⟩ := exists_subset_nhds_of_isCompact' hd (fun i => (hc i).isCompact) hc
    (hr.isOpen_compl.mem_nhdsSet.mpr hu)
  exact ⟨s.val, s.property.1, s.property.2, fun _ ha _ hb => hs ⟨ha, hb⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_027

-- Source: ScottBool/Basic.lean
section _Consolidated_028

/-!
# Complete Boolean algebras with a countable vanishing base have non-sober Scott squares

Following Xi, Shen and Zhao (*The complete Boolean algebra of regular open subsets in the real
line is not sober*, arXiv:2608.00408, preprint, Section 3), a complete Boolean algebra `B` has
the *countable vanishing-base property* (`HasCountableVanishingBase`) if there are nonzero
elements `g₀, g₁, …`, below every nonzero element of `B` some `gₙ`, and below each `gₙ` a
decreasing sequence of nonzero elements with meet `0`.

* `exists_mem_compl_mem` (their Theorem 3.3): in such an algebra, any two nonempty Scott-open sets
  `U`, `V` contain complementary elements `u ∈ U`, `uᶜ ∈ V`.
* `scottClosed_diag` (Proposition 3.4): in any complete Boolean algebra `B`, the set
  `Δ = {(p, q) | p ⊓ q = ⊥}` is Scott closed in `B × B`.
* `ordIrred_diag` (Theorem 3.5): if `B` has the vanishing-base property, `Δ` is irreducible.
* `exists_not_le_of_mem_diag` (Proposition 3.6): if `B` is nontrivial, `Δ` has no greatest
  element, so it is not the closure of a point.
* `not_isSoberSpace_of_orderIso`: hence every poset order isomorphic to `B × B`, with any
  topology satisfying the catalogue's definition of the Scott topology, is not sober.

The proofs follow the paper. In Theorem 3.3 we work with the complements `cₙ = bₙᶜ` of the
paper's sequence `bₙ`, which lie in `U` itself, so the dual Scott topology is not needed.

The arXiv version (v1) of the paper of Xi, Shen and Zhao was read directly in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

section Algebra

variable {B : Type*} [CompleteBooleanAlgebra B]

/-- The countable vanishing-base property of a complete Boolean algebra (Xi–Shen–Zhao,
Definition 3.1): a sequence `g` of nonzero elements, order dense among the nonzero elements,
with a decreasing sequence of nonzero elements below each `g n` whose meet is `⊥`. -/
def HasCountableVanishingBase (B : Type*) [CompleteBooleanAlgebra B] : Prop :=
  ∃ g : ℕ → B, (∀ n, g n ≠ ⊥) ∧ (∀ b, b ≠ ⊥ → ∃ n, g n ≤ b) ∧
    ∀ n, ∃ a : ℕ → B, Antitone a ∧ (∀ j, a j ≠ ⊥) ∧ (∀ j, a j ≤ g n) ∧ ⨅ j, a j = ⊥

/-- Meeting with a fixed element preserves least upper bounds. -/
theorem isLUB_inf_image {d : Set B} {s : B} (hs : IsLUB d s) (p : B) :
    IsLUB ((p ⊓ ·) '' d) (p ⊓ s) := by
  rw [← hs.sSup_eq, inf_sSup_eq, ← sSup_image]
  exact isLUB_sSup _

/-- One step of the recursion of Theorem 3.3: if `c` lies in a Scott-open set `U` and `a` is a
decreasing sequence with meet `⊥`, then some `c ⊓ (a j)ᶜ` lies in `U`. -/
theorem exists_inf_compl_mem {U : Set B} (hU : DirSupInacc U) {c : B} (hc : c ∈ U)
    {a : ℕ → B} (ha : Antitone a) (ha0 : ⨅ j, a j = ⊥) : ∃ j, c ⊓ (a j)ᶜ ∈ U := by
  have hmono : Monotone fun j ↦ c ⊓ (a j)ᶜ := fun i j hij ↦
    inf_le_inf_left c (compl_le_compl (ha hij))
  have hlub : IsLUB (range fun j ↦ c ⊓ (a j)ᶜ) c := by
    have hsup : (⨆ j, c ⊓ (a j)ᶜ) = c := by
      rw [← inf_iSup_eq, ← compl_iInf, ha0, compl_bot, inf_top_eq]
    have := isLUB_iSup (f := fun j ↦ c ⊓ (a j)ᶜ)
    rwa [hsup] at this
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hU (range_nonempty _) (directedOn_range.2 hmono.directed_le)
    hlub hc
  exact ⟨j, hj⟩

/-- **Xi–Shen–Zhao, Theorem 3.3.** In a complete Boolean algebra with the countable
vanishing-base property, any two nonempty Scott-open sets contain complementary elements. -/
theorem exists_mem_compl_mem (hB : HasCountableVanishingBase B) {U V : Set B}
    (hU : IsUpperSet U) (hU' : DirSupInacc U) (hUne : U.Nonempty)
    (hV : IsUpperSet V) (hV' : DirSupInacc V) (hVne : V.Nonempty) :
    ∃ u ∈ U, uᶜ ∈ V := by
  obtain ⟨g, -, hgd, ha⟩ := hB
  choose a ha_anti ha_ne ha_le ha_inf using ha
  have htopU : (⊤ : B) ∈ U := by
    obtain ⟨x, hx⟩ := hUne; exact hU le_top hx
  have htopV : (⊤ : B) ∈ V := by
    obtain ⟨x, hx⟩ := hVne; exact hV le_top hx
  have step : ∀ n, ∀ c : B, c ∈ U → ∃ j, c ⊓ (a n j)ᶜ ∈ U := fun n c hc ↦
    exists_inf_compl_mem hU' hc (ha_anti n) (ha_inf n)
  choose J hJ using step
  -- the decreasing sequence `c n` of elements of `U` (complements of the paper's `bₙ`)
  let c : ℕ → {x : B // x ∈ U} := fun n ↦ Nat.rec ⟨⊤, htopU⟩
    (fun n x ↦ ⟨x.val ⊓ (a n (J n x.val x.prop))ᶜ, hJ n x.val x.prop⟩) n
  have hc_succ : ∀ n, (c (n + 1)).val = (c n).val ⊓ (a n (J n (c n).val (c n).prop))ᶜ :=
    fun _ ↦ rfl
  have hc_anti : Antitone fun n ↦ (c n).val := antitone_nat_of_succ_le fun n ↦ by
    rw [hc_succ]; exact inf_le_left
  have hinf : ⨅ n, (c n).val = ⊥ := by
    by_contra hne
    obtain ⟨m, hm⟩ := hgd _ hne
    set j := J m (c m).val (c m).prop
    have h1 : a m j ≤ (c (m + 1)).val :=
      (ha_le m j).trans (hm.trans (iInf_le (fun n ↦ (c n).val) (m + 1)))
    have h2 : (c (m + 1)).val ≤ (a m j)ᶜ := by rw [hc_succ]; exact inf_le_right
    exact ha_ne m j (le_compl_self.1 (h1.trans h2))
  have hmono : Monotone fun n ↦ (c n).valᶜ := fun i j hij ↦ compl_le_compl (hc_anti hij)
  have hlub : IsLUB (range fun n ↦ (c n).valᶜ) ⊤ := by
    have : (⨆ n, (c n).valᶜ) = ⊤ := by rw [← compl_iInf, hinf, compl_bot]
    rw [← this]
    exact isLUB_iSup
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hV' (range_nonempty _) (directedOn_range.2 hmono.directed_le)
    hlub htopV
  exact ⟨(c n).val, (c n).prop, hn⟩

/-- The antidiagonal-type set `Δ = {(p, q) | p ⊓ q = ⊥}` of `B × B`. -/
def diag (B : Type*) [CompleteBooleanAlgebra B] : Set (B × B) := {x | x.fst ⊓ x.snd = ⊥}

theorem mem_diag {x : B × B} : x ∈ diag B ↔ x.fst ⊓ x.snd = ⊥ := Iff.rfl

theorem isLowerSet_diag : IsLowerSet (diag B) := fun _ _ hxy hy ↦
  le_bot_iff.1 ((inf_le_inf hxy.1 hxy.2).trans (le_of_eq hy))

/-- `Δ` is closed under existing directed suprema. -/
theorem dirSupClosed_diag : DirSupClosed (diag B) := by
  intro d hd hne hdir a ha
  have ha' := isLUB_prod.1 ha
  have h1 : a.fst = ⨆ x ∈ d, x.fst := by rw [← ha'.1.sSup_eq, sSup_image]
  have h2 : a.snd = ⨆ x ∈ d, x.snd := by rw [← ha'.2.sSup_eq, sSup_image]
  rw [mem_diag, h1, h2, iSup₂_inf_eq, ← le_bot_iff]
  refine iSup₂_le fun x hx ↦ ?_
  rw [inf_iSup₂_eq]
  refine iSup₂_le fun y hy ↦ ?_
  obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
  exact (inf_le_inf hxz.1 hyz.2).trans (le_of_eq (hd hz))

end Algebra

variable {B : Type} [CompleteBooleanAlgebra B]

/-- **Xi–Shen–Zhao, Proposition 3.4.** `Δ` is Scott closed in `B × B`. -/
theorem scottClosed_diag : ScottClosed (diag B) := ⟨isLowerSet_diag, dirSupClosed_diag⟩

/-- For a Scott-closed `F ⊆ B × B` and `p q : B`, the set of `t` with `(p ⊓ t, q ⊓ t) ∉ F` is
Scott open (the map `t ↦ (p ⊓ t, q ⊓ t)` is Scott continuous). -/
theorem scottOpen_preimage {F : Set (B × B)} (hF : ScottClosed F) (p q : B) :
    IsUpperSet {t : B | (p ⊓ t, q ⊓ t) ∉ F} ∧ DirSupInacc {t : B | (p ⊓ t, q ⊓ t) ∉ F} := by
  refine ⟨fun t t' htt' ht ht' ↦ ht (hF.1 ⟨inf_le_inf_left p htt', inf_le_inf_left q htt'⟩ ht'),
    ?_⟩
  intro d hne hdir s hs hsF
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  have hsub : (fun t ↦ (p ⊓ t, q ⊓ t)) '' d ⊆ F := by
    rintro _ ⟨t, ht, rfl⟩
    by_contra h
    exact (eq_empty_iff_forall_notMem.1 hempty) t ⟨ht, h⟩
  have hmono : Monotone fun t : B ↦ (p ⊓ t, q ⊓ t) := fun t t' h ↦
    ⟨inf_le_inf_left p h, inf_le_inf_left q h⟩
  have hdir' : DirectedOn (· ≤ ·) ((fun t ↦ (p ⊓ t, q ⊓ t)) '' d) :=
    hdir.mono_comp (fun _ _ h ↦ hmono h)
  have hlub : IsLUB ((fun t ↦ (p ⊓ t, q ⊓ t)) '' d) (p ⊓ s, q ⊓ s) := by
    rw [isLUB_prod, image_image, image_image]
    exact ⟨isLUB_inf_image hs p, isLUB_inf_image hs q⟩
  exact hsF (hF.2 hsub (hne.image _) hdir' hlub)

/-- **Xi–Shen–Zhao, Theorem 3.5.** If `B` has the countable vanishing-base property (through
Theorem 3.3), `Δ` is irreducible in the Scott space of `B × B`. -/
theorem ordIrred_diag (hB : HasCountableVanishingBase B) : OrdIrred (diag B) := by
  refine ⟨⟨(⊥, ⊥), inf_bot_eq ⊥⟩, fun F₁ F₂ hF₁ hF₂ hsub ↦ ?_⟩
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨hx, hy⟩ := hcon
  rw [not_subset] at hx hy
  obtain ⟨⟨p, q⟩, hpq, hx⟩ := hx
  obtain ⟨⟨r, s⟩, hrs, hy⟩ := hy
  obtain ⟨hU, hU'⟩ := scottOpen_preimage hF₁ p q
  obtain ⟨hV, hV'⟩ := scottOpen_preimage hF₂ r s
  have h1U : (⊤ : B) ∈ {t : B | (p ⊓ t, q ⊓ t) ∉ F₁} := by simpa using hx
  have h1V : (⊤ : B) ∈ {t : B | (r ⊓ t, s ⊓ t) ∉ F₂} := by simpa using hy
  obtain ⟨u, hu, hv⟩ := exists_mem_compl_mem hB hU hU' ⟨_, h1U⟩ hV hV' ⟨_, h1V⟩
  -- `z = (p ⊓ u, q ⊓ u) ⊔ (r ⊓ uᶜ, s ⊓ uᶜ)` lies in `Δ` but in neither `F₁` nor `F₂`
  set z : B × B := (p ⊓ u ⊔ r ⊓ uᶜ, q ⊓ u ⊔ s ⊓ uᶜ) with hz
  have hpq' : p ⊓ q = ⊥ := hpq
  have hrs' : r ⊓ s = ⊥ := hrs
  have hzΔ : z ∈ diag B := by
    rw [mem_diag, ← le_bot_iff]
    simp only [hz, inf_sup_left, inf_sup_right, sup_le_iff]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · calc p ⊓ u ⊓ (q ⊓ u) ≤ p ⊓ q := inf_le_inf inf_le_left inf_le_left
        _ = ⊥ := hpq'
    · calc r ⊓ uᶜ ⊓ (q ⊓ u) ≤ uᶜ ⊓ u := inf_le_inf inf_le_right inf_le_right
        _ = ⊥ := compl_inf_self u
    · calc p ⊓ u ⊓ (s ⊓ uᶜ) ≤ u ⊓ uᶜ := inf_le_inf inf_le_right inf_le_right
        _ = ⊥ := inf_compl_self u
    · calc r ⊓ uᶜ ⊓ (s ⊓ uᶜ) ≤ r ⊓ s := inf_le_inf inf_le_left inf_le_left
        _ = ⊥ := hrs'
  rcases hsub hzΔ with h | h
  · exact hu (hF₁.1 (show (p ⊓ u, q ⊓ u) ≤ z from ⟨le_sup_left, le_sup_left⟩) h)
  · exact hv (hF₂.1 (show (r ⊓ uᶜ, s ⊓ uᶜ) ≤ z from ⟨le_sup_right, le_sup_right⟩) h)

/-- **Xi–Shen–Zhao, Proposition 3.6.** If `B` is nontrivial, `Δ` has no greatest element. -/
theorem exists_not_le_of_mem_diag [Nontrivial B] :
    ∀ x ∈ diag B, ∃ y ∈ diag B, ¬ y ≤ x := by
  rintro ⟨p, q⟩ hx
  by_contra h
  push Not at h
  have h1 : ((⊤ : B), (⊥ : B)) ≤ (p, q) := h _ (by simp [mem_diag])
  have h2 : ((⊥ : B), (⊤ : B)) ≤ (p, q) := h _ (by simp [mem_diag])
  have hp : p = ⊤ := top_le_iff.1 h1.1
  have hq : q = ⊤ := top_le_iff.1 h2.2
  have hx' : p ⊓ q = ⊥ := hx
  rw [hp, hq, inf_top_eq] at hx'
  exact top_ne_bot hx'

/-- A complete Boolean algebra with the countable vanishing-base property is nontrivial. -/
theorem nontrivial_of_hasCountableVanishingBase (hB : HasCountableVanishingBase B) :
    Nontrivial B := by
  obtain ⟨g, hg, -⟩ := hB
  exact ⟨⟨g 0, ⊥, hg 0⟩⟩

/-- The Scott space of `B × B` is not sober when `B` has the countable vanishing-base
property. -/
theorem not_isSoberSpace_prod (hB : HasCountableVanishingBase B) :
    ¬ @IsSoberSpace (B × B) (scottTop (B × B)) :=
  have := nontrivial_of_hasCountableVanishingBase hB
  not_isSoberSpace_of scottClosed_diag (ordIrred_diag hB) exists_not_le_of_mem_diag

section Transfer

variable {α β : Type} [PartialOrder α] [PartialOrder β]

/-- `scottTop` satisfies the catalogue's definition of the Scott topology. -/
theorem isScottTopology_scottTop : SpmAndArxivSurveys.IsScottTopology (scottTop α) := by
  intro U
  rw [scottTop_eq]
  let _ : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx, fun D hD hdir s hs hsU ↦ h.2 hD hdir hs hsU⟩,
    fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy, fun D hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩

/-- A topology satisfying the catalogue's definition of the Scott topology is `scottTop`. -/
theorem eq_scottTop_of_isScottTopology {t : TopologicalSpace α}
    (ht : SpmAndArxivSurveys.IsScottTopology t) : t = scottTop α := by
  ext U
  rw [ht U, isScottTopology_scottTop U]

/-- Scott-closed sets pull back along order isomorphisms. -/
theorem scottClosed_preimage (e : α ≃o β) {F : Set β} (hF : ScottClosed F) :
    ScottClosed (e ⁻¹' F) := by
  refine ⟨hF.1.preimage e.monotone, fun d hd hne hdir a ha ↦ ?_⟩
  exact hF.2 (image_subset_iff.2 hd) (hne.image _)
    (hdir.mono_comp fun _ _ h ↦ e.monotone h) (e.isLUB_image'.2 ha)

/-- Irreducibility (with respect to Scott-closed sets) pulls back along order isomorphisms. -/
theorem ordIrred_preimage (e : α ≃o β) {F : Set β} (hF : OrdIrred F) : OrdIrred (e ⁻¹' F) := by
  refine ⟨?_, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
  · obtain ⟨x, hx⟩ := hF.1
    exact ⟨e.symm x, by simpa using hx⟩
  · have hsub' : F ⊆ e.symm ⁻¹' F₁ ∪ e.symm ⁻¹' F₂ := fun x hx ↦
      hsub (show e (e.symm x) ∈ F by simpa using hx)
    rcases hF.2 _ _ (scottClosed_preimage e.symm h₁) (scottClosed_preimage e.symm h₂) hsub'
      with h | h
    · exact Or.inl fun x hx ↦ by simpa using h hx
    · exact Or.inr fun x hx ↦ by simpa using h hx

/-- **Main abstract result.** If a poset `α` is order isomorphic to `B × B` for a complete
Boolean algebra `B` with the countable vanishing-base property, no topology on `α` satisfying
the catalogue's definition of the Scott topology is sober. -/
theorem not_isSoberSpace_of_orderIso (hB : HasCountableVanishingBase B) (e : α ≃o B × B)
    {t : TopologicalSpace α} (ht : SpmAndArxivSurveys.IsScottTopology t) :
    ¬ @IsSoberSpace α t := by
  have := nontrivial_of_hasCountableVanishingBase hB
  rw [eq_scottTop_of_isScottTopology ht]
  refine not_isSoberSpace_of (scottClosed_preimage e scottClosed_diag)
    (ordIrred_preimage e (ordIrred_diag hB)) fun x hx ↦ ?_
  obtain ⟨y, hy, hyx⟩ := exists_not_le_of_mem_diag (e x) hx
  exact ⟨e.symm y, by simpa using hy, fun h ↦ hyx (by simpa using e.monotone h)⟩

end Transfer

end TopologyByExample.OpenProblems.Solutions.ScottBool

end
end _Consolidated_028
