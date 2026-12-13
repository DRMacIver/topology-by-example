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
# TBE-OP-5153: completely normal, not perfectly normal, sequentially compact, not WLC

We prove the row using `LongRay ⊕ CountableCofinalityOrdinalsSpace`. Both summands are completely
normal and sequentially compact, `LongRay` is not perfectly normal, and
`CountableCofinalityOrdinalsSpace` is not weakly locally compact. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5153

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5153 holds: `LongRay ⊕ CountableCofinalityOrdinalsSpace` is completely normal, not
perfectly normal, sequentially compact, and not weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA4x004CompletelyNormalAndNotPerfectlyNormalAndSequentHE411A6 := by
  refine ⟨LongRay ⊕ CountableCofinalityOrdinalsSpace, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongRay.not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ countableCofinalityOrdinals_not_wlc (weaklyLocallyCompactSpace_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5153
