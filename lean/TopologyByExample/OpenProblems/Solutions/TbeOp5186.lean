/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5186: Hausdorff, not Urysohn, not locally connected, countably compact

We prove the row using `ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff`. Both
summands are Hausdorff and countably compact, `ClosedTopologistsSineCurve` is not locally
connected, and `SeqCompactNonUrysohnHausdorff` is not Urysohn. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5186

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5186 holds: `ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff` is
countably compact, not locally connected, Hausdorff, and not Urysohn. -/
theorem proved :
    OtherPropertiesRowMUA4x047T2AndNotUrysohnAndNotLocallyConnectedAndCountabHF0293C := by
  refine ⟨ClosedTopologistsSineCurve ⊕ SeqCompactNonUrysohnHausdorff, inferInstance,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ ClosedTopologistsSineCurve.not_locallyConnectedSpace
      (locallyConnectedSpace_sum_iff.1 h).1,
    inferInstance,
    fun h ↦ seqCompactNonUrysohnHausdorff_not_urysohn (t25Space_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5186
