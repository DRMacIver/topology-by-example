/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.PuncturedCircle

/-!
# A Rothberger k₃-space with nonvanishing H₁

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11481 follows from the punctured double of the circle. -/
theorem rothberger_kThree_nontrivialFirst : FrontierMined.RankedTriple0902 := by
  obtain ⟨X, t, _, _, hk, hr, hn⟩ := PuncturedCircle.example_exists
  exact ⟨X, t, hk, hr.selection, hn⟩

end TopologyByExample.OpenProblems.Resolved
