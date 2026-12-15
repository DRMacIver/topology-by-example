/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5332: Not LC, normal, path connected, separable, not seq. compact, not σ-compact, WLC

Proves
`FrontierMined.OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55`
using `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5332

/-- `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay` realizes TBE-OP-5332. -/
theorem proved :
    OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have : TopologicalSpace.MetrizableSpace CombSpace := CombSpace.metrizableSpace
  have hNotCC_R : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.not_locallyConnectedSpace
  have : NormalSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : PathPreconnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : WeaklyLocallyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : T1Space (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotCC : ¬CountablyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotLC : ¬LocallyConnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let x₀ : ClosedPointWedge ℝ CombSpace := Classical.arbitrary _
  refine ⟨PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.not_locallyConnectedSpace hnotLC
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.pathPreconnectedSpace
  · exact PointedTail.separableSpace
  · intro _
    exact PointedTail.not_countablyCompactSpace (x₀ := x₀) (B := LeftRay) hnotCC inferInstance
  · intro _
    exact PointedTail.not_lindelofSpace_right
      (A := ClosedPointWedge ℝ CombSpace) (x₀ := x₀) LeftRay.not_lindelofSpace inferInstance
  · exact PointedTail.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5332
