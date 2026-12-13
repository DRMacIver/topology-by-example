/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Deep1PolishHighDimTD

/-!
# Solution to TBE-OP-5394

We prove
`FrontierMined.PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0`:
there exists a weakly infinite-dimensional Polish space with a countable dispersion set whose
covering dimension is not at most `1`.

The witness is the countable disjoint sum `HighDimTDSum = Σ n : ℕ, FinRSW (n + 1)` constructed in
`Deep1PolishHighDimTD`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5394

open FrontierMined in
/-- There exists a weakly infinite-dimensional Polish space with a countable dispersion set
that does not have covering dimension at most `1`. -/
theorem solution :
    PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0 := by
  obtain ⟨X, hT, hCM, hSep, hDisp, _, hWID, _, hNotDim1⟩ := Deep1PolishHighDimTD.exists_space
  exact ⟨X, hT, hCM, hNotDim1, hDisp, hSep, hWID⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5394
