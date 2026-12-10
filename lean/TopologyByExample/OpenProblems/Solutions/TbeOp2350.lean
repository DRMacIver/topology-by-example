/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1931

/-!
# TBE-OP-2350: a Lindelöf `Σ`-group of uncountable `δ`-tightness

We disprove `ArhangelskiiTkachenkoGroups1.At532LindelofSigmaGroupDeltaTight` (Open Problem 5.3.2
of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Lindelöf `Σ` case):
a Lindelöf `Σ`-group need not have countable `δ`-tightness.

The witness is the group of `TbeOp1931`: the subgroup of `C2 ^ ℝ` of the functions that are
constant off a finite set. It is `σ`-compact, hence a Lindelöf `Σ`-space
(`TbeOp1931.isLindelofSigmaSpace_G`), and its `δ`-tightness is uncountable
(`TbeOp1931.not_isDeltaTight`). The `δ`-tightness used is the book's (p. 48), and the printed
wording was checked against the book. For the question as printed the answer is elementary.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. No published source recording this answer was found; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2350

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.TbeOp1931

/-- A Lindelöf `Σ`-group need not have countable `δ`-tightness. -/
theorem disproved : ¬ At532LindelofSigmaGroupDeltaTight := fun h ↦
  not_isDeltaTight (h G inferInstance inferInstance isLindelofSigmaSpace_G)

end TopologyByExample.OpenProblems.Solutions.TbeOp2350
