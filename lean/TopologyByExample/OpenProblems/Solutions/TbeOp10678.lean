/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.PSpaceFiniteCompacta

/-!
# No P-space has an infinite compact set and no injective convergent sequence (TBE-OP-10678)

In a P-space with no injective convergent sequence every compact set is finite
(`TopologyByExample.PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10678

open TopologyByExample.OpenProblems.FrontierMined

/-- No P-space has an infinite compact subset and no injective convergent sequence. -/
theorem not_curated100Frontier10678 : ¬Curated100Frontier10678 := by
  rintro ⟨X, _, hP, hA, hseq⟩
  exact hA ⟨fun _ hK ↦ PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence hseq hK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10678
