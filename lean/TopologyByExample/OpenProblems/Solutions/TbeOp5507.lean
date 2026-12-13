/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.RigidCompactCombAttachment

/-!
# TBE-OP-5507: not locally connected, rigid, countable-dimensional Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional`
using `RigidCompactCombAttachment.Space`, which is a rigid attachment on `CombSpace × I`. It is
already proved rigid, Polish, and not locally connected; since `CombSpace × I` embeds in `ℝ³` it is
countable-dimensional, and attaching a countable family of 1-dimensional dendrites preserves
countable-dimensionality.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5507

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.Spaces

/-- TBE-OP-5507: `RigidCompactCombAttachment.Space` is a rigid, countable-dimensional, not locally
connected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional := by
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have _ : CountableDimensionalSpace CombSpace :=
    countableDimensional_of_isEmbedding Topology.IsEmbedding.subtypeVal
  have _ : CountableDimensionalSpace unitInterval :=
    have _ := unitInterval_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (CombSpace × unitInterval) := prod_countableDimensional
  exact ⟨RigidCompactCombAttachment.Space, inferInstance,
    RigidCompactCombAttachment.isCompletelyMetrizableSpace,
    rigidAttachment_countableDimensional,
    RigidCompactCombAttachment.not_locallyConnectedSpace,
    RigidCompactCombAttachment.rigidSpace,
    RigidCompactCombAttachment.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5507
