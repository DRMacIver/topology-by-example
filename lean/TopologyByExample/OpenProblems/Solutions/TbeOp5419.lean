/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5419: the wedge of the comb space and the closed square

We prove `PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE` (in
`FrontierMined`). The witness is `ClosedPointWedge CombSpace (I × I)`, the one-point union of the
compact planar comb space with the closed unit square. It is compact metrizable (hence Polish),
connected, not locally connected (the comb space is not), has the fixed-point property (wedge of
two spaces with the fixed-point property), is finite-dimensional (hence countable-dimensional),
and has covering dimension greater than one (it contains `I × I`). A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5419

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5419 holds: the wedge of the comb space and the closed square realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE :=
  ⟨ClosedPointWedge CombSpace (unitInterval × unitInterval),
    inferInstance,
    Sweep30F1Witnesses.combSq_completelyMetrizable,
    Sweep30F1Witnesses.combSq_preconnected,
    Sweep30F1Witnesses.combSq_countableDimensional,
    Sweep30F1Witnesses.combSq_not_dimAtMostOne,
    Sweep30F1Witnesses.combSq_not_locallyConnected,
    Sweep30F1Witnesses.combSq_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5419
