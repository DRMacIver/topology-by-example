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
# TBE-OP-5261: Disconnected, locally connected, seq. compact, T₁, not Urysohn, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA6x135T1AndNotUrysohnAndNotConnectedAndLocallyConnectHA86D58`
using the disjoint union `CofiniteTopology ℕ ⊕ SigmaUnitInterval`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5261

/-- `CofiniteTopology ℕ ⊕ SigmaUnitInterval` realizes TBE-OP-5261. -/
theorem proved :
    OtherPropertiesRowMUA6x135T1AndNotUrysohnAndNotConnectedAndLocallyConnectHA86D58 := by
  have : LocallyConnectedSpace (CofiniteTopology ℕ) := CofiniteNat.locallyConnectedSpace
  have : LocallyConnectedSpace SigmaUnitInterval := SigmaUnitInterval.locallyConnectedSpace
  have : SeqCompactSpace (CofiniteTopology ℕ) := cofiniteNat_seqCompactSpace
  have : SeqCompactSpace SigmaUnitInterval := SigmaUnitInterval.seqCompactSpace
  refine ⟨CofiniteTopology ℕ ⊕ SigmaUnitInterval, inferInstance, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact not_preconnectedSpace_sum
  · exact inferInstance
  · exact seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact inferInstance
  · intro h
    have : T25Space (CofiniteTopology ℕ) := (t25Space_sum_iff.1 h).1
    exact CofiniteNat.not_t2Space inferInstance
  · intro _
    have hinr : Topology.IsClosedEmbedding
        (Sum.inr : SigmaUnitInterval → CofiniteTopology ℕ ⊕ SigmaUnitInterval) :=
      Topology.IsClosedEmbedding.inr
    exact SigmaUnitInterval.not_weaklyLocallyCompactSpace hinr.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5261
