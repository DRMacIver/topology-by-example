/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.CompletelyNormalCoherent

/-!
# Every completely normal space is coherent

TBE-OP-10415 asks for a completely normal space that is not coherent. There is none: in a
completely normal space the intersection of two compact saturated sets is compact
(`TopologyByExample.CompletelyNormalSpace.coherentSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10415

/-- TBE-OP-10415. A completely normal space is coherent. -/
theorem op10415 : ¬FrontierMined.Curated100Frontier10415 := by
  rintro ⟨X, _, _, h⟩
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp10415
