/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5396: the disjoint union of Euclidean spaces R^(n+1)

We prove `PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3` (in
`FrontierMined`). The witness is `SigmaEuclid`, the countable disjoint union of the Euclidean
spaces `ℝ^(n + 1)` (`n ∈ ℕ`). It is Polish, countable dense homogeneous (each summand is countable
dense homogeneous and open), countable-dimensional (hence weakly infinite-dimensional), and not
finite-dimensional (the `n`-th summand has covering dimension `n + 1`). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5396

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5396 holds: the disjoint union of Euclidean spaces R^(n+1) realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3 :=
  ⟨Sweep30F1Witnesses.SigmaEuclid,
    inferInstance,
    Sweep30F1Witnesses.sigmaEuclid_completelyMetrizable,
    Sweep30F1Witnesses.sigmaEuclid_cdh,
    Sweep30F1Witnesses.sigmaEuclid_countableDimensional,
    Sweep30F1Witnesses.sigmaEuclid_not_finiteDimensional,
    Sweep30F1Witnesses.sigmaEuclid_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5396
