/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact

/-!
# A countably compact Hausdorff space that is not Urysohn

We prove
`TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier22T2AndNotUrysohnAndCountCompact`
with the space of `TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact`: two poles
attached to `ω₁ × (ℕ ∪ {∞})` along the tails of the even and of the odd columns. It is
sequentially compact, hence countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4873

open T2NotUrysohnSeqCompact

/-- **TBE-OP-4873** is true: some Hausdorff, non-Urysohn space is countably compact. -/
theorem proved :
    OpenProblems.FrontierMined.OtherPropsFrontier22T2AndNotUrysohnAndCountCompact :=
  ⟨Pt, inferInstance, inferInstance, not_t25Space, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4873
