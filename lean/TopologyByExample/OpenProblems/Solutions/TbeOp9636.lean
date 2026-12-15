/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
import TopologyByExample.OpenProblems.Solutions.TbeOpNonNormalGroups
import TopologyByExample.Theorems.FullNormality

/-!
# An anticompact topological group that is not fully T₄ (TBE-OP-9636)

A fully T₄ space is normal, so an anticompact topological group that is not normal is not
fully T₄. Such a group is the countable-support P-space group of `TBE-OP-9773`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9636

/-- `TBE-OP-9636`: some anticompact topological group is not fully T₄. -/
theorem curated100Frontier9636 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9636 := by
  obtain ⟨X, t, hG, hA, hN⟩ := TopologyByExample.OpenProblems.Solutions.tbe_op_9773
  exact ⟨X, t, hG, hA, fun h ↦ hN inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9636
