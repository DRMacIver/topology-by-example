/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.SierpinskiProduct
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.PathToArc

/-!
# The product of the rigid dendrite with the Sierpiński space (TBE-OP-11091)

The rigid dendrite is a nontrivial arc connected rigid T₁ space, so its product with the
Sierpiński space `Prop` is arc connected and rigid, and not semiregular
(`TopologyByExample.SierpinskiProduct`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11091

/-- `TBE-OP-11091` holds: the product of the rigid dendrite with the Sierpiński space is arc
connected and rigid but not semiregular. -/
theorem curated100Frontier11091 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11091 := by
  have _ : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have _ : PathConnectedSpace RigidDendrite := RigidDendrite.pathConnectedSpace
  have _ : InjectivelyPathConnectedSpace RigidDendrite
      := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have _ : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  exact ⟨RigidDendrite × Prop, inferInstance, SierpinskiProduct.injectivelyPathConnectedSpace,
    SierpinskiProduct.rigidSpace, SierpinskiProduct.not_semiregularSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11091
