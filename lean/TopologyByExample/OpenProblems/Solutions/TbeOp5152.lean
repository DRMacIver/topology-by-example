/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5152: completely normal, countably compact, not perfectly normal, not WLC

We prove the row using `LongRay ⊕ CountableCofinalityOrdinalsSpace`. Both summands are completely
normal and sequentially compact (hence countably compact), `LongRay` is not perfectly normal, and
`CountableCofinalityOrdinalsSpace` is not weakly locally compact. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5152

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5152 holds: `LongRay ⊕ CountableCofinalityOrdinalsSpace` is completely normal, countably
compact, not perfectly normal, and not weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA4x003CompletelyNormalAndNotPerfectlyNormalAndCountabH2ECEA0 := by
  refine ⟨LongRay ⊕ CountableCofinalityOrdinalsSpace, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongRay.not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1,
    fun h ↦ countableCofinalityOrdinals_not_wlc (weaklyLocallyCompactSpace_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5152
