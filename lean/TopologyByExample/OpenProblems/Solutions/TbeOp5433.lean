/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5433: the union of [0, 1] and the irrationals in [√2 + 1, 3)

We prove `PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00` (in
`FrontierMined`). The witness is `IntervalPlusIrrationals`, the `G_δ` subspace `[0, 1] ∪ ([√2 + 1,
3) \ ℚ)` of `ℝ`. It is Polish, embeds in `ℝ`, and is linearly orderable by the subspace order from
`ℝ` (since `1` and `√2 + 1` are adjacent). It is neither totally path-disconnected nor totally
disconnected (it contains `[0, 1]`), is not locally compact (its clopen irrational piece is
nowhere locally compact), and is not countable dense homogeneous (its compact summand `[0, 1]` is
not). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5433

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5433 holds: the union of [0, 1] and the irrationals in [√2 + 1, 3) realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00 :=
  ⟨Sweep30F1Witnesses.IntervalPlusIrrationals,
    inferInstance,
    Sweep30F1Witnesses.intervalPlusIrr_completelyMetrizable,
    Sweep30F1Witnesses.intervalPlusIrr_not_cdh,
    Sweep30F1Witnesses.intervalPlusIrr_linearlyOrderable,
    Sweep30F1Witnesses.intervalPlusIrr_not_locallyCompact,
    Sweep30F1Witnesses.intervalPlusIrr_separable,
    Sweep30F1Witnesses.intervalPlusIrr_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5433
