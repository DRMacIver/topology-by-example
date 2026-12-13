/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5305: a connected, non-CC, non-path-connected, T₆, non-2nd-ctbl, WLC space

We prove the row using `ClosedPointWedge ℝ SplitIntervalPseudoArc.Space`. Both summands are
perfectly normal, connected, and weakly locally compact; `ℝ` is paracompact and non-compact (hence
not countably compact), while `SplitIntervalPseudoArc.Space` is neither path connected nor second
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5305

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5305 holds: `ClosedPointWedge ℝ SplitIntervalPseudoArc.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x187PerfectlyNormalAndConnectedAndNotPathConnectedAH52540F := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint SplitIntervalPseudoArc.Space := hasClosedPoint_of_t1Space
  have hNotCC : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotPC : ¬PathPreconnectedSpace SplitIntervalPseudoArc.Space := fun _ ↦
    not_subsingleton SplitIntervalPseudoArc.Space TotallyPathDisconnectedSpace.subsingleton
  have hNotSC : ¬SecondCountableTopology SplitIntervalPseudoArc.Space := fun _ ↦
    SplitIntervalPseudoArc.not_metrizableSpace
      (TopologicalSpace.metrizableSpace_of_t3_secondCountable SplitIntervalPseudoArc.Space)
  refine ⟨ClosedPointWedge ℝ SplitIntervalPseudoArc.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5305
