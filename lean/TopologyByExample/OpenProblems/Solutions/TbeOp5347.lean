/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.PseudoArc

/-!
# TBE-OP-5347: 1st ctbl, not LC, normal, not path conn., separable, seq. compact, T₀, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195`
using the disjoint union `(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5347

/-- `(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space` realizes TBE-OP-5347. -/
theorem proved :
    OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : TopologicalSpace.SeparableSpace (ℕ → LeftRay) := piNat_leftRay_separableSpace
  refine ⟨(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · intro h
    exact PseudoArcConstruction.not_locallyConnectedSpace (locallyConnectedSpace_sum_iff.1 h).2
  · exact inferInstance
  · exact not_pathPreconnectedSpace_sum
  · exact inferInstance
  · exact seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact inferInstance
  · intro _
    have hinl : Topology.IsClosedEmbedding
        (Sum.inl : (ℕ → LeftRay) → (ℕ → LeftRay) ⊕ PseudoArcConstruction.Space) :=
      Topology.IsClosedEmbedding.inl
    exact piNat_leftRay_not_weaklyLocallyCompactSpace hinl.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5347
