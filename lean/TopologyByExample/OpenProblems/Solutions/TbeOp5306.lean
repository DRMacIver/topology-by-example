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

/-!
# TBE-OP-5306: a connected, non-CC, normal, non-path-connected, non-T₆, separable, WLC space

We prove the row using `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space`. Both
summands are normal, connected, separable, and weakly locally compact; `Helly.Space` is not
perfectly normal, while `TopologistsSineCurveChain.Space` is neither path connected nor countably
compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5306

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5306 holds: `ClosedPointWedge Helly.Space TopologistsSineCurveChain.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x189NormalAndNotPerfectlyNormalAndConnectedAndNotPaHA4D176 := by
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
  have := Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
  have hNotCC : ¬CountablyCompactSpace Spaces.TopologistsSineCurveChain.Space := fun _ ↦
    Spaces.TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨ClosedPointWedge Helly.Space Spaces.TopologistsSineCurveChain.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5306
