/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-!
# TBE-OP-0666: a Lindelöf space that is closed in no Lindelöf topological group

We prove `disproved : ¬ ArhangelskiiEveryLindelofClosedInLindelofGroup`. The Sorgenfrey line is a
Lindelöf Tychonoff space, and by `TbeOp0688.disproved` it is not a closed subspace of any
Lindelöf topological group. No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0666

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff topological
group: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.ArhangelskiiEveryLindelofClosedInLindelofGroup := fun h =>
  TbeOp0688.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp0666
