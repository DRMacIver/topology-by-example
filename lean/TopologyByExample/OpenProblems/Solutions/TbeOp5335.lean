/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# TBE-OP-5335: a first countable, non-separable, σ-compact, totally disconnected, non-Urysohn space

We prove the row using `ArensSquare ⊕ AlexandroffDuplicateCantor.Space`. Both summands are first
countable, σ-compact (`ArensSquare` is countable; `AlexandroffDuplicateCantor.Space` is compact),
and totally disconnected; `ArensSquare` is not Urysohn (`T₂.₅`) and
`AlexandroffDuplicateCantor.Space` fails CCC hence is not separable. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5335

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5335 holds: `ArensSquare ⊕ AlexandroffDuplicateCantor.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x221NotUrysohnAndTotallyDisconnectedAndFirstCountabHD63D43 := by
  have := ArensSquare.not_t25Space
  have : SigmaCompactSpace ArensSquare := sigmaCompactSpace_of_countable
  have := AlexandroffDuplicateCantor.firstCountableTopology
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace AlexandroffDuplicateCantor.Space := fun _ ↦
    AlexandroffDuplicateCantor.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨ArensSquare ⊕ AlexandroffDuplicateCantor.Space, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5335
