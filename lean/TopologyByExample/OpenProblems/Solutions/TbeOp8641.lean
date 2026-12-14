/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.BiconnectedWellFiltered

/-!
# Every biconnected space is well-filtered

TBE-OP-8641 asks for a biconnected space that is not well-filtered. There is none
(`TopologyByExample.BiconnectedSpace.wellFilteredSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8641

/-- TBE-OP-8641. A biconnected space is well-filtered. -/
theorem op8641 : ¬FrontierMined.Curated100Frontier8641 := by
  rintro ⟨X, _, _, h⟩
  exact h BiconnectedSpace.wellFilteredSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8641
