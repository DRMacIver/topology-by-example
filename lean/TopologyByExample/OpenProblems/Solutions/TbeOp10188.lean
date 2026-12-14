/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.OrderCountablyMetacompact

/-!
# Every linearly orderable space is countably metacompact

TBE-OP-10188 asks for a linearly orderable space that is not countably metacompact. There is
none: a linearly ordered space with the order topology is countably metacompact
(`TopologyByExample.OrderTopology.countablyMetacompactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10188

/-- TBE-OP-10188. A linearly orderable space is countably metacompact. -/
theorem op10188 : ¬FrontierMined.Curated100Frontier10188 := by
  rintro ⟨X, _, ⟨o, ho⟩, h⟩
  exact h (@OrderTopology.countablyMetacompactSpace X _ o ho)

end TopologyByExample.OpenProblems.Solutions.TbeOp10188
