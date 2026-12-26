/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Theorems.PseudoradialCompactTests

/-!
# Two pseudoradiality questions for compactly generated spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- A hereditarily Lindelöf space cannot witness TBE-OP-11284. -/
theorem not_op11284 : ¬FrontierMined.RankedTriple0103 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn RadialMore.Pseudo.of_hereditarilyLindelof

/-- A hereditarily paracompact space cannot witness TBE-OP-11321. -/
theorem not_op11321 : ¬FrontierMined.RankedTriple0274 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn RadialMore.Pseudo.of_hereditarilyParacompact

end TopologyByExample.OpenProblems.Resolved
