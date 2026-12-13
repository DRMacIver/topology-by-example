/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5432: two disjoint copies of the dyadic solenoid times the real line

We prove `PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5` (in
`FrontierMined`). The witness is `(S × ℝ) × Bool`, two disjoint copies of the product of the
dyadic solenoid `S` with the real line `ℝ`. It is Polish, disconnected, homogeneous (product of
bihomogeneous spaces), not locally connected (its open continuous image `S` is not), and neither
totally path-disconnected nor totally disconnected (it contains copies of `ℝ`). All facts are
proved in `Sweep30F1Witnesses` and `SolenoidProducts`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5432

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5432 holds: two disjoint copies of the dyadic solenoid times the real line
realizes the row. -/
theorem proved :
    PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5 :=
  ⟨(SolenoidProducts.S × ℝ) × Bool,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.solenoidRealBool_not_preconnected,
    Sweep30F1Witnesses.solenoidRealBool_homogeneous,
    Sweep30F1Witnesses.solenoidRealBool_not_locallyConnected,
    inferInstance,
    Sweep30F1Witnesses.solenoidRealBool_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5432
