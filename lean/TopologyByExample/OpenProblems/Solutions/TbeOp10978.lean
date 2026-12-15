/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CountablyCompactPSpace

/-!
# No countably compact P-space fails to be sequentially compact (TBE-OP-10978)

Countably compact P-spaces are sequentially compact
(`TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10978

/-- TBE-OP-10978 is false: no countably compact P-space fails to be sequentially compact. -/
theorem not_curated100Frontier10978 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10978 := by
  rintro ⟨X, _, _, _, h⟩
  exact h seqCompactSpace_of_countablyCompact_pSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10978
