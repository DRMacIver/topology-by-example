/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Spaces.LexicographicSquare

/-!
# TBE-OP-5259: Connected, locally connected, normal, not path connected, seq. compact, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA6x132NormalAndConnectedAndNotPathConnectedAndLocallyHB82033`
using `PointedTail LexicographicSquare x₀ (ℕ → LeftRay)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5259

/-- `PointedTail LexicographicSquare x₀ (ℕ → LeftRay)` realizes TBE-OP-5259. -/
theorem proved :
    OtherPropertiesRowMUA6x132NormalAndConnectedAndNotPathConnectedAndLocallyHB82033 := by
  let x₀ : LexicographicSquare := toLex (0, 0)
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : LocallyPathConnectedSpace (ℕ → LeftRay) := piNat_leftRay_locallyPathConnectedSpace
  have : LocallyConnectedSpace (ℕ → LeftRay) := inferInstance
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : PreconnectedSpace (ℕ → LeftRay) := inferInstance
  refine ⟨PointedTail LexicographicSquare x₀ (ℕ → LeftRay), inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.locallyConnectedSpace
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.not_pathPreconnectedSpace LexicographicSquare.not_pathPreconnectedSpace
  · exact PointedTail.seqCompactSpace
  · exact PointedTail.not_weaklyLocallyCompactSpace_right
      piNat_leftRay_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5259
