/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.AlexandrovDSpaceScattered

/-!
# Every Alexandrov $d$-space is scattered (TBE-OP-10648)

An Alexandrov-discrete $d$-space is scattered
(`TopologyByExample.AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10648

/-- `Curated100Frontier10648` is false: every Alexandrov-discrete $d$-space is scattered. -/
theorem not_curated100Frontier10648 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10648 := by
  rintro ⟨X, _, hA, hD, hS⟩
  exact hS AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10648
