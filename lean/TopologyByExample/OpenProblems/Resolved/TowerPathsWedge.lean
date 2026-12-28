/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRadial
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.WedgeAndTailProperties
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Adjoining a Souslin continuum to the tower continuum

The σ-centred tower model has a binary Souslin tree. A closed-point wedge with
the corresponding Souslin interval retains radiality and uncountable tightness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths

open TopologicalSpace CompactProfiles CompactHausdorff

/-- TBE-OP-5895. The Souslin summand gives nonseparability with the countable chain
condition, and the tower summand gives uncountable tightness. -/
theorem op5895 (H : Hypothesis) : CompactProfile0011001000011100010000000001 := by
  obtain ⟨X, τ, hX, ht, hs, hn, hr, hc, hp⟩ := op5923 H
  have hx : Nonempty X := by
    by_contra! hem
    exact hn ⟨fun A x ↦ isEmptyElim x⟩
  let Y := SuslinProductCone.Interval H.1
  have : HasClosedPoint X := hasClosedPoint_of_t1Space
  have : HasClosedPoint Y := hasClosedPoint_of_t1Space
  let L := SuslinLine.chosenLine H.1
  have hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
    ccc_of_continuous_surjective (SuslinDoubleArrow.continuous_proj L)
      (SuslinDoubleArrow.surjective_proj L) (SuslinDoubleArrow.countableChainCondition L)
  exact ⟨ClosedPointWedge X Y, inferInstance,
    Solutions.Sweep30E2Wedges.closedPointWedge_compactSpace_iff.mpr ⟨hX, inferInstance⟩,
    ClosedPointWedge.t2Space_iff.mpr ⟨ht, inferInstance⟩,
    fun h ↦ SuslinProductCone.interval_not_separable H.1
      (ClosedPointWedge.separableSpace_iff.mp h).2,
    wedge_ccc_iff.mpr ⟨countableChainCondition_of_separableSpace, hy⟩,
    fun h ↦ hn (wedge_countablyTight_iff.mp h).1,
    wedge_radial_iff.mpr ⟨hr, frechetUrysohn_radial⟩,
    ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨hc, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨hp, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.TowerPaths
