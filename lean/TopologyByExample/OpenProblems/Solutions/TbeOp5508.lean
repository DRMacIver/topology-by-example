/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Deep1PolishHighDimTD

/-!
# Solution to TBE-OP-5508

We prove
`FrontierMined.PolishSpacesRowMUA3x157HasCountableDispersionSetAndNotFiniteDimensionalAnH7E196D`:
there exists a weakly infinite-dimensional Polish space with a countable dispersion set that is
not finite-dimensional.

The witness is the countable disjoint sum `HighDimTDSum = Σ n : ℕ, FinRSW (n + 1)` constructed in
`Deep1PolishHighDimTD`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5508

open FrontierMined in
/-- There exists a weakly infinite-dimensional Polish space with a countable dispersion set
that is not finite-dimensional. -/
theorem solution :
    PolishSpacesRowMUA3x157HasCountableDispersionSetAndNotFiniteDimensionalAnH7E196D := by
  obtain ⟨X, hT, hCM, hSep, hDisp, _, hWID, hNotFin, _⟩ := Deep1PolishHighDimTD.exists_space
  exact ⟨X, hT, hCM, hNotFin, hDisp, hSep, hWID⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5508
