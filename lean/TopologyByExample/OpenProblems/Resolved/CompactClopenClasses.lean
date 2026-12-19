/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.StoneClasses
import TopologyByExample.Crosswalk.AssertDecl

/-!
# TBE-OP-11135

Every compact subset of a hereditarily paracompact extremally disconnected
space is hereditarily compact. In particular, the space must be coherent.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactClopenClasses

/-- The three properties in TBE-OP-11135 are incompatible. -/
public theorem op11135 : ¬FrontierMined.Curated100Frontier11135 := by
  rintro ⟨X, t, hed, hp, hnc⟩
  exact hnc StoneClasses.coherent

assert_standard_axioms op11135

end TopologyByExample.OpenProblems.Solutions.CompactClopenClasses
