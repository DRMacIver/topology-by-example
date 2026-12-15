/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.TripledUltrafilter

/-!
# A normal space that is not coherent and has no nontrivial convergent sequence (TBE-OP-10697)

`βℕ` with two extra points above a free ultrafilter (`TopologyByExample.TripledUltrafilter`)
is normal, is not coherent, and has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10697

/-- `Curated100Frontier10697` holds: `βℕ` with two extra points above a free ultrafilter is
normal, not coherent, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10697 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10697 :=
  ⟨TripledUltrafilter, inferInstance, inferInstance, TripledUltrafilter.not_coherentSpace,
    TripledUltrafilter.not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10697
