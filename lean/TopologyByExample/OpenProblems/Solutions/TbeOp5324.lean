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
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5324: Connected, not CC, 1st ctbl, not Lindelöf, not LC, normal, sep., T₀, not T₁

Proves
`FrontierMined.OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17`
using `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5324

/-- `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay` realizes TBE-OP-5324. -/
theorem proved :
    OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have : TopologicalSpace.MetrizableSpace CombSpace := CombSpace.metrizableSpace
  have hNotCC_R : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := CombSpace.not_locallyConnectedSpace
  have : NormalSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : PreconnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : FirstCountableTopology (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : T1Space (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotCC : ¬CountablyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotLC : ¬LocallyConnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let x₀ : ClosedPointWedge ℝ CombSpace := Classical.arbitrary _
  refine ⟨PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.not_countablyCompactSpace hnotCC
  · exact PointedTail.firstCountableTopology
  · exact PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  · exact PointedTail.not_locallyConnectedSpace hnotLC
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.separableSpace
  · exact PointedTail.t0Space
  · exact PointedTail.not_t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5324
