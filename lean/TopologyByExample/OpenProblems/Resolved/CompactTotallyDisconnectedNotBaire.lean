/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CantorDoubledFinitePoints

/-!
# A compact totally disconnected non-Baire space (TBE-OP-9988)

Deklan Webster's witness for TBE-OP-10619 satisfies the stronger compactness
requirement here. All three properties are already proved in CantorDoubledFinitePoints.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Qwen3.8-27B selected the problem for an earlier search.
-/

public section

open TopologyByExample.CantorDoubledFinitePoints

namespace TopologyByExample.OpenProblems.Solutions

/-- The compact doubled Cantor example answers TBE-OP-9988. -/
theorem compactTotallyDisconnectedNotBaire :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9988 :=
  ⟨Pt, inferInstance, compactSpace, totallyDisconnectedSpace, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions
