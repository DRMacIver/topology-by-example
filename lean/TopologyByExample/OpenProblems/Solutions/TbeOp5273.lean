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
# TBE-OP-5273: a T₀, T₅, countably compact, non-Lindelöf, LC, non-LPC, separable space

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The `ω₁` right-order tail
extension is always countably compact and not Lindelöf, and preserves and reflects `T₀`, complete
normality, local connectedness, local path connectedness, and separability; the Bernstein connected
set is metrizable, separable, locally connected, and not locally path connected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5273

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5273 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x151T0AndCompletelyNormalAndLocallyConnectedAndNotLHFB1B27 := by
  have := BernsteinPlane.locallyConnectedSpace
  have hNotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, inferInstance, RightOrderOmegaOneTail.not_lindelofSpace,
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    fun h ↦ hNotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    rot_separableSpace_iff.2 inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5273
