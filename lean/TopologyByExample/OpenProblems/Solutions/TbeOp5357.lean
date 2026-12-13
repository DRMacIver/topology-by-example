/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5357: the square of the pseudo-arc

We prove `PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460` (in
`FrontierMined`). The witness is `PA × PA`, the Cartesian square of the pseudo-arc. It is compact
metrizable (hence Polish), totally path-disconnected (product of totally path-disconnected
spaces), countable-dimensional (hence weakly infinite-dimensional, as a product of two `dim ≤ 1`
spaces), and has covering dimension greater than one (proved via `ε`-maps to the square and
Brouwer's fixed-point theorem). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5357

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5357 holds: the square of the pseudo-arc realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460 :=
  ⟨Sweep30F1Witnesses.PA × Sweep30F1Witnesses.PA,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.paSq_not_dimAtMostOne,
    inferInstance,
    Sweep30F1Witnesses.paSq_totallyPathDisconnected,
    Sweep30F1Witnesses.paSq_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5357
