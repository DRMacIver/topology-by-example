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
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# TBE-OP-5166: a Lindelöf perfectly normal space, not separable or σ-compact

We prove that some space is Lindelöf and perfectly normal but neither separable nor σ-compact. The
witness is the sum of Moore's ZFC L-space `MooreZfcLSpace` (hereditarily Lindelöf, perfectly normal,
not separable) with the Sorgenfrey line (Lindelöf, perfectly normal, not σ-compact). A finite sum of
Lindelöf, respectively perfectly normal, spaces is Lindelöf, respectively perfectly normal;
separability and σ-compactness of the sum would pass to its summands. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5166

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1
open scoped TopologyByExample.SorgenfreyLine

/-- TBE-OP-5166 holds: the sum of Moore's ZFC L-space with the Sorgenfrey line is Lindelöf and
perfectly normal but neither separable nor σ-compact. -/
theorem proved :
    OtherPropertiesRowMUA4x021PerfectlyNormalAndNotSeparableAndLindelofAndNotH8F5961 := by
  have := mooreZfcLSpace_perfectlyNormal
  have := mooreZfcLSpace_hereditarilyLindelof
  exact ⟨MooreZfcLSpace ⊕ ℝₗ, inferInstance,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    perfectlyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ mooreZfcLSpace_not_separable (TopologicalSpace.separableSpace_sum_iff.1 h).1,
    fun h ↦ SorgenfreyLine.not_sigmaCompactSpace (sigmaCompactSpace_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5166
