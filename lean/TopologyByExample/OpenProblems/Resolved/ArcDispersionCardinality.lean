/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ArcDispersionTraces
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A cardinal bound from traces on a countable dispersion set

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.ArcDispersionCardinality

/-- TBE-OP-11204. -/
public theorem op11204 : ¬ FrontierMined.Curated100Frontier11204 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn ArcDispersionTraces.bound

assert_standard_axioms op11204

end TopologyByExample.OpenProblems.Resolved.ArcDispersionCardinality
