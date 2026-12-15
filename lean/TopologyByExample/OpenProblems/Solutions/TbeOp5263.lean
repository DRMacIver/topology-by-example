/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# TBE-OP-5263: a non-compact, T₅, connected, non-1st-ctbl, non-LC, T₂, WLC space

We prove the row using `ClosedPointWedge CompactUncountableStar TopologistsSineCurveChain.Space`.
Both summands are Hausdorff, completely normal, connected, and weakly locally compact;
`CompactUncountableStar` is not first countable, while `TopologistsSineCurveChain.Space` is neither
compact nor locally connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5263

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5263 holds: `ClosedPointWedge CompactUncountableStar TopologistsSineCurveChain.Space`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x141T2AndCompletelyNormalAndConnectedAndNotLocallyCH0A1A7F := by
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have := Spaces.TopologistsSineCurveChain.not_compact
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge CompactUncountableStar Spaces.TopologistsSineCurveChain.Space,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5263
