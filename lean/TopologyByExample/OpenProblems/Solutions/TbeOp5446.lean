/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite

/-!
# TBE-OP-5446: non-compact, locally compact, rigid, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2`
using `RigidSquare ⊕ OpenRigidDendrite`. Both summands are locally compact connected rigid Polish
spaces; `RigidSquare` is compact and lacks a countable dispersion set, while `OpenRigidDendrite` is
non-compact, so no homeomorphism can swap the two components.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5446

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5446: `RigidSquare ⊕ OpenRigidDendrite` is a non-compact, locally compact, rigid Polish
space without a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2 :=
  by
  have _ : IsCompletelyMetrizableSpace RigidSquare := RigidSquare.isCompletelyMetrizableSpace
  have _ : IsCompletelyMetrizableSpace OpenRigidDendrite :=
    OpenRigidDendrite.isCompletelyMetrizableSpace
  have _ : SeparableSpace RigidSquare := RigidSquare.separableSpace
  have _ : SeparableSpace OpenRigidDendrite := OpenRigidDendrite.separableSpace
  have _ : LocallyCompactSpace RigidSquare := RigidSquare.locallyCompactSpace
  have _ : LocallyCompactSpace OpenRigidDendrite := OpenRigidDendrite.locallyCompactSpace
  have _ : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace
  have _ : ConnectedSpace OpenRigidDendrite := OpenRigidDendrite.connectedSpace
  have _ : Nonempty RigidSquare := by
    have _ := RigidSquare.nontrivial; infer_instance
  have _ : RigidSpace RigidSquare := RigidSquare.rigidSpace
  have _ : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have hneq : ¬Nonempty (RigidSquare ≃ₜ OpenRigidDendrite) := fun ⟨e⟩ ↦ by
    have _ : CompactSpace RigidSquare := RigidSquare.compactSpace
    exact OpenRigidDendrite.not_compactSpace e.compactSpace
  refine ⟨RigidSquare ⊕ OpenRigidDendrite, inferInstance,
    not_compact_sum_right OpenRigidDendrite.not_compactSpace, inferInstance, ?_,
    locallyCompact_sum, rigid_sum_of_connected_not_homeomorph hneq, inferInstance⟩
  rw [sum_hasCountableDispersionSet_iff]
  exact fun h ↦ RigidSquare.not_hasCountableDispersionSet h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5446
