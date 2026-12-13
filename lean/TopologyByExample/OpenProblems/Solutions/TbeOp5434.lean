/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5434: the square of the pseudo-arc plus two isolated points

We prove `PolishSpacesRowMUA4x082NotConnectedAndTotallyPathDisconnectedAndLocallyCoHA4A5E0` (in
`FrontierMined`). The witness is `(PA × PA) ⊕ Bool`, the disjoint sum of the Cartesian square of
the pseudo-arc with a two-point discrete space. It is compact metrizable (hence Polish and locally
compact), disconnected, totally path-disconnected, and does not have covering dimension at most
one (it contains `PA × PA` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5434

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5434 holds: the square of the pseudo-arc plus two isolated points realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA4x082NotConnectedAndTotallyPathDisconnectedAndLocallyCoHA4A5E0 :=
  ⟨(Sweep30F1Witnesses.PA × Sweep30F1Witnesses.PA) ⊕ Bool,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.paSqBool_not_preconnected,
    Sweep30F1Witnesses.paSqBool_not_dimAtMostOne,
    Sweep30F1Witnesses.paSqBool_locallyCompact,
    inferInstance,
    Sweep30F1Witnesses.paSqBool_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5434
