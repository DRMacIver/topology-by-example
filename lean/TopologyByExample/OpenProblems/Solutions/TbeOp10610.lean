/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.SubmetrizableTotallySeparated

/-!
# Every second countable totally separated space is submetrizable (TBE-OP-10610)

A second countable totally separated space is submetrizable
(`TopologyByExample.SecondCountableTotallySeparated.submetrizableSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10610

/-- `Curated100Frontier10610` is false: every second countable totally separated space is
submetrizable. -/
theorem not_curated100Frontier10610 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10610 := by
  rintro ⟨X, _, _, _, hS⟩
  exact hS SecondCountableTotallySeparated.submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10610
