/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CompletelyNormalNoetherianRadial

/-!
# TBE-OP-10739

TBE-OP-10739: every completely normal Noetherian space is radial. The proof uses
`TopologyByExample.Theorems.CompletelyNormalNoetherianRadial`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10739

open TopologyByExample.CompletelyNormalNoetherianRadial

/-- TBE-OP-10739: every completely normal Noetherian space is radial. -/
theorem not_curated100Frontier10739 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10739 := by
  rintro ⟨X, _, hcn, hno, hrad⟩
  exact hrad radialSpace_of_completelyNormal_of_noetherian

end TopologyByExample.OpenProblems.Solutions.TbeOp10739
