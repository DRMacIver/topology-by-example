/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BetaNatFork

/-!
# TBE-OP-10782

TBE-OP-10782 has a positive answer: the fork over a free ultrafilter in `βℕ` is fully T₄, not
coherent, and has no nontrivial convergent sequence. The proof uses
`TopologyByExample.Spaces.BetaNatFork`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10782

open TopologyByExample.BetaNatFork

/-- TBE-OP-10782 has a positive answer: the fork over a free ultrafilter in `βℕ` is fully T₄,
not coherent, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10782 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10782 :=
  ⟨ForkPt, inferInstance, ForkPt.fullyT4Space, ForkPt.not_coherentSpace,
    ForkPt.not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10782
