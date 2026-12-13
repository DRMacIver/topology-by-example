/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.CountableBouquetOfCircles

/-!
# TBE-OP-5302: a T₅, path connected, non-first-countable, separable, non-Lindelöf space

We prove the row using `RightOrderOmegaOneTail CountableBouquet`. The `ω₁` right-order tail
extension is always path connected and not Lindelöf, and preserves and reflects complete normality,
first countability, and separability; the countable bouquet of circles is perfectly normal (hence
completely normal), separable, and not first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5302

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5302 holds: `RightOrderOmegaOneTail CountableBouquet` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x183CompletelyNormalAndPathConnectedAndNotFirstCounH1D2856 :=
  ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance,
    inferInstance,
    fun h ↦ CountableBouquet.not_firstCountableTopology (rot_firstCountableTopology_iff.1 h),
    RightOrderOmegaOneTail.not_lindelofSpace, inferInstance,
    rot_separableSpace_iff.2 inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5302
