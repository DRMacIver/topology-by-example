/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Spaces.SineContinuumNetwork
import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Locally connected wedges on a network of sine continua

The network admits no nonconstant paths. Its cone is path connected but fails local
path connectedness. Wedges with the Sierpiński space and the continuum cube supply
the respective failures of regularity and second countability.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SineNetworkWedges

open FrontierMined Solutions.Sweep29E2Sums

private abbrev S := SineContinuumNetwork.Space

private theorem no_path : ¬ PathPreconnectedSpace S := by
  intro hp
  obtain ⟨x, y, hxy⟩ := exists_pair_ne S
  exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y (hp.joined x y))

/-- TBE-OP-11668. The Sierpiński summand is normal and nonregular. -/
public theorem op11668 : GeneralObstructionRowMUA11668 := by
  have := hasClosedPoint_of_compactSpace_t0Space (X := Prop)
  have := hasClosedPoint_of_t1Space (X := S)
  have := Sierpinski.pathPreconnectedSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := ultraconnectedSpace
  exact ⟨ClosedPointWedge Prop S, inferInstance,
    fun h ↦ not_regularSpace (ClosedPointWedge.regularSpace_iff.mp h).1,
    ClosedPointWedge.normalSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ no_path (ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2,
    ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩⟩

/-- TBE-OP-11675. The continuum cube obstructs second countability. -/
public theorem op11675 : GeneralObstructionRowMUA11675 := by
  have := hasClosedPoint_of_t1Space (X := UniformCone S)
  have := hasClosedPoint_of_t1Space (X := ContinuumCube)
  have := ContinuumCube.injectivelyPathConnectedSpace
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have hn : ¬ SecondCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  refine ⟨ClosedPointWedge (UniformCone S) ContinuumCube, inferInstance,
    ClosedPointWedge.regularSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.pathPreconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨UniformCone.locallyConnectedSpace,
      inferInstance⟩, fun h ↦ ?_, fun h ↦ hn (ClosedPointWedge.secondCountableTopology_iff.mp h).2,
    ClosedPointWedge.separableSpace_iff.mpr ⟨UniformCone.separableSpace_iff.mpr inferInstance,
      ContinuumCube.separableSpace⟩,
    ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨UniformCone.sigmaCompactSpace_iff.mpr inferInstance,
      inferInstance⟩⟩
  have := (ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).1
  have : LocallyPathConnectedSpace S := UniformCone.locallyPathConnectedSpace_of
  exact no_path pathPreconnectedSpace_of_locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Resolved.SineNetworkWedges
