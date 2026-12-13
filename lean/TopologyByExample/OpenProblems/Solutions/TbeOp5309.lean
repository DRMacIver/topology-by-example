/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5309: a first countable, Lindelöf, non-separable, non-Hausdorff, totally disconnected space

We prove the row using `TwoLimitLattice ⊕ AlexandroffDuplicateCantor.Space`. Both summands are
first countable, compact (hence Lindelöf), and totally disconnected (`TwoLimitLattice` is scattered
`T₁`; `AlexandroffDuplicateCantor.Space` is zero-dimensional `T₂`); `TwoLimitLattice` is compact
and non-normal hence not `T₂`, and `AlexandroffDuplicateCantor.Space` fails CCC hence is not
separable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5309

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5309 holds: `TwoLimitLattice ⊕ AlexandroffDuplicateCantor.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x195NotT2AndTotallyDisconnectedAndFirstCountableAndH6EA5B9 := by
  have := TwoLimitLattice.compactSpace
  have := TwoLimitLattice.t1Space
  have := TwoLimitLattice.scatteredSpace
  have : TotallyDisconnectedSpace TwoLimitLattice := ScatteredSpace.totallyDisconnectedSpace
  have hNotT2 : ¬T2Space TwoLimitLattice := fun _ ↦
    TwoLimitLattice.not_normalSpace inferInstance
  have := AlexandroffDuplicateCantor.firstCountableTopology
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace AlexandroffDuplicateCantor.Space := fun _ ↦
    AlexandroffDuplicateCantor.not_countableChainCondition countableChainCondition_of_separableSpace
  refine ⟨TwoLimitLattice ⊕ AlexandroffDuplicateCantor.Space, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5309
