/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Operators.Sum

/-!
# TBE-OP-5315: Disconnected, count. compact, 1st ctbl, LPC, normal, separable, T₀, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA8x201T0AndNormalAndNotConnectedAndLocallyPathConnectH27D6F5`
using the disjoint union `(ℕ → LeftRay) ⊕ Unit`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5315

/-- `(ℕ → LeftRay) ⊕ Unit` realizes TBE-OP-5315. -/
theorem proved :
    OtherPropertiesRowMUA8x201T0AndNormalAndNotConnectedAndLocallyPathConnectH27D6F5 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : LocallyPathConnectedSpace (ℕ → LeftRay) := piNat_leftRay_locallyPathConnectedSpace
  have : TopologicalSpace.SeparableSpace (ℕ → LeftRay) := piNat_leftRay_separableSpace
  have : SeqCompactSpace ((ℕ → LeftRay) ⊕ Unit) :=
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨(ℕ → LeftRay) ⊕ Unit, inferInstance, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact not_preconnectedSpace_sum
  · exact inferInstance
  · exact inferInstance
  · exact locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance
  · intro _
    have hinl : Topology.IsClosedEmbedding
        (Sum.inl : (ℕ → LeftRay) → (ℕ → LeftRay) ⊕ Unit) :=
      Topology.IsClosedEmbedding.inl
    exact piNat_leftRay_not_weaklyLocallyCompactSpace hinl.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5315
