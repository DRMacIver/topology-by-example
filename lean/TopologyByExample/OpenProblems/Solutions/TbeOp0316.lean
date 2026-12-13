/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Assembly
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Extension

/-!
# Classical dimensions of σ-compact and Lindelöf p-groups

The σ-compact and kω cases are proved in the assembly module. Here we specialize
the perfect-map argument to Lindelöf p-groups and Čech-complete Lindelöf groups.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- The three dimension bounds agree on a Lindelöf group admitting a perfect
surjection to a metrizable space. -/
theorem lindelof_p : QagtPartQ2.ArhangelskiiLindelofPGroupDimEqIndEqLargeInd := by
  intro G _ _ n _ _ _ hG
  obtain ⟨p, hp, hc, hk, _⟩ := map_of_pspace hG
  exact coincide fun h ↦ large_of_perfect_map h p hp hc hk

/-- The three dimension bounds agree on a Čech-complete Lindelöf group. -/
theorem cech_complete : QagtPartQ2.ArhangelskiiCechCompleteLindelofGroupDimEqIndEqLargeInd := by
  intro G _ _ n _ _ _ hG
  obtain ⟨p, hp, hc, hk, _⟩ := map_of_cech hG
  exact coincide fun h ↦ large_of_perfect_map h p hp hc hk

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
