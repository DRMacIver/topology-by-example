/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5379: Pol compactum with shrinking intervals attached at a dense sequence

We prove `PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8` (in
`FrontierMined`). The witness is `PolNoIso`, obtained from Pol's weakly infinite-dimensional
non-countable-dimensional compactum by attaching shrinking unit intervals at a countable dense
sequence. It is compact metrizable (hence Polish), has no isolated points, is not
countable-dimensional (it contains `PolCompactum` as a closed subspace), and is weakly
infinite-dimensional (as a countable union of closed weakly infinite-dimensional subspaces). A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5379

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5379 holds: Pol compactum with shrinking intervals attached at a dense sequence
realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8 :=
  ⟨Sweep30F1Witnesses.PolNoIso,
    inferInstance,
    Sweep30F1Witnesses.polNoIso_completelyMetrizable,
    Sweep30F1Witnesses.polNoIso_not_countableDimensional,
    Sweep30F1Witnesses.polNoIso_not_hasIsolatedPoint,
    Sweep30F1Witnesses.polNoIso_separable,
    Sweep30F1Witnesses.polNoIso_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5379
