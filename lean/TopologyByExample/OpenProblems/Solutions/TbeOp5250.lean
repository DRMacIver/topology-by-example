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
# TBE-OP-5250: completely normal, path connected, separable, not Lindelöf, not seq compact

We prove the row using `WedgeAt LeftRay ℝ ⊥ 0`. Both factors are path connected and separable, and
gluing `LeftRay` at its closed bottom point `⊥` to `ℝ` at `0` preserves complete normality and
separability. Since `LeftRay` is a closed non-Lindelöf subspace and `ℝ` is a closed
non-sequentially-compact subspace, the wedge is neither Lindelöf nor sequentially compact. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5250

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5250 holds: `WedgeAt LeftRay ℝ ⊥ 0` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x122CompletelyNormalAndPathConnectedAndSeparableAndH9BE540 := by
  have : PathPreconnectedSpace (WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ)) :=
    WedgeAt.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotSeq : ¬SeqCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  refine ⟨WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ), inferInstance,
    leftRayWedge_completelyNormalSpace,
    fun _ ↦ LeftRay.not_lindelofSpace (wedgeAt_lindelofSpace_left (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0)),
    inferInstance,
    leftRayWedge_separableSpace,
    fun _ ↦ hnotSeq (wedgeAt_seqCompactSpace_right (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5250
