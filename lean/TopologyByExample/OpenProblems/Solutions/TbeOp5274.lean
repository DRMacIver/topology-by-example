/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5274: a countably compact, non-Lindelöf, normal, separable, T₁, non-TD, WLC space

We prove the row using `unitInterval ⊕ FranklinRajagopalan`. Both summands are `T₁`, normal,
separable, countably compact, and weakly locally compact; `FranklinRajagopalan` is regular,
countably compact, and non-compact hence not Lindelöf (as regular Lindelöf implies paracompact),
and `unitInterval` is connected and nontrivial hence not totally disconnected. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5274

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5274 holds: `unitInterval ⊕ FranklinRajagopalan` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x152T1AndNormalAndNotTotallyDisconnectedAndSeparablHFAFDFE := by
  have hNotLin : ¬LindelofSpace FranklinRajagopalan := fun _ ↦ by
    have : ParacompactSpace FranklinRajagopalan :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact FranklinRajagopalan.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hNotTD : ¬TotallyDisconnectedSpace unitInterval := fun h ↦
    not_subsingleton unitInterval
      (Set.subsingleton_univ_iff.1
        (h.isTotallyDisconnected_univ _ (Set.Subset.refl _) isPreconnected_univ))
  refine ⟨unitInterval ⊕ FranklinRajagopalan, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5274
