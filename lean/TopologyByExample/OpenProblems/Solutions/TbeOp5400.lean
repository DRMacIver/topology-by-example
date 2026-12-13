/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5400: the wedge of two pseudo-arcs

We prove `PolishSpacesRowMUA3x048TotallyPathDisconnectedAndFixedPointPropertyAndNotHF7DC85` (in
`FrontierMined`). The witness is `ClosedPointWedge PA PA`, the one-point union of two copies of
the pseudo-arc. It is compact metrizable (hence Polish), connected, totally path-disconnected, has
the fixed-point property (wedge of two spaces with the fixed-point property), is not biconnected
(it contains two disjoint nondegenerate continua), and is not homogeneous (hence not
bihomogeneous), because the wedge point is a cut point whereas no other point disconnects the
space. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5400

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5400 holds: the wedge of two pseudo-arcs realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x048TotallyPathDisconnectedAndFixedPointPropertyAndNotHF7DC85 :=
  ⟨ClosedPointWedge Sweep30F1Witnesses.PA Sweep30F1Witnesses.PA,
    inferInstance,
    Sweep30F1Witnesses.paWedge_completelyMetrizable,
    Sweep30F1Witnesses.paWedge_fpp,
    Sweep30F1Witnesses.paWedge_not_homogeneous,
    Sweep30F1Witnesses.paWedge_separable,
    Sweep30F1Witnesses.paWedge_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5400
