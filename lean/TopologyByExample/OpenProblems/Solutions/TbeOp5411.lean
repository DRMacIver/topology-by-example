/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5411: the wedge of two copies of ℝ^ℕ

We prove `PolishSpacesRowMUA3x059LocallyConnectedAndNowhereLocallyCompactAndNotHomogeneous` (in
`FrontierMined`). The witness is `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)`, two copies of the countable
product of real lines joined at a point. It is Polish, locally connected, path connected, nowhere
locally compact (both summands are), and not homogeneous (hence not bihomogeneous), because the
wedge point is a cut point whereas no other point disconnects the space. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5411

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5411 holds: the wedge of two copies of ℝ^ℕ realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x059LocallyConnectedAndNowhereLocallyCompactAndNotHomogeneous :=
  ⟨ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ),
    inferInstance,
    Sweep30F1Witnesses.realPowerWedge_completelyMetrizable,
    Sweep30F1Witnesses.realPowerWedge_not_homogeneous,
    Sweep30F1Witnesses.realPowerWedge_locallyConnected,
    Sweep30F1Witnesses.realPowerWedge_nowhereLocallyCompact,
    Sweep30F1Witnesses.realPowerWedge_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5411
