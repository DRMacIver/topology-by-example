/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.SineContinuumNetwork
import TopologyByExample.Spaces.TopologistsSineCurveChain
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Completely normal wedges with a compact open extension

Adding an ordinal tail obstructs second countability. Adding a closed point
then provides both compactness and a basepoint for attaching a noncompact
space. Neither question requires the T₁ axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactOrdinalTailWedges

private abbrev S := SineContinuumNetwork.Space
private abbrev T := RightOrderOmegaOneTail S
private abbrev E := OpenExtension T

private local instance : HasClosedPoint E := hasClosedPoint_openExtension

private local instance : SeparableSpace T :=
  RightOrderOmegaOneTail.separableSpace_iff.mpr inferInstance

private theorem not_second : ¬SecondCountableTopology E := by
  intro h
  have := OpenExtension.secondCountableTopology_iff.mp h
  exact RightOrderOmegaOneTail.not_lindelofSpace (X := S) inferInstance

private theorem not_local : ¬LocallyPathConnectedSpace E := by
  intro h
  have := RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.mp
    (OpenExtension.locallyPathConnectedSpace_iff.mp h)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne S
  have hp : PathPreconnectedSpace S := pathPreconnectedSpace_of_locallyPathConnectedSpace
  exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y (hp.joined x y))

/-- The real line forces failure of sequential compactness. -/
public theorem op11710 : FrontierMined.GeneralObstructionRowMUA11710 := by
  have := hasClosedPoint_of_t1Space (X := ℝ)
  have : LocallyConnectedSpace T := RightOrderOmegaOneTail.locallyConnectedSpace_iff.mpr
    inferInstance
  refine ⟨ClosedPointWedge E ℝ, inferInstance,
    ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ OpenExtension.not_perfectlyNormalSpace
      (ClosedPointWedge.perfectlyNormalSpace_iff.mp h).1,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_local (ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).1,
    fun h ↦ not_second (ClosedPointWedge.secondCountableTopology_iff.mp h).1,
    ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, ?_,
    ClosedPointWedge.weaklyLocallyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩⟩
  intro h
  have := (ClosedPointWedge.seqCompactSpace_iff.mp h).2
  have : CompactSpace ℝ := LindelofSpace.compactSpace
  exact not_bddAbove_univ (isCompact_univ (X := ℝ)).bddAbove

open Spaces.TopologistsSineCurveChain

/-- A chain of sine curves forces failure of path connectedness and compactness. -/
public theorem op11725 : FrontierMined.GeneralObstructionRowMUA11725 := by
  have := fixedPoint
  have : Nonempty Space := by
    obtain ⟨x, _⟩ := fixedPoint.out id continuous_id
    exact ⟨x⟩
  have := PolishSpaces.fixedPointProperty_preconnected (X := Space)
  have := hasClosedPoint_of_t1Space (X := Space)
  exact ⟨ClosedPointWedge E Space, inferInstance,
    ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ OpenExtension.not_perfectlyNormalSpace
      (ClosedPointWedge.perfectlyNormalSpace_iff.mp h).1,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_pathPreconnectedSpace (ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2,
    fun h ↦ not_second (ClosedPointWedge.secondCountableTopology_iff.mp h).1,
    ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, separableSpace⟩,
    fun h ↦ not_compact (ClosedPointWedge.compactSpace_iff.mp h).2,
    ClosedPointWedge.weaklyLocallyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.CompactOrdinalTailWedges
