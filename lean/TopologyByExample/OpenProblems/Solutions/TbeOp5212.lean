/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5212: normal, connected, not path connected, countably compact, not seq. compact, not WLC

TBE-OP-5212 (`OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB`)
asks for a normal, connected, non-path-connected, countably compact, non-sequentially-compact,
non-weakly-locally-compact space.

This file proves the statement in ZFC (`proved`) using `LeftRayCard.NormConnSpace`, the product
`(ContinuumCube × PseudoArcConstruction.Space) × (ℕ → LeftRayCard bigCard)` where `bigCard` is a
regular cardinal strictly larger than `2 ^ #(ContinuumCube × PseudoArcConstruction.Space)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5212

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5212** holds in ZFC: `LeftRayCard.NormConnSpace` is normal, connected, not path
connected, countably compact, not sequentially compact, and not weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB :=
  ⟨LeftRayCard.NormConnSpace, inferInstance,
    LeftRayCard.preconnectedSpace_normConn,
    LeftRayCard.countablyCompactSpace_normConn,
    LeftRayCard.normalSpace_normConn,
    LeftRayCard.not_pathPreconnectedSpace_normConn,
    LeftRayCard.not_seqCompactSpace_normConn,
    LeftRayCard.not_weaklyLocallyCompactSpace_normConn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5212
