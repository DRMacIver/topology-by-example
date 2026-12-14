/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.Theorems.CWSubmetrizable

/-!
# Every CW-complex is submetrizable

TBE-OP-7688 asks for a CW-complex that is not submetrizable. There is none: every CW-complex
admits a continuous injection into a normed space (`TopologyByExample.cw_submetrizable`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7688

/-- TBE-OP-7688. A CW-complex is submetrizable. -/
theorem op7688 : ¬FrontierMined.Curated100Frontier7688 := by
  rintro ⟨X, _, _, h⟩
  exact h cw_submetrizable

end TopologyByExample.OpenProblems.Solutions.TbeOp7688
