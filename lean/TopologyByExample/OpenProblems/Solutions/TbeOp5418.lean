/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5418: the disjoint union of finite powers of the pseudo-arc

We prove `PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A` (in
`FrontierMined`). The witness is `SigmaPA`, the countable disjoint union of the finite powers
`PA^(n + 1)` (`n ∈ ℕ`). It is Polish, totally path-disconnected, weakly infinite-dimensional (it
is countable-dimensional), and not finite-dimensional (the `n`-th summand does not have covering
dimension `≤ n`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5418

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5418 holds: the disjoint union of finite powers of the pseudo-arc realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A :=
  ⟨Sweep30F1Witnesses.SigmaPA,
    inferInstance,
    Sweep30F1Witnesses.sigmaPA_completelyMetrizable,
    Sweep30F1Witnesses.sigmaPA_not_finiteDimensional,
    Sweep30F1Witnesses.sigmaPA_separable,
    Sweep30F1Witnesses.sigmaPA_totallyPathDisconnected,
    Sweep30F1Witnesses.sigmaPA_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5418
