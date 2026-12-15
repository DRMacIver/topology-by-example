/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Spaces.OpenDenseRigid

/-!
# An arc connected rigid space that is not sober (TBE-OP-10722)

The rigid dendrite with the topology of its dense open sets
(`TopologyByExample.Spaces.OpenDense.X`) is arc connected, rigid and `T₁`, and it is not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10722

/-- TBE-OP-10722 holds: the rigid dendrite with its dense-open topology. -/
theorem curated100Frontier10722 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10722 := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.rigidSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.pathConnectedSpace
  have : InjectivelyPathConnectedSpace RigidDendrite
      := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have hY : ∀ x : RigidDendrite, ¬ IsOpen ({x} : Set RigidDendrite) := fun x hx =>
    RigidDendrite.not_hasIsolatedPoint ⟨x, hx⟩
  have := Spaces.OpenDense.t1Space hY
  exact ⟨Spaces.OpenDense.X RigidDendrite, inferInstance,
    Spaces.OpenDense.arcConnectedSpace fun _ hγ hinj ↦
      RigidDendrite.interior_range_eq_empty_of_injective hγ hinj,
    Spaces.OpenDense.rigidSpace hY, Spaces.OpenDense.notSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10722
