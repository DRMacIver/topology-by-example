/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6671
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.UniqueSequentialLimits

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
