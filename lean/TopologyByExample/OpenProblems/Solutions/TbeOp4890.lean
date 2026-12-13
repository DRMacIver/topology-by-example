/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.TbeOp4890.Sober

/-!
# TBE-OP-4890: a first-countable well-filtered $T_0$ space is sober

The question asks whether there is a first-countable, well-filtered $T_0$ space that is not sober.
There is none: every first-countable well-filtered space is quasi-sober
(`TopologyByExample.OpenProblems.Solutions.TbeOp4890.quasiSober_of_firstCountable_of_wellFiltered`),
so with $T_0$ it is sober.

This is Theorem 4.2 ((2) ⇒ (1)) of Xu, Shen, Xi and Zhao, *First countability, ω-well-filtered
spaces and reflections*, Topology Appl. 279 (2020) 107255 (arXiv:1911.13201), whose Theorem 4.1
gives the directedness of irreducible closed sets; the arXiv version (v1, 2019) was read, the
published version was not. The first step of the proof follows the proof of its Theorem 4.1; the
second step, a second application of well-filteredness in place of the paper's argument through
$d$-spaces, is the agents' own variant. The reference
and argument outline were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help
on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4890


/-- **TBE-OP-4890 is disproved.** Every first-countable well-filtered $T_0$ space is sober. -/
theorem disproved : ¬ FrontierMined.NonHausdorffFrontierWellFilteredNonSoberFirstCountable := by
  rintro ⟨X, _, _, hns, _, _⟩
  have : QuasiSober X := quasiSober_of_firstCountable_of_wellFiltered
  exact hns {}

end TopologyByExample.OpenProblems.Solutions.TbeOp4890
