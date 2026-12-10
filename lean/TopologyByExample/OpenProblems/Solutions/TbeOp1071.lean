/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Solutions.TbeOp0433

/-!
# TBE-OP-1071: a Lindelöf space that is closed in no Lindelöf topological vector space

We prove `disproved : ¬ EveryLindelofClosedInLindelofTvs`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0433.disproved` it is not a closed subspace of any Lindelöf
Hausdorff real topological vector space (a corollary of `TbeOp0688.disproved`: the Sorgenfrey line
is not a closed subspace of any Lindelöf topological group). No published source recording this
answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1071

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff real
topological vector space: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofTvs := fun h =>
  TbeOp0433.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1071
