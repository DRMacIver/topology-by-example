/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5402: a Polish dispersion-point space containing RSWSpace

We prove `PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F` (in
`FrontierMined`). The witness is `HighDimDispersion`, obtained by collapsing `T × RSWSpace` to a
point in `ClopenTransversalSeed.Space × RSWSpace` with the shortcut metric. It is Polish, has a
dispersion point (hence is biconnected, has a countable dispersion set, and has no isolated
points), and contains `RSWSpace` as a closed slice (hence is neither finite-dimensional nor
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5402

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5402 holds: a Polish dispersion-point space containing RSWSpace realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F :=
  ⟨Sweep30F1Witnesses.HighDimDispersion,
    inferInstance,
    Sweep30F1Witnesses.hdd_completelyMetrizable,
    Sweep30F1Witnesses.hdd_not_countableDimensional,
    Sweep30F1Witnesses.hdd_hasCountableDispersionSet,
    Sweep30F1Witnesses.hdd_not_hasIsolatedPoint,
    Sweep30F1Witnesses.hdd_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5402
