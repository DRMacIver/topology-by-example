/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.HereditaryCccLindelof
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countable chain condition in hereditarily paracompact spaces

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.CccHp

/-- TBE-OP-10582. -/
public theorem op10582 : ¬ FrontierMined.Curated100Frontier10582 := by
  rintro ⟨X, _, h, _, hn⟩
  exact hn (hereditarilyLindelof_of_ccc_hp h)

assert_standard_axioms op10582

end TopologyByExample.OpenProblems.Resolved.CccHp
