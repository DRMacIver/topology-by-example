/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.LeafBundle009

/-!
# A cone over Tsaban's non-D-space

Under CH the base is hereditarily Lindelöf and totally disconnected. The former
property passes to the cone, and the latter gives the fixed-point property. The
D-space property would pass to the closed base.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems
open Cardinal TopologicalSpace

/-- TBE-OP-11342 has an affirmative answer under CH. -/
public theorem tsabanCone (hCH : continuum.{0} = ℵ₁) : FrontierMined.RankedTriple0397 := by
  obtain ⟨X, hl, hd⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have : HereditarilyLindelofSpace (UniformCone X) :=
    SatW1.uniformCone_hereditarilyLindelofSpace_iff.mpr hl
  have : ParacompactSpace (UniformCone X) := ParacompactSpace.of_regularSpace_of_lindelofSpace
  exact ⟨UniformCone X, inferInstance,
    TotallyDisconnectedConeFixedPoint.fixedPointProperty_uniformCone,
    submeta_of_metacompact, fun h ↦ hd (h.of_closedEmbedding UniformCone.isClosedEmbedding_base)⟩

end TopologyByExample.OpenProblems
