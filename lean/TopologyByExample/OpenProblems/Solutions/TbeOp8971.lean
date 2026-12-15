/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.GluedRoot

/-!
# An arc connected rigid space that is not coherent (TBE-OP-8971)

Gluing the rigid dendrite at its root (`TopologyByExample.GluedRoot.Glued`) gives an arc connected
rigid space that is not coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.GluedRoot

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8971

/-- TBE-OP-8971: an arc connected rigid space that is not coherent. -/
theorem curated100Frontier8971 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8971 := by
  have : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have : PathConnectedSpace RigidDendrite := RigidDendrite.pathConnectedSpace
  have : ArcConnectedSpace RigidDendrite := arcConnectedSpace_of_t2_pathPreconnected
  have : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have hiso : ∀ x : RigidDendrite, ¬IsOpen ({x} : Set RigidDendrite) := fun x hx ↦
    RigidDendrite.not_hasIsolatedPoint ⟨x, hx⟩
  let r := RigidDendrite.root
  obtain ⟨a, ha⟩ := (dense_compl_singleton_iff_not_open.2 (hiso r)).nonempty
  obtain ⟨b, hbr, hba⟩ := ((dense_compl_singleton_iff_not_open.2 (hiso r)).inter_of_isOpen_right
    (dense_compl_singleton_iff_not_open.2 (hiso a)) isOpen_compl_singleton).nonempty
  have har : a ≠ r := ha
  have hbr' : b ≠ r := hbr
  have hab : a ≠ b := fun h ↦ hba h.symm
  have : RigidSpace {x : RigidDendrite // x ≠ r} := ‹RigidSpace OpenRigidDendrite›
  exact ⟨Glued r a b, inferInstance, arcConnectedSpace,
    rigidSpace har hbr' hab (hiso a) (hiso b), not_coherentSpace har (hiso a)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8971
