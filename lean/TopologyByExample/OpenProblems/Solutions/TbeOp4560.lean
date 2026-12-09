/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4561

/-!
# TBE-OP-4560: The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)` need not be completely regular

We disprove `QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular`
(Georgiou, QAGT 32(1), Question 2, p. 31).

Immediate corollary of `TbeOp4561`: `Bool` is discrete (hence completely regular), while
`(C(ArensFort, Bool), zIsbellTopology ArensFort Bool)` is not regular and hence not completely
regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4560

open TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.TbeOp3110
open TopologyByExample.OpenProblems.Solutions.TbeOp4561

/-- Disproof of `QagtPartQ2.GeorgiouZIsbellTopologyCompletelyRegular` (TBE-OP-4560). -/
theorem disproved : ¬ GeorgiouZIsbellTopologyCompletelyRegular := by
  intro h
  have hCR : @CompletelyRegularSpace C(ArensFort, Bool) (zIsbellTopology ArensFort Bool) :=
    h ArensFort Bool inferInstance
  let _ : TopologicalSpace C(ArensFort, Bool) := zIsbellTopology ArensFort Bool
  exact not_regular_of_isSplitting_of_isOpen_openGH (zIsbellTopology ArensFort Bool)
    isSplitting_zIsbell isOpen_openGH_zIsbell inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp4560
