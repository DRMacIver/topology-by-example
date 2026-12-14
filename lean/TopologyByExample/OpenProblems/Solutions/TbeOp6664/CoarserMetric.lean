/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6664.Submetrizable
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.Metacompactness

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
