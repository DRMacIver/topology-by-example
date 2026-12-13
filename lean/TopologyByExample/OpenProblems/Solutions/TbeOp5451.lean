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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# TBE-OP-5451: non-compact, `σ`-compact, rigid, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne`
using `RigidSquare ⊕ OpenRigidDendrite`. Both summands are `σ`-compact connected rigid Polish
spaces; `RigidSquare` is compact and contains a closed copy of `I × I` (so not dim ≤ 1), while
`OpenRigidDendrite` is non-compact, preventing any homeomorphism from exchanging the components.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5451

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5451: `RigidSquare ⊕ OpenRigidDendrite` is a non-compact, `σ`-compact, rigid Polish
space not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne := by
  have _ : IsCompletelyMetrizableSpace RigidSquare := RigidSquare.isCompletelyMetrizableSpace
  have _ : IsCompletelyMetrizableSpace OpenRigidDendrite :=
    OpenRigidDendrite.isCompletelyMetrizableSpace
  have _ : SeparableSpace RigidSquare := RigidSquare.separableSpace
  have _ : SeparableSpace OpenRigidDendrite := OpenRigidDendrite.separableSpace
  have _ : SigmaCompactSpace RigidSquare := RigidSquare.sigmaCompactSpace
  have _ : SigmaCompactSpace OpenRigidDendrite := OpenRigidDendrite.sigmaCompactSpace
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
    rigid_sum_of_connected_not_homeomorph hneq, inferInstance, sigmaCompact_sum⟩
  rw [sum_dimAtMostOne_iff]
  intro ⟨hdim, _⟩
  exact not_dimAtMostOneSpace_unitInterval_sq
    ⟨Sweep30F2Toolkit.coveringDimLe_of_isClosedEmbedding RigidAttachment.isClosedEmbedding_baseIncl
      hdim.out⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5451
