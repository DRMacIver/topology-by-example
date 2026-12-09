/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1418

/-!
# TBE-OP-1859: Isbell topology on `C(Y, Z)` need not be Tychonoff

We disprove `CpTheoryAndFunctionSpaces.IsbellTopologyTychonoff`
(Open Problems in Topology II, Ch. 3, Problem 7, Tychonoff case, p. 17).

Immediate corollary of `TbeOp1418` / `TbeOp3110`: `Bool` is discrete (hence Tychonoff), while
`(C(ArensFort, Bool), isbellTop)` is not regular and hence not Tychonoff.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1859

open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-- Disproof of `CpTheoryAndFunctionSpaces.IsbellTopologyTychonoff` (TBE-OP-1859). -/
theorem disproved : ¬ IsbellTopologyTychonoff := by
  intro h
  have hT35 : @T35Space C(ArensFort, Bool) isbellTop := h ArensFort Bool inferInstance
  let _ : TopologicalSpace C(ArensFort, Bool) := isbellTop
  exact not_regular_of_isSplitting_of_isOpen_openGH isbellTop
    isSplitting_isbellTop isOpen_openGH_isbellTop inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp1859
