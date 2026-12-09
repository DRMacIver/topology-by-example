/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-!
# TBE-OP-2721: Greatest splitting topology on `C(Y, Z)` need not be Tychonoff

We disprove `CpTheoryAndFunctionSpaces.GreatestSplittingTopologyTychonoff`
(Open Problems in Topology II, Ch. 3, Problem 2, Tychonoff case, p. 16).

Using the Arens–Fort space `ArensFort` and the discrete Tychonoff space `Bool` from `TbeOp3110`,
the greatest splitting topology on `C(ArensFort, Bool)` is not regular, hence not Tychonoff.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2721

open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-- Disproof of `CpTheoryAndFunctionSpaces.GreatestSplittingTopologyTychonoff` (TBE-OP-2721). -/
theorem disproved : ¬ GreatestSplittingTopologyTychonoff := by
  intro h
  have hT35 : @T35Space C(ArensFort, Bool) greatestSplittingTop := h ArensFort Bool inferInstance
  let _ : TopologicalSpace C(ArensFort, Bool) := greatestSplittingTop
  exact not_regular_of_isSplitting_of_isOpen_openGH greatestSplittingTop
    isSplitting_greatestSplittingTop isOpen_openGH_greatestSplittingTop inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp2721
