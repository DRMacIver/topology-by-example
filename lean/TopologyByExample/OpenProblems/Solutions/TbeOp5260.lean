/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# TBE-OP-5260: a non-compact, completely normal, non-1st-ctbl, LPC, regular, WLC space

We prove the row using the disjoint sum `ℝ ⊕ CompactUncountableStar`. Both summands are regular,
completely normal, locally path connected, and weakly locally compact; `ℝ` is not compact and
`CompactUncountableStar` is not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5260

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5260 holds: `ℝ ⊕ CompactUncountableStar` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x134RegularAndCompletelyNormalAndLocallyPathConnectHA93F0C := by
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have := RealLine.not_compactSpace
  refine ⟨ℝ ⊕ CompactUncountableStar, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5260
