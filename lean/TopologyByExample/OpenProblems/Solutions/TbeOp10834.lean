/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BetaRealExt

/-!
# A locally connected, sequentially discrete space containing `βℕ` (TBE-OP-10834)

`βℕ` with the real line adjoined (`TopologyByExample.BetaRealExt`) is locally connected,
sequentially discrete and contains a copy of `βℕ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10834

/-- TBE-OP-10834 holds: `βℕ` embeds in a locally connected, sequentially discrete space. -/
theorem curated100Frontier10834 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10834 :=
  ⟨BetaRealExt, inferInstance, BetaRealExt.containsBetaNat, inferInstance,
    BetaRealExt.sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10834
