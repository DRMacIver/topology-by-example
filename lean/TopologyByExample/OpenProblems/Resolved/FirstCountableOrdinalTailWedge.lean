/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.SineContinuumNetwork
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures

/-!
# First countability of the sine network extension wedge

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FirstCountableOrdinalTailWedge

/-- Adding the ordinal tail preserves first countability but destroys second countability. -/
public theorem op11728 : FrontierMined.GeneralObstructionRowMUA11728 := by
  let S := SineContinuumNetwork.Space
  let T := RightOrderOmegaOneTail S
  let E := OpenExtension T
  have := hasClosedPoint_of_t1Space (X := ℝ)
  have : HasClosedPoint E := hasClosedPoint_openExtension
  have : LocallyConnectedSpace T :=
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.mpr inferInstance
  have : SeparableSpace T := RightOrderOmegaOneTail.separableSpace_iff.mpr inferInstance
  have : FirstCountableTopology T :=
    RightOrderOmegaOneTail.firstCountableTopology_iff.mpr inferInstance
  refine ⟨ClosedPointWedge E ℝ, inferInstance,
    ClosedPointWedge.normalSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.pathPreconnectedSpace_iff.mpr ⟨OpenExtension.pathPreconnectedSpace,
      inferInstance⟩,
    ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, ?_,
    ClosedPointWedge.firstCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, ?_,
    ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, ?_,
    ClosedPointWedge.weaklyLocallyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩⟩
  · intro h
    have := RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.mp
      (OpenExtension.locallyPathConnectedSpace_iff.mp
        (ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).1)
    obtain ⟨x, y, hxy⟩ := exists_pair_ne S
    have hp : PathPreconnectedSpace S := pathPreconnectedSpace_of_locallyPathConnectedSpace
    exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y (hp.joined x y))
  · intro h
    have := OpenExtension.secondCountableTopology_iff.mp
      (ClosedPointWedge.secondCountableTopology_iff.mp h).1
    exact RightOrderOmegaOneTail.not_lindelofSpace (X := S) inferInstance
  · intro h
    have := (ClosedPointWedge.seqCompactSpace_iff.mp h).2
    have : CompactSpace ℝ := LindelofSpace.compactSpace
    exact not_bddAbove_univ (isCompact_univ (X := ℝ)).bddAbove

end TopologyByExample.OpenProblems.Resolved.FirstCountableOrdinalTailWedge
