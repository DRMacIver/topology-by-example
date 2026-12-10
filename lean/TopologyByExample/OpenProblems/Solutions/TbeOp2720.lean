/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0432

/-!
# TBE-OP-2720: a Lindelöf space that is closed in no Lindelöf `C_p(X)`

We prove `disproved : ¬ EveryLindelofClosedInLindelofCp`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0432.disproved` it is not a closed subspace of any Lindelöf
`C_p(X)`. No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2720

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf `C_p(X)`: the Sorgenfrey
line is a counterexample. -/
theorem disproved :
    ¬ CpTheoryAndFunctionSpaces.EveryLindelofClosedInLindelofCp := by
  intro h
  exact TbeOp0432.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp2720
