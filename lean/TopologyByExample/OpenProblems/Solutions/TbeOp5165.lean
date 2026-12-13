/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5165: completely normal, connected, separable, not Lindelöf, not countably compact

We prove the row using `WedgeAt LeftRay ℝ ⊥ 0`. Both factors are connected and separable, and
gluing `LeftRay` at its closed bottom point `⊥` to `ℝ` at `0` preserves complete normality and
separability. Since `LeftRay` is a closed subspace that is not Lindelöf and `ℝ` is a closed
subspace that is not countably compact, the wedge is neither Lindelöf nor countably compact. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5165

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5165 holds: `WedgeAt LeftRay ℝ ⊥ 0` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x020CompletelyNormalAndConnectedAndSeparableAndNotLHBCBFA6 := by
  have : PreconnectedSpace (WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ)) :=
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotCC : ¬CountablyCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  refine ⟨WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ), inferInstance,
    leftRayWedge_completelyNormalSpace,
    inferInstance,
    fun _ ↦ hnotCC (wedgeAt_countablyCompactSpace_right (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0)),
    fun _ ↦ LeftRay.not_lindelofSpace (wedgeAt_lindelofSpace_left (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0)),
    leftRayWedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5165
