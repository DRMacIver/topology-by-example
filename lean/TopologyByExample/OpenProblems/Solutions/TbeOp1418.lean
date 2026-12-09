/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-!
# TBE-OP-1418: Isbell topology on `C(Y, Z)` need not be regular

We disprove `CpTheoryAndFunctionSpaces.IsbellTopologyRegular`
(Open Problems in Topology II, Ch. 3, Problem 7, regular case, p. 17).

Using the Arens–Fort space `ArensFort` and the discrete regular space `Bool` from `TbeOp3110`,
the Isbell topology `isbellTop` on `C(ArensFort, Bool)` is splitting and contains the subbasic
open set `openGH`, so by `TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH` it is not regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1418

open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-- Disproof of `CpTheoryAndFunctionSpaces.IsbellTopologyRegular` (TBE-OP-1418). -/
theorem disproved : ¬ IsbellTopologyRegular := by
  intro h
  exact not_regular_of_isSplitting_of_isOpen_openGH isbellTop
    isSplitting_isbellTop isOpen_openGH_isbellTop (h ArensFort Bool inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1418
