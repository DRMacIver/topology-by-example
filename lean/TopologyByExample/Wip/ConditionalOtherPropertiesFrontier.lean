/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Conditional.UnderDiamond
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Theorems.UniformConeLocalProperties
public import TopologyByExample.Theorems.UniformConeCompact

/-!
# Conditional witnesses for four Other Properties frontier questions

Ostaszewski's space and Todorčević's strong S-space give perfectly normal,
separable, non-Lindelöf spaces under their respective hypotheses.
Fedorchuk's compactum gives a completely normal compact space that is not
sequentially compact under diamond. The uniform cone over a compact Suslin
interval is path connected and locally connected, and local path connectedness
would pass to its totally path disconnected base.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal
open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined OrdinalCombinatorics

/-- Under diamond, Ostaszewski's space witnesses TBE-OP-4825. -/
theorem op4825_of_diamond (h : Diamond) :
    OtherPropsFrontier06T6AndSeparableAndNotLindelof :=
  ⟨Ostaszewski.OstaszewskiSpace h, inferInstance, inferInstance,
    CompactHausdorff.hereditarilySeparable_separable,
    not_lindelofSpace_ostaszewskiSpace h⟩

/-- When the bounding number is aleph one, Todorčević's space witnesses TBE-OP-4825. -/
theorem op4825_of_boundingNumber_eq_aleph_one
    (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    OtherPropsFrontier06T6AndSeparableAndNotLindelof :=
  ⟨TodorcevicStrongSSpace, inferInstance, TodorcevicStrongSSpace.perfectlyNormalSpace h,
    TodorcevicStrongSSpace.separableSpace h, TodorcevicStrongSSpace.not_lindelofSpace⟩

/-- Under diamond, Fedorchuk's compactum witnesses TBE-OP-4870. -/
theorem op4870_of_diamond (h : Diamond) :
    OtherPropsFrontier17T5AndCompactAndNotSeqCompact :=
  ⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance, Fedorchuk.not_seqCompactSpace h⟩

/-- The compact witness for TBE-OP-4870 also witnesses TBE-OP-4832. -/
theorem op4832_of_diamond (h : Diamond) :
    OtherPropsFrontier02T5AndCountCompactAndNotSeqCompact := by
  obtain ⟨X, _, _, _, hX⟩ := op4870_of_diamond h
  exact ⟨X, inferInstance, inferInstance, inferInstance, hX⟩

/-- Given a normal binary Souslin tree, the cone over a compact Suslin interval witnesses
TBE-OP-5240. -/
theorem op5240_of_binarySouslinTree (h : SuslinLine.ExistsBinarySouslinTree) :
    OtherPropertiesRowMUA7x112RegularAndCompletelyNormalAndPathConnectedAndLoH2A5AED := by
  let X := SuslinProductCone.Interval h
  let Y := UniformCone X
  let : CompactSpace Y := UniformCone.compactSpace
  let : PerfectlyNormalSpace Y := UniformCone.perfectlyNormalSpace
  let : FirstCountableTopology Y :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  refine ⟨Y, inferInstance, inferInstance, inferInstance, UniformCone.locallyConnectedSpace,
    ?_, inferInstance, inferInstance, inferInstance⟩
  intro hY
  let : LocallyPathConnectedSpace X := UniformCone.locallyPathConnectedSpace_of
  let : DiscreteTopology X := TotallyPathDisconnectedSpace.discreteTopology
  let : Subsingleton X := subsingleton_of_discreteTopology_of_preconnectedSpace
  exact not_nontrivial X (inferInstance : Nontrivial X)

end TopologyByExample.OpenProblems.Conditional.OtherProperties
