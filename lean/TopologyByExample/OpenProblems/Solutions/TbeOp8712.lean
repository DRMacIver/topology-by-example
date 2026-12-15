/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.HairyDendrite

/-!
# A metrizable rigid space that is not a Baire space (TBE-OP-8712)

A comb of hairs over a countable dense set of the rigid dendrite (`TopologyByExample.HairyDendrite`)
is metrizable and rigid but not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HairyDendrite

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8712

/-- TBE-OP-8712: a metrizable rigid space that is not a Baire space. -/
theorem curated100Frontier8712 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8712 := by
  have : SeparableSpace RigidDendrite := RigidDendrite.separableSpace
  obtain ⟨B, hBc, hB⟩ := exists_countable_dense RigidDendrite
  have : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have : LocallyConnectedSpace RigidDendrite := RigidDendrite.locallyConnectedSpace
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  have hiso : ∀ x : RigidDendrite, ¬IsOpen ({x} : Set RigidDendrite) := fun x hx ↦
    RigidDendrite.not_hasIsolatedPoint ⟨x, hx⟩
  exact ⟨X B RigidDendrite.root, inferInstance, inferInstance, rigidSpace hB hBc hiso,
    not_baireSpace hB hBc hiso⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8712
