/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.FixedPoint
public import TopologyByExample.OpenProblems.ContinuaAndDimension

/-!
# Bing's question on uniquely arcwise connected plane continua

Use the standard identification of the real plane with the complex plane.
The catalogue's hypothesis on endpoints supplies uniqueness of arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-0489. Every uniquely arcwise connected plane continuum has the
fixed-point property. -/
theorem uniquelyArcwiseConnectedPlaneContinuumFPP :
    ContinuaAndDimension.UniquelyArcwiseConnectedPlaneContinuumFPP := by
  rintro K ⟨⟨hn, hc, _, _⟩, _⟩ ha hu f hf
  let : PathConnectedSpace K := PathPreconnectedSpace.pathConnectedSpace
  have he : Topology.IsEmbedding (fun x : K ↦ Complex.equivRealProdCLM.symm x.val) :=
    Complex.equivRealProdCLM.symm.toHomeomorph.isEmbedding.comp Topology.IsEmbedding.subtypeVal
  exact PlaneFixed.fixedPoint he hu hf

end TopologyByExample.OpenProblems.Solutions
