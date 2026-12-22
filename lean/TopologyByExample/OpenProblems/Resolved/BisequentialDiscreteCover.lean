/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Completely metrizable fibers of a discrete cover

The argument in the catalogue notes for TBE-OP-4334 applies to every target.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BisequentialDiscreteCover

/-- Project a discrete copy of the target onto the target. -/
theorem completeFibers :
    PearlTopologyProceedings1.PearlB36BisequentialImageMetrizableCompleteFibers := by
  intro Y _ _ _
  let : TopologicalSpace (Y × Unit) := ⊥
  have : DiscreteTopology (Y × Unit) := ⟨rfl⟩
  exact ⟨Y × Unit, inferInstance, Prod.fst, inferInstance, continuous_of_discreteTopology,
    fun y ↦ ⟨(y, ()), rfl⟩, fun _ ↦ inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.BisequentialDiscreteCover
