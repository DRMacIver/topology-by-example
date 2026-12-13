/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5337: a non-compact, LC, non-LPC, normal, path connected, separable, seq-compact, WLC space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always ultraconnected (hence normal and path connected), sequentially compact, weakly
locally compact, and non-compact, and preserves and reflects local connectedness, local path
connectedness, and separability; the Bernstein connected set is separable, locally connected, and
not locally path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5337

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5337 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x223NormalAndPathConnectedAndLocallyConnectedAndNotHE772D9 := by
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    RightOrderOmegaOneTail.not_compactSpace,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    fun h ↦ hNotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    inferInstance, inferInstance, rot_separableSpace_iff.2 inferInstance,
    rot_seqCompactSpace, rot_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5337
