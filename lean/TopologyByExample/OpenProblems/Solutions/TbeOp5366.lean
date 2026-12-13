/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5366: the dyadic-coordinate subgroup of l2

We prove `PolishSpacesRowMUA3x011TotallyPathDisconnectedAndNotZeroDimensionalAndBihH6A04AE` (in
`FrontierMined`). The witness is `DyadicL2Group`, the closed additive subgroup of `ℓ²` consisting
of sequences with `n`-th coordinate in `(1 / 2^n) ℤ`. It is a separable complete topological group
(hence Polish and bihomogeneous), totally disconnected (hence totally path-disconnected), and not
zero-dimensional (every clopen neighborhood of the origin contains points of norm at least `1/2`,
by the Erdős-type inductive construction). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5366

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5366 holds: the dyadic-coordinate subgroup of l2 realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x011TotallyPathDisconnectedAndNotZeroDimensionalAndBihH6A04AE :=
  ⟨Sweep30F1Witnesses.DyadicL2Group,
    inferInstance,
    Sweep30F1Witnesses.dyadicL2_bihomogeneous,
    Sweep30F1Witnesses.dyadicL2_completelyMetrizable,
    Sweep30F1Witnesses.dyadicL2_separable,
    Sweep30F1Witnesses.dyadicL2_totallyPathDisconnected,
    Sweep30F1Witnesses.dyadicL2_not_zeroDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5366
