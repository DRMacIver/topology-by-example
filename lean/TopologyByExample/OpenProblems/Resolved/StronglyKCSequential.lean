/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.StronglyKCContinuum

/-!
# The strongly KC triple under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Under CH the example requested in TBE-OP-11462 cannot exist. -/
theorem not_op11462_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬FrontierMined.RankedTriple0838 := by
  rintro ⟨X, _, _, hn, _⟩
  exact hn (StronglyKCSpace.sequential_of_ch hCH)

end TopologyByExample.OpenProblems.Resolved
