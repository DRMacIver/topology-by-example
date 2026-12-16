/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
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
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
public import TopologyByExample.Spaces.RigidTreeProperties
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.MetricRealcompactness
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.WeightBounds

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer001`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedWitnesses/DenseOpenRigidCardinalTree.lean
section _Consolidated_001

/-!
# Witnesses from the rigid cardinal tree with its dense open topology

Retopologise the rigid labelled tree so that its open sets are the dense open sets together with
the empty set. The resulting space is rigid, hyperconnected, $T_1$, anticompact and sequentially
discrete, but it is neither Lindelöf nor sober and its weight exceeds `𝔠`.

A hyperconnected space is strongly connected and preconnected. A sequentially discrete space is
totally path disconnected; since the space is not Lindelöf it has more than one point, so it is
not path connected, and therefore (being preconnected) not locally path connected. A rigid
homogeneous space has at most one point, so the space is not homogeneous. An anticompact space is
well filtered and a $T_1$ space is a d-space.

These facts settle TBE-OP-8997, 9801, 9804, 10050, 10113, 10347, 10472, 10857 and 10892 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.DenseOpenRigidCardinalTree

open FrontierMined TopologyByExample.Spaces

/-- The rigid cardinal tree with its dense open topology, as a carrier for the witnesses below. -/
abbrev X : Type := DenseTree.Y

private theorem not_subsingleton : ¬Subsingleton X := fun _ =>
  DenseTree.not_lindelofSpace inferInstance

private theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace X := fun _ =>
  not_subsingleton TotallyPathDisconnectedSpace.subsingleton

private theorem not_homogeneousSpace : ¬HomogeneousSpace X := fun _ =>
  not_subsingleton PolishSpaces.homogeneous_rigid_subsingleton

/-- TBE-OP-10050: a rigid strongly connected space that is not path connected. -/
theorem op10050 : Curated100Frontier10050 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_pathPreconnectedSpace⟩

/-- TBE-OP-10113: a rigid well-filtered space that is not sober. -/
theorem op10113 : Curated100Frontier10113 :=
  ⟨X, inferInstance, inferInstance, anticompact_wellFilteredSpace, DenseTree.not_soberSpace⟩

/-- TBE-OP-10347: a sequentially discrete strongly connected space of weight greater than `𝔠`. -/
theorem op10347 : Curated100Frontier10347 :=
  ⟨X, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10472: a hyperconnected sequentially discrete space that is not homogeneous. -/
theorem op10472 : Curated100Frontier10472 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_homogeneousSpace⟩

/-- TBE-OP-10857: a hyperconnected rigid space that is not locally path connected. -/
theorem op10857 : Curated100Frontier10857 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ =>
    not_pathPreconnectedSpace pathPreconnectedSpace_of_locallyPathConnectedSpace⟩

/-- TBE-OP-10892: a hyperconnected totally path disconnected space that is not homogeneous. -/
theorem op10892 : Curated100Frontier10892 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_homogeneousSpace⟩

/-- TBE-OP-8997: a rigid d-space that is not sober. -/
theorem op8997 : Curated100Frontier8997 :=
  ⟨X, inferInstance, dSpace_of_t1Space, inferInstance, DenseTree.not_soberSpace⟩

/-- TBE-OP-9801: a hyperconnected rigid space that is not path connected. -/
theorem op9801 : Curated100Frontier9801 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_pathPreconnectedSpace⟩

/-- TBE-OP-9804: a strongly connected totally path disconnected space of weight greater
than `𝔠`. -/
theorem op9804 : Curated100Frontier9804 :=
  ⟨X, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.DenseOpenRigidCardinalTree

end

end _Consolidated_001

-- Source: CuratedWitnesses/PuncturedLargeRigidDyadicContinuum.lean
section _Consolidated_002

/-!
# Witnesses from the punctured large rigid dyadic continuum

The punctured large rigid dyadic continuum is a locally compact Hausdorff space that is arc
connected and locally arc connected, but not countably metacompact. A weakly locally compact
$KC$ space is locally relatively compact, and a countably paracompact space is countably
metacompact.

These facts settle TBE-OP-9199, 9466 and 9725 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace
  TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.PuncturedLargeRigidDyadicContinuum

open FrontierMined TopologyByExample.RigidCubeQuotient.Puncture

/-- The punctured large rigid dyadic continuum, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.RigidCubeQuotient.Puncture.X

attribute [local instance] locallyCompactSpace locallyInjectivelyPathConnectedSpace

private theorem locallyRelativelyCompact : LocallyRelativelyCompactSpace X :=
  have := weaklyLocallyCompactSpace_of_locallyCompactSpace (X := X)
  have := kcSpace_of_t2Space (X := X)
  SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

private theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace X := fun _ =>
  not_countablyMetacompactSpace inferInstance

/-- TBE-OP-9199: a locally arc connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9199 : Curated100Frontier9199 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      locallyRelativelyCompact,
    not_countablyParacompactSpace⟩

/-- TBE-OP-9466: an arc connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9466 : Curated100Frontier9466 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      locallyRelativelyCompact,
      not_countablyParacompactSpace⟩

/-- TBE-OP-9725: a locally connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9725 : Curated100Frontier9725 :=
  ⟨X, inferInstance, inferInstance, locallyRelativelyCompact, not_countablyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.PuncturedLargeRigidDyadicContinuum

end

end _Consolidated_002

-- Source: LargeRealcompact.lean
section _Consolidated_003

/-!
# Realcompact spaces of large cardinality

The discrete double power set of the reals and the Erdős star with this label set
(`DoublePowerSetErdosStar`) have the same cardinality. Iterating the power set preserves
the condition that all countably complete ultrafilters are principal, so both metric
spaces are realcompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LargeRealcompact

open FrontierMined

private abbrev Labels := WithDiscreteTopology (Set (Set ℝ))

private theorem size : #Labels = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]

private theorem large : ¬ #Labels ≤ 2 ^ 𝔠 := by
  rw [size]
  exact (cantor _).not_ge

private theorem labels_realcompact : RealcompactSpace Labels :=
  realcompactSpace_of_metrizable_of_belowMeasurable (BelowMeasurable.double_power size)

private theorem labels_anticompact : AnticompactSpace Labels :=
  ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- The discrete label space answers TBE-OP-8819. -/
theorem op8819 : Curated100Frontier8819 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9659. -/
theorem op9659 : Curated100Frontier9659 :=
  ⟨Labels, inferInstance, isCompletelyMetrizableSpace_of_discreteTopology, labels_realcompact,
    large⟩

/-- The discrete label space answers TBE-OP-9714. -/
theorem op9714 : Curated100Frontier9714 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9760. -/
theorem op9760 : Curated100Frontier9760 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9990. -/
theorem op9990 : Curated100Frontier9990 := by
  obtain ⟨o, ho⟩ := discrete_linearlyOrderable (X := Labels)
  exact ⟨Labels, inferInstance, ⟨o, ho⟩, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10240. -/
theorem op10240 : Curated100Frontier10240 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10241. -/
theorem op10241 : Curated100Frontier10241 :=
  ⟨Labels, inferInstance, labels_realcompact, inferInstance, large⟩

/-- The discrete label space answers TBE-OP-10548. -/
theorem op10548 : Curated100Frontier10548 :=
  ⟨Labels, inferInstance, labels_anticompact, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10688. -/
theorem op10688 : Curated100Frontier10688 :=
  ⟨Labels, inferInstance, CWComplexes.discrete_cwComplexSpace, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10691. -/
theorem op10691 : Curated100Frontier10691 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

private theorem star_biconnected : BiconnectedSpace DoublePowerSetErdosStar := by
  have := DoublePowerSetErdosStar.hasDispersionPoint
  exact inferInstance

/-- The Erdős star over the label space answers TBE-OP-9079. -/
theorem op9079 : Curated100Frontier9079 :=
  ⟨DoublePowerSetErdosStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    DoublePowerSetErdosStar.realcompactSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- The Erdős star over the label space answers TBE-OP-9809. -/
theorem op9809 : Curated100Frontier9809 :=
  ⟨DoublePowerSetErdosStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    DoublePowerSetErdosStar.realcompactSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- The Erdős star over the label space answers TBE-OP-10294. -/
theorem op10294 : Curated100Frontier10294 :=
  ⟨DoublePowerSetErdosStar, inferInstance, star_biconnected,
    DoublePowerSetErdosStar.realcompactSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

end TopologyByExample.OpenProblems.Solutions.LargeRealcompact

end

end _Consolidated_003

-- Source: TbeOp6651/Tree.lean
section _Consolidated_004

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

end _Consolidated_004

-- Source: TbeOp6697/Middle.lean
section _Consolidated_005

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

end _Consolidated_005
