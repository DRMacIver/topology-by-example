/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3308

/-!
# TBE-OP-2873: a characterized subgroup of the circle that is not `G_{δσ}`

We prove `SpmAndArxivSurveys.DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma`: there
is a sequence of integers `u` such that the characterized subgroup `t_u(𝕋) = {z | z ^ u n → 1}`
of the circle is not a countable union of `G_δ` sets. The integer sequence
`u n = 2 ^ (n (n + 3))` works; its characterized subgroup is the one shown not to be `G_{δσ}`
for TBE-OP-3308.

*Source.* The question is D. Dikranjan and D. Impieri, *Questions on the Borel complexity of
characterized subgroups*, arXiv:1309.6228, Question 4.2 (a) (p. 12). The answer (yes) also
follows from P. Leonetti, *Complexity and Polishability of characterized subgroups on the unit
circle*, arXiv:2608.23801 (2026, preprint), Theorem 2.19 and Remark 3.11; that proof is not the
one used here. The argument formalized here (coding the set of `0`–`1` matrices with finite rows
into the circle, plus a Baire-category proof that this set is not `G_{δσ}`) was proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2873

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.FiniteRowsCoding

/-- There is a sequence of integers whose characterized subgroup of the circle is not
`G_{δσ}`. -/
theorem proved : DikranjanImpieriCharacterizedSubgroupCircleNotGDeltaSigma := by
  refine ⟨fun n => (useq n : ℤ), fun ⟨G, hG, hT⟩ => not_gDeltaSigma_useq G hG ?_⟩
  simpa only [zpow_natCast] using hT

end TopologyByExample.OpenProblems.Solutions.TbeOp2873
