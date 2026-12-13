/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5164: a Lindelöf perfectly normal space, not compact or separable

We prove that some space is Lindelöf and perfectly normal but neither compact nor separable. The
witness is the sum of Moore's ZFC L-space `MooreZfcLSpace` (hereditarily Lindelöf, perfectly normal,
not separable) with the discrete space `ℕ`. A finite sum of Lindelöf, respectively perfectly normal,
spaces is Lindelöf, respectively perfectly normal; separability and compactness of the sum would
pass to its summands, and `ℕ` is not compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5164

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5164 holds: the sum of Moore's ZFC L-space with `ℕ` is Lindelöf and perfectly normal but
neither compact nor separable. -/
theorem proved :
    OtherPropertiesRowMUA4x019PerfectlyNormalAndNotSeparableAndLindelofAndNotCompact := by
  have := mooreZfcLSpace_perfectlyNormal
  have := mooreZfcLSpace_hereditarilyLindelof
  refine ⟨MooreZfcLSpace ⊕ ℕ, inferInstance, fun h ↦ ?_,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    perfectlyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ mooreZfcLSpace_not_separable (TopologicalSpace.separableSpace_sum_iff.1 h).1⟩
  have := (compactSpace_sum_iff.1 h).2
  exact noncompact_univ ℕ isCompact_univ

end TopologyByExample.OpenProblems.Solutions.TbeOp5164
