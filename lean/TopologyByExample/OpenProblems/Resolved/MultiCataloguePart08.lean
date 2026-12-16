/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.Spaces.CocountableRealCone
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.ForkTips
public import TopologyByExample.Spaces.IntegerGroup
public import TopologyByExample.Spaces.ListDispersion
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPGroup
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.BiconnectedStrong
import TopologyByExample.Theorems.BingMetrization
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DyadicCardinalCriteria
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.FullNormalCountableParacompact
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KCSquareLocal
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathsWithoutSequences
import TopologyByExample.Theorems.PerfectCardinality
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueSequentialPaths
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.WellFilteredKC

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart08`

Consolidated from 22 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp6663/PunctureCases.lean
section _Consolidated_001

/-!
# Covering and separation problems settled by the punctured interval quotient

The same puncture of a rigid dyadic continuum supplies these examples. Its distinguished
unit vectors show that it is neither normal nor countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663

open FrontierMined RigidCubeQuotient.Puncture

private theorem no_countablyCompact : ¬CountablyCompactSpace X :=
  fun _ ↦ not_limitPointCompact limitPointCompact_of_countablyCompactSpace

private theorem no_para : ¬ParacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem no_fully : ¬FullyT4Space X :=
  fun _ ↦ not_normalSpace inferInstance

private theorem no_lindelof : ¬LindelofSpace X :=
  fun _ ↦ no_para paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem no_sigma : ¬SigmaCompactSpace X :=
  fun _ ↦ no_lindelof inferInstance

private theorem no_countablyPara : ¬CountablyParacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem no_meta : ¬MetacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem local_rel : LocallyRelativelyCompactSpace X :=
  have : LocallyCompactSpace X := locallyCompactSpace
  inferInstance

/-- TBE-OP-7859 follows from the punctured interval quotient. -/
theorem op7859 : Curated100Frontier7859 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, not_limitPointCompact⟩

/-- TBE-OP-7872 follows from the punctured interval quotient. -/
theorem op7872 : Curated100Frontier7872 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_countablyCompact⟩

/-- TBE-OP-8026 follows from the punctured interval quotient. -/
theorem op8026 : Curated100Frontier8026 :=
  ⟨X, inferInstance, rigidSpace, no_para, not_separableSpace⟩

/-- TBE-OP-8149 follows from the punctured interval quotient. -/
theorem op8149 : Curated100Frontier8149 :=
  ⟨X, inferInstance, rigidSpace, no_fully, not_separableSpace⟩

/-- TBE-OP-8244 follows from the punctured interval quotient. -/
theorem op8244 : Curated100Frontier8244 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_sigma⟩

/-- TBE-OP-8245 follows from the punctured interval quotient. -/
theorem op8245 : Curated100Frontier8245 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, fun h ↦ no_sigma h.1⟩

/-- TBE-OP-8528 follows from the punctured interval quotient. -/
theorem op8528 : Curated100Frontier8528 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_lindelof⟩

/-- TBE-OP-8828 follows from the punctured interval quotient. -/
theorem op8828 : Curated100Frontier8828 :=
  ⟨X, inferInstance, rigidSpace, not_countablyMetacompactSpace, not_separableSpace⟩

/-- TBE-OP-8933 follows from the punctured interval quotient. -/
theorem op8933 : Curated100Frontier8933 :=
  ⟨X, inferInstance, rigidSpace, no_countablyPara, not_separableSpace⟩

/-- TBE-OP-8938 follows from the punctured interval quotient. -/
theorem op8938 : Curated100Frontier8938 :=
  ⟨X, inferInstance, rigidSpace, no_meta, not_separableSpace⟩

/-- TBE-OP-9667 follows from the punctured interval quotient. -/
theorem op9667 : Curated100Frontier9667 :=
  ⟨X, inferInstance, rigidSpace, not_normalSpace, not_separableSpace⟩

/-- TBE-OP-9968 follows from the punctured interval quotient. -/
theorem op9968 : Curated100Frontier9968 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, not_normalSpace⟩

/-- TBE-OP-10065 follows from the punctured interval quotient. -/
theorem op10065 : Curated100Frontier10065 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_para⟩

/-- TBE-OP-10107 follows from the punctured interval quotient. -/
theorem op10107 : Curated100Frontier10107 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_para⟩

/-- TBE-OP-10197 follows from the punctured interval quotient. -/
theorem op10197 : Curated100Frontier10197 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, not_countablyMetacompactSpace⟩

/-- TBE-OP-10198 follows from the punctured interval quotient. -/
theorem op10198 : Curated100Frontier10198 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_fully⟩

/-- TBE-OP-10253 follows from the punctured interval quotient. -/
theorem op10253 : Curated100Frontier10253 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace,
      not_countablyMetacompactSpace⟩

/-- TBE-OP-10257 follows from the punctured interval quotient. -/
theorem op10257 : Curated100Frontier10257 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_fully⟩

/-- TBE-OP-10284 follows from the punctured interval quotient. -/
theorem op10284 : Curated100Frontier10284 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_countablyPara⟩

/-- TBE-OP-10285 follows from the punctured interval quotient. -/
theorem op10285 : Curated100Frontier10285 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      rigidSpace, no_meta⟩

/-- TBE-OP-10339 follows from the punctured interval quotient. -/
theorem op10339 : Curated100Frontier10339 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_meta⟩

/-- TBE-OP-10385 follows from the punctured interval quotient. -/
theorem op10385 : Curated100Frontier10385 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, no_countablyPara⟩

/-- TBE-OP-10762 follows from the punctured interval quotient. -/
theorem op10762 : Curated100Frontier10762 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      rigidSpace, not_normalSpace⟩

/-- TBE-OP-10763 follows from the punctured interval quotient. -/
theorem op10763 : Curated100Frontier10763 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_para⟩

/-- TBE-OP-11006 follows from the punctured interval quotient. -/
theorem op11006 : Curated100Frontier11006 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_meta⟩

/-- TBE-OP-11057 follows from the punctured interval quotient. -/
theorem op11057 : Curated100Frontier11057 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_countablyPara⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663

end
end _Consolidated_001

-- Source: TbeOp6664/CoarserMetric.lean
section _Consolidated_002

/-!
# Further properties of the biconnected subgroup of a product of planes

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric

open FrontierMined BiconnectedGroups

private theorem closed_markers :
    ∃ s : Set Example, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  obtain ⟨p, hp, hcl, hd⟩ := closed_discrete_example
  exact ⟨range p, hcl, isDiscrete_iff_discreteTopology.mpr hd,
    by rw [Cardinal.mk_range_eq p hp, Cardinal.mk_real]⟩

private theorem has_biconnected : BiconnectedSpace Example := inferInstance

private theorem has_submetrizable : SubmetrizableSpace Example := inferInstance

private theorem no_metrizable : ¬(MetrizableSpace Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem has_separable : SeparableSpace Example := inferInstance

private theorem no_normal : ¬(NormalSpace Example) :=
  not_normalSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_fullyT4 : ¬(FullyT4Space Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space Example ∧ T1Space Example) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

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

private theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Example :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Example :=
  completelyRegularSpace_of_admitsGroup

private theorem has_cardinalityAtMost2ToC : Cardinal.mk Example ≤ 2 ^ Cardinal.continuum :=
  cardinalityContinuum_atMost cardinal_example

private theorem has_realcompact : RealcompactSpace Example := by
  have := has_completelyRegular
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    has_cardinalityAtMost2ToC

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_sequential : ¬(SequentialSpace Example) := by
  intro h
  apply not_countablyTight_example
  exact CompactHausdorff.sequential_countablyTight

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Example) := by
  intro h
  apply no_sequential
  exact inferInstance

private theorem no_countableExtent : ¬(∀ s : Set Example, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  not_countableExtent_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_lindelof : ¬(LindelofSpace Example) := by
  intro h
  apply no_countableExtent
  exact countableExtent_of_lindelofSpace

private theorem no_metacompact : ¬(MetacompactSpace Example) := by
  intro h
  apply no_lindelof
  exact lindelofSpace_of_separableSpace_of_metacompactSpace

/-- TBE-OP-7900 follows from the biconnected subgroup of a product of planes. -/
theorem op7900 : Curated100Frontier7900 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_metrizable⟩

/-- TBE-OP-7987 follows from the biconnected subgroup of a product of planes. -/
theorem op7987 : Curated100Frontier7987 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_fullyNormal⟩

/-- TBE-OP-8134 follows from the biconnected subgroup of a product of planes. -/
theorem op8134 : Curated100Frontier8134 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_hereditarilyParacompact⟩

/-- TBE-OP-8225 follows from the biconnected subgroup of a product of planes. -/
theorem op8225 : Curated100Frontier8225 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_fullyNormal⟩

/-- TBE-OP-8339 follows from the biconnected subgroup of a product of planes. -/
theorem op8339 : Curated100Frontier8339 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_hereditarilyParacompact⟩

/-- TBE-OP-8550 follows from the biconnected subgroup of a product of planes. -/
theorem op8550 : Curated100Frontier8550 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_perfectlyNormal⟩

/-- TBE-OP-8668 follows from the biconnected subgroup of a product of planes. -/
theorem op8668 : Curated100Frontier8668 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_normal⟩

/-- TBE-OP-8790 follows from the biconnected subgroup of a product of planes. -/
theorem op8790 : Curated100Frontier8790 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_perfectlyNormal⟩

/-- TBE-OP-8792 follows from the biconnected subgroup of a product of planes. -/
theorem op8792 : Curated100Frontier8792 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-8853 follows from the biconnected subgroup of a product of planes. -/
theorem op8853 : Curated100Frontier8853 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_completelyNormal⟩

/-- TBE-OP-8854 follows from the biconnected subgroup of a product of planes. -/
theorem op8854 : Curated100Frontier8854 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, not_firstCountable_example⟩

/-- TBE-OP-8906 follows from the biconnected subgroup of a product of planes. -/
theorem op8906 : Curated100Frontier8906 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_frechetUrysohn⟩

/-- TBE-OP-9116 follows from the biconnected subgroup of a product of planes. -/
theorem op9116 : Curated100Frontier9116 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_countablyParacompact⟩

/-- TBE-OP-9272 follows from the biconnected subgroup of a product of planes. -/
theorem op9272 : Curated100Frontier9272 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_normal⟩

/-- TBE-OP-9319 follows from the biconnected subgroup of a product of planes. -/
theorem op9319 : Curated100Frontier9319 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable,
    no_fullyNormal⟩

/-- TBE-OP-9321 follows from the biconnected subgroup of a product of planes. -/
theorem op9321 : Curated100Frontier9321 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_countablyParacompact⟩

/-- TBE-OP-9322 follows from the biconnected subgroup of a product of planes. -/
theorem op9322 : Curated100Frontier9322 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_metacompact⟩

/-- TBE-OP-9377 follows from the biconnected subgroup of a product of planes. -/
theorem op9377 : Curated100Frontier9377 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_completelyNormal⟩

/-- TBE-OP-9378 follows from the biconnected subgroup of a product of planes. -/
theorem op9378 : Curated100Frontier9378 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_metacompact⟩

/-- TBE-OP-9379 follows from the biconnected subgroup of a product of planes. -/
theorem op9379 : Curated100Frontier9379 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_sequential⟩

/-- TBE-OP-9516 follows from the biconnected subgroup of a product of planes. -/
theorem op9516 : Curated100Frontier9516 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_frechetUrysohn⟩

/-- TBE-OP-9555 follows from the biconnected subgroup of a product of planes. -/
theorem op9555 : Curated100Frontier9555 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, not_countablyTight_example⟩

/-- TBE-OP-9834 follows from the biconnected subgroup of a product of planes. -/
theorem op9834 : Curated100Frontier9834 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_sequential⟩

/-- TBE-OP-10004 follows from the biconnected subgroup of a product of planes. -/
theorem op10004 : Curated100Frontier10004 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable,
    no_countablyParacompact⟩

/-- TBE-OP-10070 follows from the biconnected subgroup of a product of planes. -/
theorem op10070 : Curated100Frontier10070 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, not_countablyTight_example⟩

/-- TBE-OP-10273 follows from the biconnected subgroup of a product of planes. -/
theorem op10273 : Curated100Frontier10273 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable,
    no_metacompact⟩

/-- TBE-OP-10421 follows from the biconnected subgroup of a product of planes. -/
theorem op10421 : Curated100Frontier10421 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable, no_normal⟩

/-- TBE-OP-11049 follows from the biconnected subgroup of a product of planes. -/
theorem op11049 : Curated100Frontier11049 :=
  ⟨Example, inferInstance, has_separable, has_submetrizable, not_countablyTight_example⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric

end
end _Consolidated_002

-- Source: TbeOp6664/ConsequencesOfGroup.lean
section _Consolidated_003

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

end
end _Consolidated_003

-- Source: TbeOp6680.lean
section _Consolidated_004

/-!
# Paths and local arc connectedness without injective convergent sequences

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6680

open FrontierMined Set

attribute [local instance] kcSpace_of_t2Space paracompactSpace_of_pseudoMetrizableSpace

/-- TBE-OP-6680. A locally arc-connected space without injective convergent sequences
is discrete, so compact subsets are finite. -/
theorem op6680 : ¬ Curated100Frontier6680 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- TBE-OP-7405. A locally arc-connected space without injective convergent sequences
is discrete, so perfect normality holds. -/
theorem op7405 : ¬ Curated100Frontier7405 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7517. A locally arc-connected space without injective convergent sequences
is discrete, so complete regularity holds. -/
theorem op7517 : ¬ Curated100Frontier7517 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7520. A locally arc-connected space without injective convergent sequences
is discrete, so the singleton cover gives point-star refinements. -/
theorem op7520 : ¬ Curated100Frontier7520 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7521. A locally arc-connected space without injective convergent sequences
is discrete, so every subspace is paracompact. -/
theorem op7521 : ¬ Curated100Frontier7521 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h ⟨fun _ ↦ inferInstance⟩

/-- TBE-OP-7648. A locally arc-connected space without injective convergent sequences
is discrete, so paracompactness holds. -/
theorem op7648 : ¬ Curated100Frontier7648 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7649. A locally arc-connected space without injective convergent sequences
is discrete, so regularity holds. -/
theorem op7649 : ¬ Curated100Frontier7649 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7661. A locally arc-connected space without injective convergent sequences
is discrete, so sobriety holds. -/
theorem op7661 : ¬ Curated100Frontier7661 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h soberSpace_of_t2Space

/-- TBE-OP-7796. A locally arc-connected space without injective convergent sequences
is discrete, so countable paracompactness holds. -/
theorem op7796 : ¬ Curated100Frontier7796 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7803. A locally arc-connected space without injective convergent sequences
is discrete, so metacompactness holds. -/
theorem op7803 : ¬ Curated100Frontier7803 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7813. A locally arc-connected space without injective convergent sequences
is discrete, so complete normality holds. -/
theorem op7813 : ¬ Curated100Frontier7813 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7816. A locally arc-connected space without injective convergent sequences
is discrete, so local compactness holds. -/
theorem op7816 : ¬ Curated100Frontier7816 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7928. A locally arc-connected space without injective convergent sequences
is discrete, so there can be no copy of βℕ. -/
theorem op7928 : ¬ Curated100Frontier7928 := by
  rintro ⟨X, t, hb, ha, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat (X := X)
    ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- TBE-OP-7932. A locally arc-connected space without injective convergent sequences
is discrete, so countable metacompactness holds. -/
theorem op7932 : ¬ Curated100Frontier7932 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7934. A locally arc-connected space without injective convergent sequences
is discrete, so the specialisation order gives a d-space. -/
theorem op7934 : ¬ Curated100Frontier7934 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h dSpace_of_t1Space

/-- TBE-OP-7938. A locally arc-connected space without injective convergent sequences
is discrete, so tightness is countable. -/
theorem op7938 : ¬ Curated100Frontier7938 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h CompactHausdorff.sequential_countablyTight

/-- TBE-OP-7941. A locally arc-connected space without injective convergent sequences
is discrete, so every point has an open neighbourhood with compact closure. -/
theorem op7941 : ¬ Curated100Frontier7941 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_r1Space

/-- TBE-OP-7942. A locally arc-connected space without injective convergent sequences
is discrete, so countable intersections of open sets are open. -/
theorem op7942 : ¬ Curated100Frontier7942 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7943. A locally arc-connected space without injective convergent sequences
is discrete, so singletons witness radiality. -/
theorem op7943 : ¬ Curated100Frontier7943 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h CompactHausdorff.frechetUrysohn_radial

/-- TBE-OP-8082. A locally arc-connected space without injective convergent sequences
is discrete, so well-filteredness holds. -/
theorem op8082 : ¬ Curated100Frontier8082 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h wellFilteredSpace_of_kcSpace

/-- TBE-OP-8089. A locally arc-connected space without injective convergent sequences
is discrete, so compact saturated sets have compact intersections. -/
theorem op8089 : ¬ Curated100Frontier8089 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h coherentSpace_of_kcSpace

/-- TBE-OP-8094. A locally arc-connected space without injective convergent sequences
is discrete, so normality holds. -/
theorem op8094 : ¬ Curated100Frontier8094 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8095. A locally arc-connected space without injective convergent sequences
is discrete, so semiregularity holds. -/
theorem op8095 : ¬ Curated100Frontier8095 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8103. A locally arc-connected space without injective convergent sequences
is discrete, so the space is T₀. -/
theorem op8103 : ¬ Curated100Frontier8103 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8104. A locally arc-connected space without injective convergent sequences
is discrete, so every point has a compact neighbourhood. -/
theorem op8104 : ¬ Curated100Frontier8104 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8109. A locally arc-connected space without injective convergent sequences
is discrete, so the Baire property holds. -/
theorem op8109 : ¬ Curated100Frontier8109 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8110. A locally arc-connected space without injective convergent sequences
is discrete, so core compactness holds. -/
theorem op8110 : ¬ Curated100Frontier8110 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-8119. A locally arc-connected space without injective convergent sequences
is discrete, so the identity witnesses countable dense homogeneity. -/
theorem op8119 : ¬ Curated100Frontier8119 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h PolishSpaces.countableDenseHomogeneous_of_discrete

/-- TBE-OP-8122. A locally arc-connected space without injective convergent sequences
is discrete, so the closure of every open set is open. -/
theorem op8122 : ¬ Curated100Frontier8122 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8943. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op8943 : ¬ Curated100Frontier8943 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9011. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9011 : ¬ Curated100Frontier9011 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9180. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9180 : ¬ Curated100Frontier9180 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9262. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9262 : ¬ Curated100Frontier9262 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9269. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9269 : ¬ Curated100Frontier9269 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9556. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9556 : ¬ Curated100Frontier9556 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9589. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9589 : ¬ Curated100Frontier9589 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9734. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9734 : ¬ Curated100Frontier9734 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9827. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9827 : ¬ Curated100Frontier9827 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9894. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9894 : ¬ Curated100Frontier9894 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-10058. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op10058 : ¬ Curated100Frontier10058 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-10080. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op10080 : ¬ Curated100Frontier10080 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp6680

end
end _Consolidated_004

-- Source: TbeOp6680/Integers.lean
section _Consolidated_005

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

end
end _Consolidated_005

-- Source: TbeOp6680/Tips.lean
section _Consolidated_006

/-!
# Further properties of the fork with nondiscrete tips

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ForkTipsExamples

open FrontierMined ForkTips

private theorem has_anticompact : AnticompactSpace ForkTips := inferInstance

private theorem has_contractible : ContractibleSpace ForkTips := inferInstance

private theorem has_simplyConnected : SimplyConnectedSpace ForkTips := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence ForkTips)
    :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_fixedPointProperty : FixedPointProperty ForkTips := inferInstance

/-- TBE-OP-9224 follows from the fork with nondiscrete tips. -/
theorem op9224 : Curated100Frontier9224 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_contractible, not_locallyConnected⟩

/-- TBE-OP-9551 follows from the fork with nondiscrete tips. -/
theorem op9551 : Curated100Frontier9551 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_simplyConnected, not_locallyConnected⟩

/-- TBE-OP-9592 follows from the fork with nondiscrete tips. -/
theorem op9592 : Curated100Frontier9592 :=
  ⟨ForkTips, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_locallyPathConnected⟩

/-- TBE-OP-9825 follows from the fork with nondiscrete tips. -/
theorem op9825 : Curated100Frontier9825 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_contractible, not_locallyPathConnected⟩

/-- TBE-OP-9848 follows from the fork with nondiscrete tips. -/
theorem op9848 : Curated100Frontier9848 :=
  ⟨ForkTips, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_locallyConnected⟩

/-- TBE-OP-10061 follows from the fork with nondiscrete tips. -/
theorem op10061 : Curated100Frontier10061 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_simplyConnected, not_locallyPathConnected⟩

/-- TBE-OP-10078 follows from the fork with nondiscrete tips. -/
theorem op10078 : Curated100Frontier10078 :=
  ⟨ForkTips, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_locallyPathConnected⟩

/-- TBE-OP-10138 follows from the fork with nondiscrete tips. -/
theorem op10138 : Curated100Frontier10138 :=
  ⟨ForkTips, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_locallyConnected⟩

/-- TBE-OP-10549 follows from the fork with nondiscrete tips. -/
theorem op10549 : Curated100Frontier10549 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_fixedPointProperty, not_ccc⟩

/-- TBE-OP-10699 follows from the fork with nondiscrete tips. -/
theorem op10699 : Curated100Frontier10699 :=
  ⟨ForkTips, inferInstance, has_fixedPointProperty, not_ccc, no_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.ForkTipsExamples

end
end _Consolidated_006

-- Source: TbeOp6683.lean
section _Consolidated_007

/-!
# TBE-OP-6683 and related questions about weak separation

A compact neighbourhood supplies enough of the diagonal to separate two points when
the square is KC. For paths, uniqueness of sequential limits already allows the
extraction of an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683

open FrontierMined

/-! ### Injective paths in KC spaces -/

/-! ### Compact neighbourhoods -/

/-- TBE-OP-6683. A locally relatively compact space with KC square is regular. -/
theorem op6683 : ¬ Curated100Frontier6683 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-6776. A σ-locally compact space with KC square is Hausdorff. -/
theorem op6776 : ¬ Curated100Frontier6776 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  exact hn t2Space_of_weaklyLocallyCompactSpace_of_kcSquare

/-- TBE-OP-7276. A σ-locally compact space with KC square is paracompact. -/
theorem op7276 : ¬ Curated100Frontier7276 := by
  rintro ⟨X, t, hKC, ⟨hσ, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-7670. A σ-locally compact space with KC square is semiregular. -/
theorem op7670 : ¬ Curated100Frontier7670 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-7739. A locally relatively compact space with KC square is semiregular. -/
theorem op7739 : ¬ Curated100Frontier7739 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-8286. A σ-locally compact space with KC square is sober. -/
theorem op8286 : ¬ Curated100Frontier8286 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn soberSpace_of_t2Space

/-- TBE-OP-8288. A σ-locally compact space with KC square is Baire. -/
theorem op8288 : ¬ Curated100Frontier8288 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-8379. A locally relatively compact space with KC square is sober. -/
theorem op8379 : ¬ Curated100Frontier8379 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn soberSpace_of_t2Space

/-- TBE-OP-8381. A locally relatively compact space with KC square is Baire. -/
theorem op8381 : ¬ Curated100Frontier8381 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-! ### Paths in spaces with unique sequential limits -/

attribute [local instance] kcSpace_of_t2Space kcSpace_of_kcSquare
  uniqueSequentialLimitsSpace_of_kcSpace

/-- TBE-OP-8675. An injective path contradicts the cardinal bound. -/
theorem op8675 : ¬ Curated100Frontier8675 := by
  rintro ⟨X, t, h, hUS, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8679. A KC space below the continuum is totally path disconnected. -/
theorem op8679 : ¬ Curated100Frontier8679 := by
  rintro ⟨X, t, h, hKC, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8689. A space with KC square below the continuum is totally path disconnected. -/
theorem op8689 : ¬ Curated100Frontier8689 := by
  rintro ⟨X, t, h, hKC, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8690. A Hausdorff space below the continuum is totally path disconnected. -/
theorem op8690 : ¬ Curated100Frontier8690 := by
  rintro ⟨X, t, h, hT, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8881. Path connectedness and uniqueness of sequential limits give arc connectedness. -/
theorem op8881 : ¬ Curated100Frontier8881 := by
  rintro ⟨X, t, hP, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-8953. A path-connected KC space is arc connected. -/
theorem op8953 : ¬ Curated100Frontier8953 := by
  rintro ⟨X, t, hKC, hP, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-8978. A contractible space with KC square is arc connected. -/
theorem op8978 : ¬ Curated100Frontier8978 := by
  rintro ⟨X, t, hC, hKC, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9073. A contractible KC space is arc connected. -/
theorem op9073 : ¬ Curated100Frontier9073 := by
  rintro ⟨X, t, hC, hKC, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9074. A simply connected space with KC square is arc connected. -/
theorem op9074 : ¬ Curated100Frontier9074 := by
  rintro ⟨X, t, hKC, hS, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9192. A path-connected space with KC square is arc connected. -/
theorem op9192 : ¬ Curated100Frontier9192 := by
  rintro ⟨X, t, hKC, hP, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9421. A locally path-connected space with KC square is locally arc connected. -/
theorem op9421 : ¬ Curated100Frontier9421 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  exact hn (.of_kcSpace
    locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9431. A simply connected KC space is arc connected. -/
theorem op9431 : ¬ Curated100Frontier9431 := by
  rintro ⟨X, t, hKC, hS, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9475. A locally path-connected KC space is locally arc connected. -/
theorem op9475 : ¬ Curated100Frontier9475 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  exact hn (.of_kcSpace
    locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9656. Simple connectedness and unique sequential limits give arc connectedness. -/
theorem op9656 : ¬ Curated100Frontier9656 := by
  rintro ⟨X, t, hS, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-9912. Contractibility and unique sequential limits give arc connectedness. -/
theorem op9912 : ¬ Curated100Frontier9912 := by
  rintro ⟨X, t, hC, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-9962. Unique sequential limits turn local path connectedness into local
arc connectedness. -/
theorem op9962 : ¬ Curated100Frontier9962 := by
  rintro ⟨X, t, hL, hUS, hn⟩
  exact hn locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp6683

end
end _Consolidated_007

-- Source: TbeOp6683/ConeCases.lean
section _Consolidated_008

/-!
# Further properties of the uniform cone over the cocountable reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases

open FrontierMined CocountableReal

private abbrev ConeSpace := UniformCone (CocountableTopology ℝ)

private theorem has_simplyConnected : SimplyConnectedSpace ConeSpace := by
  have : ContractibleSpace ConeSpace := PolishSpaces.uniformCone_contractible
  exact CWComplexes.contractible_simplyConnected

private theorem has_kcSpace : KCSpace ConeSpace := by
  have := cone_kcSquare
  exact kcSpace_of_kcSquare

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace ConeSpace := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_arcConnected : ArcConnectedSpace ConeSpace := by
  have := has_kcSpace
  exact .of_kcSpace UniformCone.injectivelyPathConnectedSpace_any

private theorem has_pathConnected : PathPreconnectedSpace ConeSpace := by
  have : InjectivelyPathConnectedSpace ConeSpace := UniformCone.injectivelyPathConnectedSpace_any
  exact inferInstance

/-- TBE-OP-8287 follows from the uniform cone over the cocountable reals. -/
theorem op8287 : Curated100Frontier8287 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits, cone_not_t2Space⟩

/-- TBE-OP-8604 follows from the uniform cone over the cocountable reals. -/
theorem op8604 : Curated100Frontier8604 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_pathConnected, cone_not_t2Space⟩

/-- TBE-OP-8739 follows from the uniform cone over the cocountable reals. -/
theorem op8739 : Curated100Frontier8739 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_t2Space⟩

/-- TBE-OP-8747 follows from the uniform cone over the cocountable reals. -/
theorem op8747 : Curated100Frontier8747 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_t2Space⟩

/-- TBE-OP-8809 follows from the uniform cone over the cocountable reals. -/
theorem op8809 : Curated100Frontier8809 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_semiregularSpace⟩

/-- TBE-OP-8974 follows from the uniform cone over the cocountable reals. -/
theorem op8974 : Curated100Frontier8974 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_soberSpace⟩

/-- TBE-OP-8977 follows from the uniform cone over the cocountable reals. -/
theorem op8977 : Curated100Frontier8977 :=
  ⟨ConeSpace, inferInstance, has_pathConnected, has_uniqueSequentialLimits, cone_not_soberSpace⟩

/-- TBE-OP-9028 follows from the uniform cone over the cocountable reals. -/
theorem op9028 : Curated100Frontier9028 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9059 follows from the uniform cone over the cocountable reals. -/
theorem op9059 : Curated100Frontier9059 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_soberSpace⟩

/-- TBE-OP-9068 follows from the uniform cone over the cocountable reals. -/
theorem op9068 : Curated100Frontier9068 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_soberSpace⟩

/-- TBE-OP-9069 follows from the uniform cone over the cocountable reals. -/
theorem op9069 : Curated100Frontier9069 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_semiregularSpace⟩

/-- TBE-OP-9303 follows from the uniform cone over the cocountable reals. -/
theorem op9303 : Curated100Frontier9303 :=
  ⟨ConeSpace, inferInstance, has_simplyConnected, has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-9326 follows from the uniform cone over the cocountable reals. -/
theorem op9326 : Curated100Frontier9326 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_t2Space⟩

/-- TBE-OP-9327 follows from the uniform cone over the cocountable reals. -/
theorem op9327 : Curated100Frontier9327 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_t2Space⟩

/-- TBE-OP-9389 follows from the uniform cone over the cocountable reals. -/
theorem op9389 : Curated100Frontier9389 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_kcSpace,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9390 follows from the uniform cone over the cocountable reals. -/
theorem op9390 : Curated100Frontier9390 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, cone_kcSquare,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9419 follows from the uniform cone over the cocountable reals. -/
theorem op9419 : Curated100Frontier9419 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_simplyConnected, cone_not_soberSpace⟩

/-- TBE-OP-9420 follows from the uniform cone over the cocountable reals. -/
theorem op9420 : Curated100Frontier9420 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_simplyConnected, cone_not_t2Space⟩

/-- TBE-OP-9566 follows from the uniform cone over the cocountable reals. -/
theorem op9566 : Curated100Frontier9566 :=
  ⟨ConeSpace, inferInstance, has_kcSpace, has_pathConnected, cone_not_soberSpace⟩

/-- TBE-OP-9613 follows from the uniform cone over the cocountable reals. -/
theorem op9613 : Curated100Frontier9613 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_semiregularSpace⟩

/-- TBE-OP-9681 follows from the uniform cone over the cocountable reals. -/
theorem op9681 : Curated100Frontier9681 :=
  ⟨ConeSpace, inferInstance, PolishSpaces.uniformCone_contractible, has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-9782 follows from the uniform cone over the cocountable reals. -/
theorem op9782 : Curated100Frontier9782 :=
  ⟨ConeSpace, inferInstance, has_arcConnected, cone_kcSquare,
    cone_not_soberSpace⟩

/-- TBE-OP-10103 follows from the uniform cone over the cocountable reals. -/
theorem op10103 : Curated100Frontier10103 :=
  ⟨ConeSpace, inferInstance, cone_kcSquare, has_pathConnected, cone_not_soberSpace⟩

/-- TBE-OP-10281 follows from the uniform cone over the cocountable reals. -/
theorem op10281 : Curated100Frontier10281 :=
  ⟨ConeSpace, inferInstance, has_arcConnected, has_kcSpace,
    cone_not_soberSpace⟩

/-- TBE-OP-10286 follows from the uniform cone over the cocountable reals. -/
theorem op10286 : Curated100Frontier10286 :=
  ⟨ConeSpace, inferInstance, has_arcConnected,
      has_uniqueSequentialLimits,
    cone_not_soberSpace⟩

/-- TBE-OP-10397 follows from the uniform cone over the cocountable reals. -/
theorem op10397 : Curated100Frontier10397 :=
  ⟨ConeSpace, inferInstance, has_arcConnected, cone_kcSquare,
      cone_not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.ConeCases

end
end _Consolidated_008

-- Source: TbeOp6683/IntervalCases.lean
section _Consolidated_009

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
end _Consolidated_009

-- Source: TbeOp6683/UltraCases.lean
section _Consolidated_010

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
end _Consolidated_010

-- Source: TbeOp6700/BetaBouquetFacts.lean
section _Consolidated_011

/-!
# Further properties of the bouquet over the space of ultrafilters on ℕ

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint BetaBouquet := inferInstance

private theorem has_biconnected : BiconnectedSpace BetaBouquet :=
  inferInstance

private theorem has_containsBetaNat : ContainsBetaNat BetaBouquet := inferInstance

private theorem has_t2 : T2Space BetaBouquet := inferInstance

private theorem has_kcSpace : KCSpace BetaBouquet :=
  kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace BetaBouquet := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_completelyRegular : CompletelyRegularSpace BetaBouquet := inferInstance

private theorem has_t1 : T1Space BetaBouquet :=
  inferInstance

private theorem has_t0 : T0Space BetaBouquet := by
  have := has_t1
  exact inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace BetaBouquet := by
  have := has_t0
  exact inferInstance

private theorem has_kcSquare : KCSquare BetaBouquet :=
  kcSquare_of_t2Space

private theorem has_regular : RegularSpace BetaBouquet :=
  inferInstance

private theorem has_urysohn : T25Space BetaBouquet := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem has_normal : NormalSpace BetaBouquet := by
  have := BetaBouquet.paracompactSpace
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_fullyT4 : FullyT4Space BetaBouquet := by
  have := has_normal
  have := BetaBouquet.paracompactSpace
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space BetaBouquet ∧ T1Space BetaBouquet := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem no_submetrizable : ¬(SubmetrizableSpace BetaBouquet) :=
  SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat

/-- TBE-OP-7967 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op7967 : Curated100Frontier7967 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_uniqueSequentialLimits⟩

/-- TBE-OP-7976 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op7976 : Curated100Frontier7976 :=
  ⟨BetaBouquet, inferInstance, has_completelyRegular, has_containsBetaNat,
    has_hasDispersionPoint⟩

/-- TBE-OP-8160 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8160 : Curated100Frontier8160 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_kcSpace⟩

/-- TBE-OP-8175 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8175 : Curated100Frontier8175 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_functionallyHausdorff,
    has_hasDispersionPoint⟩

/-- TBE-OP-8187 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8187 : Curated100Frontier8187 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_kcSquare⟩

/-- TBE-OP-8198 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8198 : Curated100Frontier8198 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_regular⟩

/-- TBE-OP-8216 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8216 : Curated100Frontier8216 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_t2⟩

/-- TBE-OP-8227 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8227 : Curated100Frontier8227 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_urysohn⟩

/-- TBE-OP-8238 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8238 : Curated100Frontier8238 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_urysohn⟩

/-- TBE-OP-8299 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8299 : Curated100Frontier8299 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_fullyNormal,
    has_hasDispersionPoint⟩

/-- TBE-OP-8436 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8436 : Curated100Frontier8436 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_t2⟩

/-- TBE-OP-8455 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8455 : Curated100Frontier8455 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_completelyRegular, has_containsBetaNat⟩

/-- TBE-OP-8456 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8456 : Curated100Frontier8456 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    has_uniqueSequentialLimits⟩

/-- TBE-OP-8463 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8463 : Curated100Frontier8463 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_kcSquare⟩

/-- TBE-OP-8645 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8645 : Curated100Frontier8645 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_functionallyHausdorff⟩

/-- TBE-OP-8646 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8646 : Curated100Frontier8646 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_regular⟩

/-- TBE-OP-8649 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8649 : Curated100Frontier8649 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_kcSpace⟩

/-- TBE-OP-8760 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8760 : Curated100Frontier8760 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat, has_fullyNormal⟩

/-- TBE-OP-8995 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op8995 : Curated100Frontier8995 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_functionallyHausdorff, no_submetrizable⟩

/-- TBE-OP-9619 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op9619 : Curated100Frontier9619 :=
  ⟨BetaBouquet, inferInstance, has_functionallyHausdorff, has_hasDispersionPoint,
    no_submetrizable⟩

/-- TBE-OP-10288 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op10288 : Curated100Frontier10288 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_fullyNormal,
    no_submetrizable⟩

/-- TBE-OP-10320 follows from the bouquet over the space of ultrafilters on ℕ. -/
theorem op10320 : Curated100Frontier10320 :=
  ⟨BetaBouquet, inferInstance, has_fullyNormal, has_hasDispersionPoint,
    no_submetrizable⟩

end TopologyByExample.OpenProblems.Solutions.KnasterBetaBouquetExamples

end
end _Consolidated_011

-- Source: TbeOp6700/BetaFacts.lean
section _Consolidated_012

/-!
# Further properties of the wedge over the space of ultrafilters on ℕ

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Beta := inferInstance

private theorem has_biconnected : BiconnectedSpace Beta :=
  inferInstance

private theorem has_containsBetaNat : ContainsBetaNat Beta := inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Beta) :=
  SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat

private theorem no_countable : ¬(Countable Beta) := by
  intro h
  apply no_hereditarilyLindelof
  exact hereditarilyLindelofSpace_of_countable

private theorem no_cardinalityAtMostC : ¬(Cardinal.mk Beta ≤ Cardinal.continuum) :=
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Beta < Cardinal.continuum) := by
  intro h
  apply no_cardinalityAtMostC
  exact CompactHausdorff.cardinalityLessThanContinuum_le h

private theorem no_secondCountable : ¬(SecondCountableTopology Beta) := by
  intro h
  apply no_hereditarilyLindelof
  exact inferInstance

private theorem no_countableTightness : ¬(CountablyTightSpace Beta) :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem no_radial : ¬(RadialSpace Beta) :=
  containsBetaNat_not_radialSpace

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Beta) := by
  intro h
  apply no_radial
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_firstCountable : ¬(FirstCountableTopology Beta) := by
  intro h
  apply no_frechetUrysohn
  exact inferInstance

private theorem no_sequential : ¬(SequentialSpace Beta) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.sequential_countablyTight

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase Beta) := by
  intro h
  apply no_firstCountable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Beta) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem has_t1 : T1Space Beta := inferInstance

/-- TBE-OP-7020 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7020 : Curated100Frontier7020 :=
  ⟨Beta, inferInstance, has_biconnected, no_countable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7114 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7114 : Curated100Frontier7114 :=
  ⟨Beta, inferInstance, has_biconnected, no_cardinalityLessThanC, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7225 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7225 : Curated100Frontier7225 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_secondCountable⟩

/-- TBE-OP-7296 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7296 : Curated100Frontier7296 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_countableTightness,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7375 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7375 : Curated100Frontier7375 :=
  ⟨Beta, inferInstance, has_biconnected, no_firstCountable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7402 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7402 : Curated100Frontier7402 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_countable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7404 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7404 : Curated100Frontier7404 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_secondCountable⟩

/-- TBE-OP-7438 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7438 : Curated100Frontier7438 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_sequential⟩

/-- TBE-OP-7483 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7483 : Curated100Frontier7483 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7501 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7501 : Curated100Frontier7501 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_hereditarilyLindelof⟩

/-- TBE-OP-7522 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7522 : Curated100Frontier7522 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_frechetUrysohn⟩

/-- TBE-OP-7556 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7556 : Curated100Frontier7556 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_radial⟩

/-- TBE-OP-7561 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7561 : Curated100Frontier7561 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7567 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7567 : Curated100Frontier7567 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_cardinalityLessThanC,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7571 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7571 : Curated100Frontier7571 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_firstCountable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7577 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7577 : Curated100Frontier7577 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_frechetUrysohn⟩

/-- TBE-OP-7583 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7583 : Curated100Frontier7583 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_hereditarilySeparable⟩

/-- TBE-OP-7585 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7585 : Curated100Frontier7585 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7651 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7651 : Curated100Frontier7651 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_hereditarilySeparable⟩

/-- TBE-OP-7699 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7699 : Curated100Frontier7699 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_sequential⟩

/-- TBE-OP-7713 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7713 : Curated100Frontier7713 :=
  ⟨Beta, inferInstance, has_biconnected, no_countableTightness, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7758 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7758 : Curated100Frontier7758 :=
  ⟨Beta, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7851 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7851 : Curated100Frontier7851 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_radial⟩

/-- TBE-OP-7936 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7936 : Curated100Frontier7936 :=
  ⟨Beta, inferInstance, has_biconnected, has_containsBetaNat, has_t1⟩

/-- TBE-OP-8161 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op8161 : Curated100Frontier8161 :=
  ⟨Beta, inferInstance, has_biconnected, has_containsBetaNat, Beta.not_fixedPointProperty⟩

/-- TBE-OP-8414 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op8414 : Curated100Frontier8414 :=
  ⟨Beta, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts

end
end _Consolidated_012

-- Source: TbeOp6700/LargeFacts.lean
section _Consolidated_013

/-!
# Further properties of the wedge with a large discrete family of petals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Large := inferInstance

private theorem has_biconnected : BiconnectedSpace Large :=
  inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Large) := by
  intro h
  apply Large.not_lindelofSpace
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace Large ∧ WeaklyLocallyCompactSpace
    Large) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem has_t1 : T1Space Large := inferInstance

private theorem has_t0 : T0Space Large :=
  inferInstance

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum Large) := by
  intro h
  have := has_t0
  apply Large.not_cardinalityAtMostTwoToContinuum
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- TBE-OP-6963 follows from the wedge with a large discrete family of petals. -/
theorem op6963 : Curated100Frontier6963 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_sigmaCompact⟩

/-- TBE-OP-7034 follows from the wedge with a large discrete family of petals. -/
theorem op7034 : Curated100Frontier7034 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_sigmaLocallyCompact⟩

/-- TBE-OP-7420 follows from the wedge with a large discrete family of petals. -/
theorem op7420 : Curated100Frontier7420 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty,
    Large.not_lindelofSpace⟩

/-- TBE-OP-7544 follows from the wedge with a large discrete family of petals. -/
theorem op7544 : Curated100Frontier7544 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, Large.not_lindelofSpace⟩

/-- TBE-OP-7566 follows from the wedge with a large discrete family of petals. -/
theorem op7566 : Curated100Frontier7566 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_cardinalityAtMostTwoToContinuum,
    Large.not_fixedPointProperty⟩

/-- TBE-OP-7576 follows from the wedge with a large discrete family of petals. -/
theorem op7576 : Curated100Frontier7576 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty, no_sigmaCompact⟩

/-- TBE-OP-7733 follows from the wedge with a large discrete family of petals. -/
theorem op7733 : Curated100Frontier7733 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-7743 follows from the wedge with a large discrete family of petals. -/
theorem op7743 : Curated100Frontier7743 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-7986 follows from the wedge with a large discrete family of petals. -/
theorem op7986 : Curated100Frontier7986 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-8012 follows from the wedge with a large discrete family of petals. -/
theorem op8012 : Curated100Frontier8012 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_cardinalityAtMostTwoToContinuum,
    Large.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts

end
end _Consolidated_013

-- Source: TbeOp6700/Lists.lean
section _Consolidated_014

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
end _Consolidated_014

-- Source: TbeOp6700/PlankFacts.lean
section _Consolidated_015

/-!
# Further properties of the wedge with the bouquet over the deleted plank

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts

open FrontierMined ListWedge

private theorem has_biconnected : BiconnectedSpace Plank := by
  have := Plank.hasDispersionPoint
  exact inferInstance

private theorem no_stronglyConnected : ¬(StronglyConnectedSpace Plank) := by
  intro h
  apply Plank.not_pseudocompactSpace
  exact inferInstance

private theorem no_separable : ¬(SeparableSpace Plank) := by
  intro h
  apply Plank.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem has_countableDenseHomogeneous : CountableDenseHomogeneousSpace Plank :=
  not_separable_countableDenseHomogeneous no_separable

/-- TBE-OP-6888 follows from the wedge with the bouquet over the deleted plank. -/
theorem op6888 : Curated100Frontier6888 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty, no_stronglyConnected⟩

/-- TBE-OP-7168 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7168 : Curated100Frontier7168 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_ccc, Plank.not_fixedPointProperty⟩

/-- TBE-OP-7189 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7189 : Curated100Frontier7189 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty, no_separable⟩

/-- TBE-OP-7191 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7191 : Curated100Frontier7191 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty,
    no_stronglyConnected⟩

/-- TBE-OP-7377 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7377 : Curated100Frontier7377 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty,
    Plank.not_pseudocompactSpace⟩

/-- TBE-OP-7736 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7736 : Curated100Frontier7736 :=
  ⟨Plank, inferInstance, has_countableDenseHomogeneous, Plank.hasDispersionPoint,
    Plank.not_fixedPointProperty⟩

/-- TBE-OP-7841 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7841 : Curated100Frontier7841 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty, no_separable⟩

/-- TBE-OP-7865 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7865 : Curated100Frontier7865 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_ccc, Plank.not_fixedPointProperty⟩

/-- TBE-OP-8013 follows from the wedge with the bouquet over the deleted plank. -/
theorem op8013 : Curated100Frontier8013 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty,
    Plank.not_pseudocompactSpace⟩

/-- TBE-OP-8972 follows from the wedge with the bouquet over the deleted plank. -/
theorem op8972 : Curated100Frontier8972 :=
  ⟨Plank, inferInstance, Plank.cardinal_eq_continuum, Plank.hasDispersionPoint,
    Plank.not_fixedPointProperty⟩

/-- TBE-OP-10066 follows from the wedge with the bouquet over the deleted plank. -/
theorem op10066 : Curated100Frontier10066 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.cardinal_eq_continuum,
    Plank.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts

end
end _Consolidated_015

-- Source: TbeOp6700/SolomonFacts.lean
section _Consolidated_016

/-!
# Further properties of the wedge with the bouquet over Solomon’s space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Solomon := inferInstance

private theorem no_metacompact : ¬(MetacompactSpace Solomon) := by
  intro h
  apply ListWedge.Solomon.not_countablyMetacompactSpace
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace Solomon :=
  inferInstance

/-- TBE-OP-7290 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7290 : Curated100Frontier7290 :=
  ⟨Solomon, inferInstance, has_hasDispersionPoint,
    ListWedge.Solomon.not_countablyMetacompactSpace,
    ListWedge.Solomon.not_fixedPointProperty⟩

/-- TBE-OP-7555 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7555 : Curated100Frontier7555 :=
  ⟨Solomon, inferInstance, has_hasDispersionPoint,
    ListWedge.Solomon.not_fixedPointProperty,
    no_metacompact⟩

/-- TBE-OP-7850 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7850 : Curated100Frontier7850 :=
  ⟨Solomon, inferInstance, has_biconnected,
    ListWedge.Solomon.not_fixedPointProperty, no_metacompact⟩

/-- TBE-OP-7866 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7866 : Curated100Frontier7866 :=
  ⟨Solomon, inferInstance, has_biconnected,
    ListWedge.Solomon.not_countablyMetacompactSpace,
    ListWedge.Solomon.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts

end
end _Consolidated_016

-- Source: TbeOp6717.lean
section _Consolidated_017

/-!
# Dyadic compacta, cardinal bounds and fixed points

Every compatible metric on a compact space is complete. This identifies TBE-OP-6717
with TBE-OP-5000, whose answer is equivalent to the failure of CH. The independence
certificates use cardinal arithmetic or cardinal characteristic sentences. The equivalences
with the topological statements hold in the ambient universe.

The Cantor cube of weight ℵ₁ embeds in every nonmetrizable dyadic compactum and
realizes the resulting cardinality bound. For the fixed-point questions, the Tychonoff
cube of weight 2^𝔠 gives a nonseparable witness of cardinality greater than 2^𝔠.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6717

open Cardinal TopologicalSpace FrontierMined Forcing

/-- On dyadic compacta the two metrizability requirements agree. -/
theorem iff_row5000 :
    Curated100Frontier6717 ↔
      CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic := by
  constructor
  · rintro ⟨X, t, hd, hn, hb⟩
    have : CompactSpace X := hd.out.1
    refine ⟨X, t, this, hb, hd, ?_, hd.out.2.1⟩
    intro hm
    exact hn isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  · rintro ⟨X, t, -, hb, hd, hn, -⟩
    exact ⟨X, t, hd, fun _ ↦ hn inferInstance, hb⟩

/-- A dyadic compactum omitting βℕ can fail complete metrizability exactly when CH fails. -/
theorem iff6717 : Curated100Frontier6717 ↔ ¬Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hd, hn, hb⟩ hCH
    have : CompactSpace X := hd.out.1
    refine hb (CompactHausdorff.containsBetaNat_of_dyadic_of_ch hCH fun hm ↦ hn ?_)
    exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    exact ⟨CantorCubeOmegaOne.Space, inferInstance, this,
      fun _ ↦ CantorCubeOmegaOne.not_metrizableSpace inferInstance,
      CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch h⟩

/-- Independence of TBE-OP-6717 via the negation of the CH sentence. -/
def op6717 : IndependentOfZFC Curated100Frontier6717 :=
  chIndependentOfZFC.neg.congr iff6717.symm

private theorem continuum_le_two_pow_aleph_one : continuum.{0} ≤ (2 : Cardinal) ^ aleph 1 := by
  rw [← two_power_aleph0]
  exact power_le_power_left (by norm_num) aleph0_lt_aleph_one.le

/-- Every dyadic space of cardinality less than the continuum is first countable. -/
theorem op6836 : ¬Curated100Frontier6836 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  exact hlt.not_ge (continuum_le_two_pow_aleph_one.trans
    (CompactHausdorff.two_pow_aleph_one_le_mk_of_dyadic hn))

/-- The Cantor cube of weight ℵ₁ attains the lower bound for TBE-OP-6843. -/
theorem iff6843 :
    Curated100Frontier6843 ↔ (2 : Cardinal.{0}) ^ aleph 1 = continuum := by
  constructor
  · rintro ⟨X, t, hcard, hd, hn⟩
    exact le_antisymm ((CompactHausdorff.two_pow_aleph_one_le_mk_of_dyadic hn).trans_eq hcard)
      continuum_le_two_pow_aleph_one
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, CantorCubeOmegaOne.mk_space.trans h, this, ?_⟩
    intro hfc
    exact CantorCubeOmegaOne.not_metrizableSpace CompactHausdorff.dyadic_firstCountable_metrizable

/-- Independence of TBE-OP-6843 via the sentence asserting 2^ℵ₁ = 𝔠. -/
def op6843 : IndependentOfZFC Curated100Frontier6843 :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff6843.symm

/-- For dyadic compacta first countability is equivalent to having a σ-locally finite base. -/
theorem iff6997_row5004 :
    Curated100Frontier6997 ↔
      CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic := by
  constructor
  · rintro ⟨X, t, hd, hs, hn⟩
    have hc : CompactSpace X := hd.out.1
    have ht : T2Space X := hd.out.2.1
    refine ⟨X, t, hc, hd, ?_, hs, ht⟩
    intro hfc
    exact hn (metrizableSpace_iff_sigmaLocallyFiniteBase.mp
      CompactHausdorff.dyadic_firstCountable_metrizable)
  · rintro ⟨X, t, hc, hd, hn, hs, ht⟩
    refine ⟨X, t, hd, hs, ?_⟩
    intro hb
    have := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hb
    exact hn inferInstance

/-- The sequential compactness question is determined by the splitting number. -/
theorem iff6997 : Curated100Frontier6997 ↔ ¬CardinalCharacteristics.splittingNumber = aleph 1 := by
  constructor
  · rintro ⟨X, t, hd, hs, hn⟩ he
    refine CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq he
      (fun hm ↦ hn (metrizableSpace_iff_sigmaLocallyFiniteBase.mp hm)) hs
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, this,
      CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one h, fun hb ↦ ?_⟩
    have := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hb
    exact CantorCubeOmegaOne.not_metrizableSpace inferInstance

/-- Independence of TBE-OP-6997 via the negation of the sentence asserting 𝔰 = ℵ₁. -/
def op6997 : IndependentOfZFC Curated100Frontier6997 :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff6997.symm

/-- A dyadic compactum of size below the continuum must be sequentially compact. -/
theorem op7607 : ¬Curated100Frontier7607 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  have : CompactSpace X := hd.out.1
  have : T2Space X := hd.out.2.1
  exact hlt.not_ge (continuum_le_two_pow_aleph_one.trans
    (CompactHausdorff.two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact hn))

/-- A nonempty dense-in-itself subset forces a compact Hausdorff space to have size at least 𝔠. -/
theorem op8973 : ¬Curated100Frontier8973 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  have : CompactSpace X := hd.out.1
  have : T2Space X := hd.out.2.1
  apply hn
  refine ⟨fun S hS ↦ ?_⟩
  by_contra hne
  exact hlt.not_ge (CardinalFunctions.PerfectCardinality.continuum_le_cardinal
    ⟨closure S, hS.perfect_closure, (Set.ne_empty_iff_nonempty.mp hne).closure⟩)

/-- The Tychonoff cube of weight 2^𝔠 has the fixed-point property and more than 2^𝔠 points. -/
theorem op9023 : Curated100Frontier9023 := by
  refine ⟨TychonoffCubeTwoToC.Space, inferInstance, TychonoffCubeTwoToC.dyadicSpace,
    fixedPoint_cube _, ?_⟩
  change ¬ #(Set ℝ → unitInterval) ≤ 2 ^ continuum
  rw [mk_arrow, lift_id, lift_id, mk_set, mk_real, mk_unitInterval]
  have h : 2 ≤ continuum.{0} := mk_bool.ge.trans (mk_le_aleph0.trans aleph0_lt_continuum.le)
  exact not_le_of_gt ((cantor _).trans_le (power_le_power_right h))

/-- The same cube is nonseparable because its weight exceeds the continuum. -/
theorem op10669 : Curated100Frontier10669 := by
  refine ⟨TychonoffCubeTwoToC.Space, inferInstance, TychonoffCubeTwoToC.dyadicSpace,
    fixedPoint_cube _, ?_⟩
  intro hsep
  exact TychonoffCubeTwoToC.not_weightAtMostContinuum
    CompactHausdorff.separable_regular_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp6717

end
end _Consolidated_017

-- Source: TbeOp6720/Small.lean
section _Consolidated_018

/-!
# Further properties of the realcompact Erdős star

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small

open FrontierMined

/-- The Erdős star over the discrete power set of the reals. -/
private abbrev SmallStar := PowerSetErdosStar

private theorem has_biconnected : BiconnectedSpace SmallStar := by
  have := PowerSetErdosStar.hasDispersionPoint
  exact inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace SmallStar) := by
  intro h
  have := h
  apply PowerSetErdosStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_metrizable : MetrizableSpace SmallStar := by
  have := PowerSetErdosStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace SmallStar) := by
  intro h
  have := h
  apply PowerSetErdosStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace SmallStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace SmallStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

/-- TBE-OP-8285 follows from the realcompact Erdős star. -/
theorem op8285 : Curated100Frontier8285 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-8549 follows from the realcompact Erdős star. -/
theorem op8549 : Curated100Frontier8549 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-8742 follows from the realcompact Erdős star. -/
theorem op8742 : Curated100Frontier8742 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9015 follows from the realcompact Erdős star. -/
theorem op9015 : Curated100Frontier9015 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9123 follows from the realcompact Erdős star. -/
theorem op9123 : Curated100Frontier9123 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9553 follows from the realcompact Erdős star. -/
theorem op9553 : Curated100Frontier9553 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace, no_separable⟩

/-- TBE-OP-9620 follows from the realcompact Erdős star. -/
theorem op9620 : Curated100Frontier9620 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9793 follows from the realcompact Erdős star. -/
theorem op9793 : Curated100Frontier9793 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.fixedPointProperty,
    PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9812 follows from the realcompact Erdős star. -/
theorem op9812 : Curated100Frontier9812 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_ccc⟩

/-- TBE-OP-9860 follows from the realcompact Erdős star. -/
theorem op9860 : Curated100Frontier9860 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10068 follows from the realcompact Erdős star. -/
theorem op10068 : Curated100Frontier10068 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace,
    PowerSetErdosStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10092 follows from the realcompact Erdős star. -/
theorem op10092 : Curated100Frontier10092 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_separable⟩

/-- TBE-OP-10296 follows from the realcompact Erdős star. -/
theorem op10296 : Curated100Frontier10296 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small

end
end _Consolidated_018

-- Source: TbeOp6720/Star.lean
section _Consolidated_019

/-!
# Further properties of the large Erdős star

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star

open FrontierMined

/-- The Erdős star over the discrete double power set of the reals. -/
private abbrev LargeStar := DoublePowerSetErdosStar

private theorem has_metrizable : MetrizableSpace LargeStar := by
  have := DoublePowerSetErdosStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace LargeStar) := by
  intro h
  have := h
  apply DoublePowerSetErdosStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace LargeStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology LargeStar) := by
  intro h
  have := h
  apply no_separable
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace LargeStar := by
  have := DoublePowerSetErdosStar.hasDispersionPoint
  exact inferInstance

private theorem has_sigmaLocallyFiniteBase : SigmaLocallyFiniteBase LargeStar := by
  have := has_metrizable
  exact sigmaLocallyFiniteBase_of_metrizableSpace

private theorem has_t0 : T0Space LargeStar := by
  have := DoublePowerSetErdosStar.fixedPointProperty
  exact fixedPointProperty_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum LargeStar) := by
  intro h
  have := has_t0
  have := h
  apply DoublePowerSetErdosStar.not_cardinal_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem has_submetrizable : SubmetrizableSpace LargeStar := by
  have := has_metrizable
  exact SubmetrizableSpace.of_metrizableSpace

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace LargeStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace LargeStar) := by
  intro h
  have := h
  apply DoublePowerSetErdosStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_t2 : T2Space LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_kcSquare : KCSquare LargeStar := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_regular : RegularSpace LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_urysohn : T25Space LargeStar := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem has_kcSpace : KCSpace LargeStar := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace LargeStar := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_dieudonneComplete : DieudonneCompleteSpace LargeStar := by
  have := DoublePowerSetErdosStar.isCompletelyMetrizableSpace
  exact dieudonneComplete_of_completelyMetrizable

private theorem has_completelyRegular : CompletelyRegularSpace LargeStar := by
  have := has_dieudonneComplete
  exact completelyRegular_of_dieudonneComplete

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace LargeStar := by
  have := has_completelyRegular
  have := has_t0
  exact inferInstance

private theorem has_t1 : T1Space LargeStar := by
  have := has_t2
  exact inferInstance

private theorem has_perfectlyNormal : PerfectlyNormalSpace LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_paracompact : ParacompactSpace LargeStar := by
  have := has_metrizable
  exact paracompactSpace_of_pseudoMetrizableSpace

private theorem has_normal : NormalSpace LargeStar := by
  have := has_paracompact
  have := has_t2
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_fullyT4 : FullyT4Space LargeStar := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space LargeStar ∧ T1Space LargeStar := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_hereditarilyParacompact : HereditarilyParacompactSpace LargeStar := by
  have := has_metrizable
  exact CompactHausdorff.metrizable_hereditarilyParacompact

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace LargeStar := by
  have := has_biconnected
  have := has_t2
  exact BiconnectedSpace.totallyPathDisconnectedSpace

/-- TBE-OP-6681 follows from the large Erdős star. -/
theorem op6681 : Curated100Frontier6681 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, no_lindelof⟩

/-- TBE-OP-6682 follows from the large Erdős star. -/
theorem op6682 : Curated100Frontier6682 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_metrizable,
    no_secondCountable⟩

/-- TBE-OP-6844 follows from the large Erdős star. -/
theorem op6844 : Curated100Frontier6844 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-6845 follows from the large Erdős star. -/
theorem op6845 : Curated100Frontier6845 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, no_lindelof⟩

/-- TBE-OP-7041 follows from the large Erdős star. -/
theorem op7041 : Curated100Frontier7041 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7061 follows from the large Erdős star. -/
theorem op7061 : Curated100Frontier7061 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_metrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7283 follows from the large Erdős star. -/
theorem op7283 : Curated100Frontier7283 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7299 follows from the large Erdős star. -/
theorem op7299 : Curated100Frontier7299 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_metrizable,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7302 follows from the large Erdős star. -/
theorem op7302 : Curated100Frontier7302 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, no_lindelof⟩

/-- TBE-OP-7310 follows from the large Erdős star. -/
theorem op7310 : Curated100Frontier7310 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_metrizable,
    no_secondCountable⟩

/-- TBE-OP-7345 follows from the large Erdős star. -/
theorem op7345 : Curated100Frontier7345 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, no_weightAtMostC⟩

/-- TBE-OP-7367 follows from the large Erdős star. -/
theorem op7367 : Curated100Frontier7367 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_metrizable,
    no_weightAtMostC⟩

/-- TBE-OP-7424 follows from the large Erdős star. -/
theorem op7424 : Curated100Frontier7424 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, no_lindelof⟩

/-- TBE-OP-7507 follows from the large Erdős star. -/
theorem op7507 : Curated100Frontier7507 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-7591 follows from the large Erdős star. -/
theorem op7591 : Curated100Frontier7591 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_secondCountable⟩

/-- TBE-OP-7621 follows from the large Erdős star. -/
theorem op7621 : Curated100Frontier7621 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7629 follows from the large Erdős star. -/
theorem op7629 : Curated100Frontier7629 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-7634 follows from the large Erdős star. -/
theorem op7634 : Curated100Frontier7634 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_separable⟩

/-- TBE-OP-7638 follows from the large Erdős star. -/
theorem op7638 : Curated100Frontier7638 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_lindelof⟩

/-- TBE-OP-7664 follows from the large Erdős star. -/
theorem op7664 : Curated100Frontier7664 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, no_weightAtMostC⟩

/-- TBE-OP-7702 follows from the large Erdős star. -/
theorem op7702 : Curated100Frontier7702 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_metrizable, no_weightAtMostC⟩

/-- TBE-OP-7740 follows from the large Erdős star. -/
theorem op7740 : Curated100Frontier7740 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7773 follows from the large Erdős star. -/
theorem op7773 : Curated100Frontier7773 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7789 follows from the large Erdős star. -/
theorem op7789 : Curated100Frontier7789 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_metrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7868 follows from the large Erdős star. -/
theorem op7868 : Curated100Frontier7868 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-7937 follows from the large Erdős star. -/
theorem op7937 : Curated100Frontier7937 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_secondCountable⟩

/-- TBE-OP-7945 follows from the large Erdős star. -/
theorem op7945 : Curated100Frontier7945 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-7978 follows from the large Erdős star. -/
theorem op7978 : Curated100Frontier7978 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_metrizable,
    no_weightAtMostC⟩

/-- TBE-OP-7983 follows from the large Erdős star. -/
theorem op7983 : Curated100Frontier7983 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7992 follows from the large Erdős star. -/
theorem op7992 : Curated100Frontier7992 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-7999 follows from the large Erdős star. -/
theorem op7999 : Curated100Frontier7999 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_separable⟩

/-- TBE-OP-8005 follows from the large Erdős star. -/
theorem op8005 : Curated100Frontier8005 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_lindelof⟩

/-- TBE-OP-8077 follows from the large Erdős star. -/
theorem op8077 : Curated100Frontier8077 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_sigmaLocallyFiniteBase,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8112 follows from the large Erdős star. -/
theorem op8112 : Curated100Frontier8112 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_secondCountable⟩

/-- TBE-OP-8163 follows from the large Erdős star. -/
theorem op8163 : Curated100Frontier8163 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_separable⟩

/-- TBE-OP-8177 follows from the large Erdős star. -/
theorem op8177 : Curated100Frontier8177 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_lindelof⟩

/-- TBE-OP-8192 follows from the large Erdős star. -/
theorem op8192 : Curated100Frontier8192 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-8209 follows from the large Erdős star. -/
theorem op8209 : Curated100Frontier8209 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_kcSquare,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8219 follows from the large Erdős star. -/
theorem op8219 : Curated100Frontier8219 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_t2,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8230 follows from the large Erdős star. -/
theorem op8230 : Curated100Frontier8230 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-8236 follows from the large Erdős star. -/
theorem op8236 : Curated100Frontier8236 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_urysohn,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8331 follows from the large Erdős star. -/
theorem op8331 : Curated100Frontier8331 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-8340 follows from the large Erdős star. -/
theorem op8340 : Curated100Frontier8340 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-8347 follows from the large Erdős star. -/
theorem op8347 : Curated100Frontier8347 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_uniqueSequentialLimits, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8373 follows from the large Erdős star. -/
theorem op8373 : Curated100Frontier8373 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_kcSpace,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8434 follows from the large Erdős star. -/
theorem op8434 : Curated100Frontier8434 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-8449 follows from the large Erdős star. -/
theorem op8449 : Curated100Frontier8449 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_functionallyHausdorff, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8461 follows from the large Erdős star. -/
theorem op8461 : Curated100Frontier8461 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_regular,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8471 follows from the large Erdős star. -/
theorem op8471 : Curated100Frontier8471 :=
  ⟨LargeStar, inferInstance, has_completelyRegular,
    DoublePowerSetErdosStar.fixedPointProperty, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8521 follows from the large Erdős star. -/
theorem op8521 : Curated100Frontier8521 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_t1,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8569 follows from the large Erdős star. -/
theorem op8569 : Curated100Frontier8569 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8570 follows from the large Erdős star. -/
theorem op8570 : Curated100Frontier8570 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8606 follows from the large Erdős star. -/
theorem op8606 : Curated100Frontier8606 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_perfectlyNormal, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8630 follows from the large Erdős star. -/
theorem op8630 : Curated100Frontier8630 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_fullyNormal,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8725 follows from the large Erdős star. -/
theorem op8725 : Curated100Frontier8725 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_hereditarilyParacompact, no_lindelof⟩

/-- TBE-OP-8788 follows from the large Erdős star. -/
theorem op8788 : Curated100Frontier8788 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_weightAtMostC⟩

/-- TBE-OP-8946 follows from the large Erdős star. -/
theorem op8946 : Curated100Frontier8946 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_fullyNormal,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9148 follows from the large Erdős star. -/
theorem op9148 : Curated100Frontier9148 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9150 follows from the large Erdős star. -/
theorem op9150 : Curated100Frontier9150 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-9193 follows from the large Erdős star. -/
theorem op9193 : Curated100Frontier9193 :=
  ⟨LargeStar, inferInstance, has_fullyNormal, DoublePowerSetErdosStar.hasDispersionPoint,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9228 follows from the large Erdős star. -/
theorem op9228 : Curated100Frontier9228 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_fullyNormal, no_weightAtMostC⟩

/-- TBE-OP-9307 follows from the large Erdős star. -/
theorem op9307 : Curated100Frontier9307 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9406 follows from the large Erdős star. -/
theorem op9406 : Curated100Frontier9406 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_weightAtMostC⟩

/-- TBE-OP-9792 follows from the large Erdős star. -/
theorem op9792 : Curated100Frontier9792 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_perfectlyNormal,
    no_weightAtMostC⟩

/-- TBE-OP-9853 follows from the large Erdős star. -/
theorem op9853 : Curated100Frontier9853 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_weightAtMostC⟩

/-- TBE-OP-9858 follows from the large Erdős star. -/
theorem op9858 : Curated100Frontier9858 :=
  ⟨LargeStar, inferInstance, has_fullyNormal, DoublePowerSetErdosStar.hasDispersionPoint,
    no_weightAtMostC⟩

/-- TBE-OP-10587 follows from the large Erdős star. -/
theorem op10587 : Curated100Frontier10587 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_totallyPathDisconnected, no_weightAtMostC⟩

/-- TBE-OP-10689 follows from the large Erdős star. -/
theorem op10689 : Curated100Frontier10689 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_totallyPathDisconnected, DoublePowerSetErdosStar.not_cardinal_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star

end
end _Consolidated_019

-- Source: TbeOpContractibleOrder.lean
section _Consolidated_020

/-!
# Solutions to 18 frontier problems on path-connected and contractible LOTS

Every path-connected or locally arc-connected linearly ordered topological space (LOTS) is
first-countable (hence sequential), and every contractible LOTS is σ-compact, locally compact,
separable, second-countable, metrizable, completely metrizable, Lindelöf, paracompact, hereditarily
paracompact, metacompact, perfectly normal, realcompact, submetrizable, CCC, of weight at most `𝔠`,
and of cardinality at most `2 ^ 𝔠`. This refutes 18 frontier open problems in ZFC:
`TBE-OP-7203`, `7207`, `7497`, `7818`, `8199`, `8217`, `8416`, `8624`, `8723`, `8875`, `8911`,
`8984`, `9018`, `9022`, `9611`, `9612`, `9750`, and `9973`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpContractibleOrder

private theorem ccc_of_separable {X : Type*} [TopologicalSpace X] [SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hpick : ∀ s ∈ S, ∃ d ∈ D, d ∈ s := fun s hs ↦ by
    obtain ⟨d, hds, hdD⟩ := hDd.inter_open_nonempty s (hS s hs).1 (hS s hs).2
    exact ⟨d, hdD, hds⟩
  let f : S → D := fun s ↦ ⟨(hpick s.val s.property).choose, (hpick s.val s.property).choose_spec.1⟩
  have hfinj : Function.Injective f := by
    intro s1 s2 heq
    by_contra hne
    have hdisj12 : Disjoint s1.val s2.val :=
      hdisj s1.property s2.property (fun h ↦ hne (Subtype.ext h))
    have hmem1 : (f s1).val ∈ s1.val := (hpick s1.val s1.property).choose_spec.2
    have hmem2 : (f s1).val ∈ s2.val := by
      rw [heq]; exact (hpick s2.val s2.property).choose_spec.2
    exact Set.disjoint_left.mp hdisj12 hmem1 hmem2
  have : Countable D := hDc.to_subtype
  have : Countable S := Function.Injective.countable hfinj
  exact Set.to_countable S

private theorem card_le_two_pow_continuum_of_secondCountable_t0 {X : Type}
    [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  obtain ⟨B, hBc, hBgen⟩ := SecondCountableTopology.is_open_generated_countable (α := X)
  let f : X → Set B := fun x ↦ {b : B | x ∈ b.val}
  have hfinj : Function.Injective f := by
    intro x y hxy
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    rw [hBgen] at hU
    induction hU with
    | basic s hs =>
      have hmem : (⟨s, hs⟩ : B) ∈ f x ↔ (⟨s, hs⟩ : B) ∈ f y := by rw [hxy]
      exact hmem
    | univ => simp
    | inter _ _ _ _ ih1 ih2 => simp [ih1, ih2]
    | sUnion _ _ ih =>
      simp only [mem_sUnion]
      exact exists_congr fun t ↦ and_congr_right fun ht ↦ ih t ht
  have hle1 : Cardinal.mk X ≤ Cardinal.mk (Set B) := Cardinal.mk_le_of_injective hfinj
  have hBcard : Cardinal.mk B ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.mpr hBc
  have hle2 : Cardinal.mk (Set B) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) hBcard
  exact hle1.trans (hle2.trans (Cardinal.cantor Cardinal.continuum).le)

private theorem weightAtMostContinuum_of_secondCountable {X : Type*}
    [TopologicalSpace X] [SecondCountableTopology X] : WeightAtMostContinuum X := by
  obtain ⟨B, hBc, _, hBbasis⟩ := exists_countable_basis X
  refine ⟨B, hBbasis, ?_⟩
  exact (Cardinal.le_aleph0_iff_set_countable.mpr hBc).trans Cardinal.aleph0_le_continuum

/-- Refutation of `TBE-OP-7203`: every locally arc-connected LOTS is first-countable, hence
sequential. -/
theorem not_curated100Frontier7203 : ¬ Curated100Frontier7203 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7207`: every arc-connected LOTS is path-preconnected, hence
first-countable, hence sequential. -/
theorem not_curated100Frontier7207 : ¬ Curated100Frontier7207 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_pathPreconnected_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7497`: every contractible LOTS is first-countable, hence sequential. -/
theorem not_curated100Frontier7497 : ¬ Curated100Frontier7497 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : PathPreconnectedSpace X := ⟨PathConnectedSpace.joined⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_pathPreconnected_orderTopology X _ o ho _
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7818`: every contractible LOTS is second-countable. -/
theorem not_curated100Frontier7818 : ¬ Curated100Frontier7818 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-8199`: every contractible LOTS is metrizable, hence paracompact. -/
theorem not_curated100Frontier8199 : ¬ Curated100Frontier8199 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8217`: every contractible LOTS is separable, hence CCC. -/
theorem not_curated100Frontier8217 : ¬ Curated100Frontier8217 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SeparableSpace X :=
    @separableSpace_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ccc_of_separable

/-- Refutation of `TBE-OP-8416`: every contractible LOTS is metrizable. -/
theorem not_curated100Frontier8416 : ¬ Curated100Frontier8416 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot (metrizableSpace_of_t3_secondCountable X)

/-- Refutation of `TBE-OP-8624`: every contractible LOTS is metrizable, hence perfectly normal. -/
theorem not_curated100Frontier8624 : ¬ Curated100Frontier8624 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8723`: every contractible LOTS is paracompact, hence metacompact. -/
theorem not_curated100Frontier8723 : ¬ Curated100Frontier8723 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8875`: every contractible LOTS is metrizable, hence hereditarily
paracompact. -/
theorem not_curated100Frontier8875 : ¬ Curated100Frontier8875 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot ⟨fun _ ↦ inferInstance⟩

/-- Refutation of `TBE-OP-8911`: every contractible LOTS is second-countable, hence Lindelöf. -/
theorem not_curated100Frontier8911 : ¬ Curated100Frontier8911 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8984`: every contractible LOTS is completely metrizable. -/
theorem not_curated100Frontier8984 : ¬ Curated100Frontier8984 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-9018`: every contractible LOTS is σ-compact and locally compact. -/
theorem not_curated100Frontier9018 : ¬ Curated100Frontier9018 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SigmaCompactSpace X :=
    @sigmaCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ⟨inferInstance, inferInstance⟩

/-- Refutation of `TBE-OP-9022`: every contractible LOTS is second-countable Hausdorff, hence has
cardinality at most `2 ^ 𝔠`. -/
theorem not_curated100Frontier9022 : ¬ Curated100Frontier9022 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot card_le_two_pow_continuum_of_secondCountable_t0

/-- Refutation of `TBE-OP-9611`: every contractible LOTS is σ-compact. -/
theorem not_curated100Frontier9611 : ¬ Curated100Frontier9611 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@sigmaCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-9612`: every contractible LOTS is second-countable, hence has weight at
most `𝔠`. -/
theorem not_curated100Frontier9612 : ¬ Curated100Frontier9612 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot weightAtMostContinuum_of_secondCountable

/-- Refutation of `TBE-OP-9750`: every contractible LOTS is Lindelöf Tychonoff, hence
realcompact. -/
theorem not_curated100Frontier9750 : ¬ Curated100Frontier9750 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot realcompactSpace_of_lindelofSpace

/-- Refutation of `TBE-OP-9973`: every contractible LOTS is metrizable, hence submetrizable. -/
theorem not_curated100Frontier9973 : ¬ Curated100Frontier9973 := by
  rintro ⟨X, τ, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ⟨τ, le_rfl, metrizableSpace_of_t3_secondCountable X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpContractibleOrder

end
end _Consolidated_020

-- Source: TbeOpExtremallyDisconnectedOrder.lean
section _Consolidated_021

/-!
# Solutions to `TBE-OP-7000`, `7669`, `7755`, `7990`, `7998`, `8099`, `8116`, `8330`, `8543`, `8724`

Every extremally disconnected linearly ordered topological space is discrete
(`TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology`), and every discrete
space is locally arc-connected, paracompact, Baire, locally compact, hereditarily paracompact,
metacompact, anticompact, a P-space, scattered, and submetrizable. This refutes all ten frontier
statements in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpExtremallyDisconnectedOrder

private theorem locallyInjectivelyPathConnected_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : LocallyInjectivelyPathConnectedSpace X :=
  ⟨fun x _ _ hxU ↦ ⟨{x}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hxU, inferInstance⟩⟩

private theorem paracompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : ParacompactSpace X := by
  refine ⟨fun α s _ hcov ↦ ?_⟩
  have hmem : ∀ x : X, ∃ a : α, x ∈ s a := fun x ↦ by
    have : x ∈ ⋃ a, s a := hcov ▸ mem_univ x
    exact mem_iUnion.mp this
  let f : X → α := fun x ↦ (hmem x).choose
  refine ⟨α, fun a ↦ {x | f x = a}, fun _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
  · rw [eq_univ_iff_forall]
    intro x
    exact mem_iUnion.mpr ⟨f x, rfl⟩
  · intro x
    refine ⟨{x}, isOpen_discrete {x} |>.mem_nhds rfl, (Set.finite_singleton (f x)).subset ?_⟩
    rintro a ⟨y, hy1, hy2⟩
    rw [mem_singleton_iff] at hy2
    subst hy2
    exact mem_singleton_iff.mpr hy1.symm
  · intro a
    refine ⟨a, fun x hx ↦ ?_⟩
    rw [← hx]
    exact (hmem x).choose_spec

private theorem hereditarilyParacompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : HereditarilyParacompactSpace X :=
  ⟨fun S ↦ @paracompact_of_discrete S _ inferInstance⟩

private theorem metacompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : MetacompactSpace X := by
  refine ⟨fun U _ hcov ↦ ⟨range (fun x : X ↦ ({x} : Set X)),
    fun _ _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩⟩
  · ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_singleton_iff, mem_univ, iff_true]
    exact ⟨x, rfl⟩
  · intro x
    refine (Set.finite_singleton (⟨{x}, x, rfl⟩ : range (fun y : X ↦ ({y} : Set X)))).subset ?_
    rintro ⟨_, ⟨y, rfl⟩⟩ hy
    have hxy : x = y := mem_singleton_iff.mp hy
    subst hxy
    rfl
  · rintro _ ⟨x, rfl⟩
    have hx : x ∈ ⋃₀ U := by rw [hcov]; trivial
    rcases mem_sUnion.mp hx with ⟨u, huU, hxu⟩
    exact ⟨u, huU, singleton_subset_iff.mpr hxu⟩

private theorem anticompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : AnticompactSpace X :=
  ⟨fun _ hs ↦ hs.finite_of_discrete⟩

private theorem pSpace_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : PSpace X :=
  ⟨fun s _ ↦ isOpen_discrete s⟩

private theorem scattered_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : ScatteredSpace X := by
  refine ⟨fun s hs ↦ Set.eq_empty_iff_forall_notMem.mpr fun x hxs ↦ ?_⟩
  have hacc : AccPt x (𝓟 s) := hs x hxs
  have h1 : ({x} : Set X) ∈ 𝓝[≠] x := nhdsWithin_le_nhds ((isOpen_discrete {x}).mem_nhds rfl)
  have h2 : ({x}ᶜ : Set X) ∈ 𝓝[≠] x := self_mem_nhdsWithin
  have hempty : (∅ : Set X) ∈ 𝓝[≠] x ⊓ 𝓟 s := by
    have h3 : ({x} ∩ {x}ᶜ : Set X) ∈ 𝓝[≠] x := inter_mem h1 h2
    rw [inter_compl_self] at h3
    exact mem_inf_of_left h3
  exact @Filter.empty_notMem _ (𝓝[≠] x ⊓ 𝓟 s) hacc hempty

private theorem submetrizable_of_discrete {X : Type*} [τ : TopologicalSpace X]
    [DiscreteTopology X] : SubmetrizableSpace X :=
  ⟨τ, le_rfl, inferInstance⟩

/-- Refutation of `TBE-OP-7000`: every extremally disconnected LOTS is discrete, hence locally
arc-connected. -/
theorem not_curated100Frontier7000 : ¬ Curated100Frontier7000 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  have := locallyInjectivelyPathConnected_of_discrete (X := X)
  exact hnot .of_locallyInjectivelyPathConnectedSpace

/-- Refutation of `TBE-OP-7669`: every extremally disconnected LOTS is discrete, hence
paracompact. -/
theorem not_curated100Frontier7669 : ¬ Curated100Frontier7669 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot paracompact_of_discrete

/-- Refutation of `TBE-OP-7755`: every extremally disconnected LOTS is discrete, hence Baire. -/
theorem not_curated100Frontier7755 : ¬ Curated100Frontier7755 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7990`: every extremally disconnected LOTS is discrete, hence locally
compact. -/
theorem not_curated100Frontier7990 : ¬ Curated100Frontier7990 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7998`: every extremally disconnected LOTS is discrete, hence hereditarily
paracompact. -/
theorem not_curated100Frontier7998 : ¬ Curated100Frontier7998 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot hereditarilyParacompact_of_discrete

/-- Refutation of `TBE-OP-8099`: every extremally disconnected LOTS is discrete, hence
metacompact. -/
theorem not_curated100Frontier8099 : ¬ Curated100Frontier8099 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot metacompact_of_discrete

/-- Refutation of `TBE-OP-8116`: every extremally disconnected LOTS is discrete, hence
anticompact. -/
theorem not_curated100Frontier8116 : ¬ Curated100Frontier8116 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot anticompact_of_discrete

/-- Refutation of `TBE-OP-8330`: every extremally disconnected LOTS is discrete, hence a
P-space. -/
theorem not_curated100Frontier8330 : ¬ Curated100Frontier8330 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot pSpace_of_discrete

/-- Refutation of `TBE-OP-8543`: every extremally disconnected LOTS is discrete, hence
scattered. -/
theorem not_curated100Frontier8543 : ¬ Curated100Frontier8543 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot scattered_of_discrete

/-- Refutation of `TBE-OP-8724`: every extremally disconnected LOTS is discrete, hence
submetrizable. -/
theorem not_curated100Frontier8724 : ¬ Curated100Frontier8724 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot submetrizable_of_discrete

end TopologyByExample.OpenProblems.Solutions.TbeOpExtremallyDisconnectedOrder

end
end _Consolidated_021

-- Source: TbeOpOmegaOneOmegaTwoPGroup.lean
section _Consolidated_022

/-!
# Solutions to `TBE-OP-10190`, `10911`, `10999`, and witnesses for `10419`, `10814`

`TopologyByExample.OmegaOneOmegaTwoPGroup` is a Hausdorff abelian topological group (hence
homogeneous) whose underlying topology is a P-space (hence sequentially discrete, anticompact, and
without nontrivial convergent sequences) that is not radial. This resolves `TBE-OP-10190`,
`10911` and `10999` positively in ZFC. It also gives alternative ZFC witnesses for `TBE-OP-10419`
and `10814`, whose credited solutions are in `CuratedWitnesses.FragaRodriguesGroup`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OmegaOneOmegaTwoPGroup
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPGroup

/-- Resolution of `TBE-OP-10190`: `OmegaOneOmegaTwoPGroup` is a non-radial topological P-group. -/
theorem curated100Frontier10190 : Curated100Frontier10190 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure, pSpace, not_radialSpace⟩

/-- Alternative witness for `TBE-OP-10419`: `OmegaOneOmegaTwoPGroup` is a non-radial topological
group with no nontrivial convergent sequences. -/
theorem curated100Frontier10419 : Curated100Frontier10419 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    not_hasNontrivialConvergentSequence, not_radialSpace⟩

/-- Alternative witness for `TBE-OP-10814`: `OmegaOneOmegaTwoPGroup` is a non-radial sequentially
discrete topological group. -/
theorem curated100Frontier10814 : Curated100Frontier10814 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    sequentiallyDiscreteSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10911`: `OmegaOneOmegaTwoPGroup` is a non-radial anticompact
topological group. -/
theorem curated100Frontier10911 : Curated100Frontier10911 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    anticompactSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10999`: `OmegaOneOmegaTwoPGroup` is a homogeneous non-radial
P-space. -/
theorem curated100Frontier10999 : Curated100Frontier10999 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, homogeneousSpace, pSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPGroup

end
end _Consolidated_022
