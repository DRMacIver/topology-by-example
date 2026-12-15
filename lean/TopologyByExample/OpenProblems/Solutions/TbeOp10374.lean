/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.FinsetArmTails
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A homogeneous locally relatively compact space that is not core-compact (TBE-OP-10374)

A compact space is locally relatively compact (the whole space is an open set with compact
closure). The compact homogeneous space that is not core-compact of
`TopologyByExample.OpenProblems.Solutions.FinsetArmTails` therefore settles TBE-OP-10374.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10374

/-- TBE-OP-10374 holds. -/
theorem curated100Frontier10374 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10374 := by
  obtain ⟨X, t, hc, hh, hn⟩ := FinsetArmTails.curated100Frontier9518
  exact ⟨X, t, hh, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10374
