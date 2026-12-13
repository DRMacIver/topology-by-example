/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample

/-!
# A retract of a co-sober space need not be co-sober

Problem TBE-OP-3867 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 9.6) asks whether every retract of a co-sober space is co-sober. Xu, Xu, Ji and Qiu,
*Kernel retracts of co-sober spaces* (arXiv:2611.01531, an unrefereed preprint, read directly),
Corollary 8.2, answer no: van Douwen's space is a retract of its chain extension, which is
co-sober, through the inclusion `ChainExt.mu` and the projection `ChainExt.proj`.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3867

open CoSober CoSober.KernelExample

/-- **TBE-OP-3867** fails: van Douwen's space is a retract of its co-sober chain extension but is
not co-sober. -/
theorem disproved : ¬SpmAndArxivSurveys.XuZhaoRetractOfCoSoberIsCoSober := fun h ↦
  not_isCoSoberSpace_Z (h Y Z (ChainExt.proj z₀) (ChainExt.mu z₀) isCoSoberSpace_Y
    (ChainExt.continuous_proj z₀) (ChainExt.continuous_mu z₀) fun _ ↦ rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp3867
