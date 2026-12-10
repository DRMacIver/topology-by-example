/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4890

/-!
# TBE-OP-4891: a second-countable well-filtered $T_0$ space is sober

The question asks whether there is a second-countable, well-filtered $T_0$ space that is not
sober. There is none: a second-countable space is first-countable, and every first-countable
well-filtered $T_0$ space is sober (`TopologyByExample.OpenProblems.Solutions.TbeOp4890`).

The underlying result is Theorem 4.2 ((2) ⇒ (1)) of Xu, Shen, Xi and Zhao, *First countability,
ω-well-filtered spaces and reflections*, Topology Appl. 279 (2020) 107255 (arXiv:1911.13201;
the arXiv version was read); see `TopologyByExample.OpenProblems.Solutions.TbeOp4890.Sober` for
how the formal proof relates to it. The reference and argument outline were proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4891

/-- **TBE-OP-4891 is disproved.** Every second-countable well-filtered $T_0$ space is sober. -/
theorem disproved : ¬ FrontierMined.NonHausdorffFrontierWellFilteredNonSoberSecondCountable := by
  rintro ⟨X, _, _, hns, h0, hwf⟩
  exact TbeOp4890.disproved ⟨X, inferInstance, inferInstance, hns, h0, hwf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4891
