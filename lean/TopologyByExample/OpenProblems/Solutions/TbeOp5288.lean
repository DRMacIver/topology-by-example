/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.FinalTopologyArcs

/-!
# TBE-OP-5288: a T₀, T₅, LC, non-first-countable, separable, non-compact, seq-compact space

We prove the row using `RightOrderOmegaOneTail CountableBouquet`. The `ω₁` right-order tail
extension is always sequentially compact and non-compact, and preserves and reflects `T₀`, complete
normality, local connectedness, first countability, and separability; the countable bouquet of
circles is perfectly normal (hence completely normal and `T₀`), separable, locally arc connected
(hence locally connected), and not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5288

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5288 holds: `RightOrderOmegaOneTail CountableBouquet` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x166T0AndCompletelyNormalAndLocallyConnectedAndNotFH3CC9A9 := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance,
    RightOrderOmegaOneTail.not_compactSpace, inferInstance,
    fun h ↦ CountableBouquet.not_firstCountableTopology (rot_firstCountableTopology_iff.1 h),
    RightOrderOmegaOneTail.locallyConnectedSpace_iff.2 inferInstance,
    rot_separableSpace_iff.2 inferInstance, rot_seqCompactSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5288
