/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# TBE-OP-5289: a σ-compact, locally path connected $T_1$ space, not separable or path connected

We prove that there is a $T_1$, σ-compact, locally path connected space that is neither separable
nor path connected. The witness is the sum `X ⊕ X` of two copies of the compact uncountable star `X`
(`CompactUncountableStar`): it is compact, Hausdorff and locally arc connected, and it fails the
countable chain condition, so it is not separable. These properties pass to (and, for separability,
back from) a finite sum, and a sum of two nonempty spaces is not path connected. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5289

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5289 holds: the sum of two copies of the compact uncountable star is $T_1$, σ-compact and
locally path connected, but neither separable nor path connected. -/
theorem proved :
    OtherPropertiesRowMUA5x167T1AndNotPathConnectedAndLocallyPathConnectedAndHA93020 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  refine ⟨CompactUncountableStar ⊕ CompactUncountableStar, inferInstance,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    not_pathPreconnectedSpace_sum, fun h ↦ ?_,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩, inferInstance⟩
  have := (TopologicalSpace.separableSpace_sum_iff.1 h).1
  exact CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5289
