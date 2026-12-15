/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.ScatteredOrderZeroDimensional

/-!
# Every scattered linearly orderable space is zero-dimensional (TBE-OP-10859)

Scattered linearly ordered spaces are zero-dimensional
(`TopologyByExample.zeroDimensionalSpace_of_scattered`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10859

/-- TBE-OP-10859 is false: every scattered linearly orderable space is zero-dimensional. -/
theorem not_curated100Frontier10859 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10859 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h zeroDimensionalSpace_of_scattered

end TopologyByExample.OpenProblems.Solutions.TbeOp10859
