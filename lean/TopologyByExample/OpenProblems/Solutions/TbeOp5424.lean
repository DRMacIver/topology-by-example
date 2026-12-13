/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5424: the disjoint sum of the real line and the Euclidean plane

We prove `PolishSpacesRowMUA5x072LocallyConnectedAndSigmaCompactAndNotHasIsolatedPoHD1954A` (in
`FrontierMined`). The witness is `ℝ ⊕ (ℝ × ℝ)`. It is Polish, locally compact, σ-compact, locally
connected, has no isolated points, and is countable dense homogeneous (both summands are). It is
not homogeneous (hence not bihomogeneous), because removing a point disconnects the `ℝ` component
but leaves the `ℝ × ℝ` component connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5424

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5424 holds: the disjoint sum of the real line and the Euclidean plane realizes
the row. -/
theorem proved :
    PolishSpacesRowMUA5x072LocallyConnectedAndSigmaCompactAndNotHasIsolatedPoHD1954A :=
  ⟨ℝ ⊕ (ℝ × ℝ),
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_not_bihomogeneous,
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_cdh,
    Sweep30F1Witnesses.realSumPlane_not_hasIsolatedPoint,
    Sweep30F1Witnesses.realSumPlane_locallyConnected,
    inferInstance,
    Sweep30F1Witnesses.realSumPlane_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5424
