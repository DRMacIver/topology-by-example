/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsBlocks
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.WedgeAndTailProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness

/-!
# A nonseparable continuum from the same model

Use a disjoint sum with Cantor space or an interval to prescribe dimension.
The split and unsplit Souslin intervals give nonseparable versions, using
a wedge for the connected case.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open TowerPaths TopologicalSpace CompactProfiles CompactHausdorff Cardinal

/-- Wedging the two continua gives the connected nonseparable case. -/
theorem op5893 (H : Forcing.Dow.Walk.Hypothesis) :
    CompactProfile0011001000001100010000000001 := by
  obtain ⟨X, τ, hX, ht, hw, hs, hn, hr, hq, hc, hp⟩ := op5920 H
  have hx : Nonempty X := by
    by_contra! hem
    exact hn ⟨fun A x ↦ isEmptyElim x⟩
  let Y := SuslinProductCone.Interval H.2
  have : HasClosedPoint X := hasClosedPoint_of_t1Space
  have : HasClosedPoint Y := hasClosedPoint_of_t1Space
  exact ⟨ClosedPointWedge X Y, inferInstance,
    Solutions.Sweep30E2Wedges.closedPointWedge_compactSpace_iff.mpr ⟨hX, inferInstance⟩,
    ClosedPointWedge.t2Space_iff.mpr ⟨ht, inferInstance⟩,
    wedge_cardinalityAtMostContinuum_iff.mpr ⟨hw, (interval H.2).1⟩,
    fun h ↦ SuslinProductCone.interval_not_separable H.2
      (ClosedPointWedge.separableSpace_iff.mp h).2,
    wedge_ccc_iff.mpr ⟨countableChainCondition_of_separableSpace, (interval H.2).2⟩,
    fun h ↦ hn (wedge_countablyTight_iff.mp h).1, fun h ↦ hr (wedge_radial_iff.mp h).1,
    ClosedPointWedge.seqCompactSpace_iff.mpr ⟨hq, inferInstance⟩,
    ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨hc, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨hp, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
