/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# TBE-OP-5298: a connected, non-CC, 1st-ctbl, non-LC, non-T₆, regular, σ-compact, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are regular, connected, first countable, σ-compact, and weakly locally compact;
`Helly.Space` is not completely normal (hence not perfectly normal), while
`TopologistsSineCurveChain.Space` is neither locally connected nor countably compact. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5298

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5298 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x177RegularAndNotPerfectlyNormalAndConnectedAndNotLH4A5548 := by
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have hNotPN : ¬PerfectlyNormalSpace Helly.Space := fun _ ↦
    Helly.not_completelyNormalSpace inferInstance
  have : Nonempty Spaces.TopologistsSineCurveChain.Space :=
    let ⟨x, _⟩ := Spaces.TopologistsSineCurveChain.fixedPoint.out id continuous_id; ⟨x⟩
  have : HasClosedPoint Spaces.TopologistsSineCurveChain.Space := hasClosedPoint_of_t1Space
  have := Spaces.TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace Spaces.TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : SigmaCompactSpace Spaces.TopologistsSineCurveChain.Space :=
    connected_locallyCompact_metrizable_sigmaCompact
  have hNotCC : ¬CountablyCompactSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    Spaces.TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotLC : ¬LocallyConnectedSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      Spaces.TopologistsSineCurveChain.not_compact Spaces.TopologistsSineCurveChain.fixedPoint
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5298
