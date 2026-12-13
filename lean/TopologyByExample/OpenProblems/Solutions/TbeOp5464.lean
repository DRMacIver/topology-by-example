/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# TBE-OP-5464: locally connected, not contractible, FPP, not homogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819`
using `ClosedPointWedge RealProjectivePlane RealProjectivePlane`. `ℝP²` is compact, locally
connected, Polish, non-contractible, and has the fixed-point property and no cut points, so the
wedge of two copies is locally connected, non-contractible, has the fixed-point property, and is
not homogeneous (the wedge point is a cut point while other points are not).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5464

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
open TopologicalSpace

/-- TBE-OP-5464: `ClosedPointWedge RealProjectivePlane RealProjectivePlane` is a locally connected,
non-contractible, non-homogeneous Polish space with the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819 :=
  by
  have _ : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have _ : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  have _ : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have _ : Nontrivial RealProjectivePlane := RealProjectivePlane.nontrivial
  have _ : PathConnectedSpace RealProjectivePlane :=
    ⟨inferInstance, RealProjectivePlane.pathPreconnectedSpace.joined⟩
  have _ : PreconnectedSpace RealProjectivePlane := inferInstance
  have _ : LocallyPathConnectedSpace RealProjectivePlane :=
    RealProjectivePlane.locallyPathConnectedSpace
  let _ := metrizableSpaceMetric RealProjectivePlane
  have hX : HasClosedPoint RealProjectivePlane := ⟨⟨Classical.arbitrary _, isClosed_singleton⟩⟩
  obtain ⟨x, hx⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hX)
  exact ⟨ClosedPointWedge RealProjectivePlane RealProjectivePlane, inferInstance,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ realProjectivePlane_not_contractible
      (wedge_contractible_left (X := RealProjectivePlane) (Y := RealProjectivePlane)),
    wedge_fixedPointProperty_iff.2
      ⟨realProjectivePlane_fixedPointProperty, realProjectivePlane_fixedPointProperty⟩,
    wedge_not_homogeneous_of_nonCutPoint_left ⟨x, hx, realProjectivePlane_isPreconnected_compl x⟩,
    ClosedPointWedge.locallyConnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5464
