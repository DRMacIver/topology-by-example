/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6697
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.WeakConvergence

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

private theorem no_small_cardinality : ¬Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rw [cardinality]
  have h : Cardinal.mk (Set (Set ℝ)) ≤ Cardinal.mk Index :=
    Cardinal.mk_le_of_injective (f := fun x ↦ ((0 : ℝ), x)) (fun _ _ e ↦ congrArg Prod.snd e)
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real] at h
  exact ((Cardinal.cantor _).trans_le h).not_ge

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid, no_lindelof⟩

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid, no_separable⟩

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid, no_ccc⟩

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid, no_weightAtMostC⟩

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid, no_small_cardinality⟩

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_perfectlyNormal, no_tight⟩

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
  ⟨X, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_submetrizable, no_tight⟩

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
