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
# TBE-OP-5258: a completely normal, path connected, separable, non-Lindelöf, non-LPC space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always path connected and not Lindelöf, and preserves and reflects complete normality,
separability, and local path connectedness; the Bernstein connected set is metrizable (hence
completely normal), separable, and not locally path connected. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5258

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5258 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` is completely normal, path
connected, separable, not Lindelöf, and not locally path connected. -/
theorem proved :
    OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC := by
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    fun h ↦ this (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    inferInstance, rot_separableSpace_iff.2 inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5258
