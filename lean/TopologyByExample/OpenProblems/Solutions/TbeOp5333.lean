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
# TBE-OP-5333: a T₀, T₅, countably compact, non-1st-ctbl, non-Lindelöf, LPC, separable space

We prove the row using `RightOrderOmegaOneTail CountableBouquet`. The `ω₁` right-order tail
extension is always countably compact and not Lindelöf, and preserves and reflects `T₀`, complete
normality, first countability, local path connectedness, and separability; the countable bouquet of
circles is perfectly normal (hence completely normal and `T₀`), separable, locally arc connected
(hence locally path connected), and not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5333

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5333 holds: `RightOrderOmegaOneTail CountableBouquet` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance,
    inferInstance, inferInstance,
    fun h ↦ CountableBouquet.not_firstCountableTopology (rot_firstCountableTopology_iff.1 h),
    RightOrderOmegaOneTail.not_lindelofSpace,
    RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.2 inferInstance,
    rot_separableSpace_iff.2 inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5333
