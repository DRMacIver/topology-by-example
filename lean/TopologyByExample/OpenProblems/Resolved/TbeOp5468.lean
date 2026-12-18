/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.Theorems.PeanoRecognitionContractible

/-!
# TBE-OP-5468

A contractible bihomogeneous Polish space with a countable dispersion set is linearly orderable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5468

open FrontierMined

/-- No such non-orderable space exists, even with homogeneity alone. -/
public theorem refuted :
    ¬ PolishSpacesRowMUA4x117HasCountableDispersionSetAndContractibleAndBihomogH4212D7 :=
  by
    rintro ⟨X, t, hb, hc, ha, hd, hn, hs⟩
    have := PolishSpaces.bihomogeneous_homogeneous (X := X)
    exact hn PolishSpaces.orderable_of_contractible_dispersion

end TopologyByExample.OpenProblems.Solutions.TbeOp5468
