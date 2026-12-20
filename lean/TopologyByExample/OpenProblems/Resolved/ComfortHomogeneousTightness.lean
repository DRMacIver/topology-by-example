/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups

/-!
# Comfort's question on homogeneous spaces of countable tightness

As noted in issue 46, a positive answer would also apply to Hausdorff topological groups.
The group counterexample is due to the solution of TBE-OP-2874 by Lucas Wiman's team.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.ComfortHomogeneousTightness

/-- TBE-OP-1344. Left translations make every topological group homogeneous. -/
public theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.ComfortHomogeneousCountablyTightIsPSequential := by
  intro h
  apply Solutions.TbeOp2874.disproved
  intro G _ _ _ _ ht
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  exact h G ⟨⟩ (fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩) ht

end TopologyByExample.OpenProblems.Resolved.ComfortHomogeneousTightness
