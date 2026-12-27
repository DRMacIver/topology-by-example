/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.CompactPointSigma

/-!
# Finite Markov memory in Gruenhage's compact-point game

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-2704. A winning k-Markov strategy in the compact-point
game forces σ-metacompactness in a locally compact Hausdorff space. -/
theorem compactPoint2704 : ClontzGruenhageKMarkovImpliesSigmaMetacompact := by
  rintro X _ k _ _ _ ⟨σ, hc, hw⟩
  let s : CompactPoint.Strategy X := ⟨k, σ, hc⟩
  exact CompactPoint.Strategy.Wins.sigmaMetacompact (s := s) hw

end TopologyByExample.OpenProblems.Solutions
