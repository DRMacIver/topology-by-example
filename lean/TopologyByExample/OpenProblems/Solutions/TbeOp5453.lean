/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidCompactCombAttachment

/-!
# TBE-OP-5453: rigid, not locally connected, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E`
using `RigidSquare ⊕ RigidCompactCombAttachment.Space`. Both summands are connected rigid Polish
spaces; `RigidSquare` is locally connected and lacks a countable dispersion set, whereas
`RigidCompactCombAttachment.Space` is not locally connected, so no homeomorphism can swap them.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5453

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.Spaces

/-- TBE-OP-5453: `RigidSquare ⊕ RigidCompactCombAttachment.Space` is a rigid, not locally
connected Polish space without a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E :=
  by
  have _ : IsCompletelyMetrizableSpace RigidSquare := RigidSquare.isCompletelyMetrizableSpace
  have _ : IsCompletelyMetrizableSpace RigidCompactCombAttachment.Space :=
    RigidCompactCombAttachment.isCompletelyMetrizableSpace
  have _ : SeparableSpace RigidSquare := RigidSquare.separableSpace
  have _ : SeparableSpace RigidCompactCombAttachment.Space :=
    RigidCompactCombAttachment.separableSpace
  have _ : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace
  have _ : ContractibleSpace RigidCompactCombAttachment.Space :=
    RigidCompactCombAttachment.contractibleSpace
  have _ : Nonempty RigidSquare := by
    have _ := RigidSquare.nontrivial; infer_instance
  have _ : RigidSpace RigidSquare := RigidSquare.rigidSpace
  have _ : RigidSpace RigidCompactCombAttachment.Space := RigidCompactCombAttachment.rigidSpace
  have hneq : ¬Nonempty (RigidSquare ≃ₜ RigidCompactCombAttachment.Space) := fun ⟨e⟩ ↦ by
    have _ : LocallyConnectedSpace RigidSquare := RigidSquare.locallyConnectedSpace
    exact RigidCompactCombAttachment.not_locallyConnectedSpace
      e.isQuotientMap.isCoinducing.locallyConnectedSpace
  refine ⟨RigidSquare ⊕ RigidCompactCombAttachment.Space, inferInstance, inferInstance, ?_,
    not_locallyConnected_sum_right RigidCompactCombAttachment.not_locallyConnectedSpace,
    rigid_sum_of_connected_not_homeomorph hneq, inferInstance⟩
  rw [sum_hasCountableDispersionSet_iff]
  exact fun h ↦ RigidSquare.not_hasCountableDispersionSet h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5453
