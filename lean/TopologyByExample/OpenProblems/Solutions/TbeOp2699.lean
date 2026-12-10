/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Game

/-!
# Strong alpha-favorability for every compatible metric

The stationary-tactic form of Cao's Question 3.9: the Wijsman hyperspace of every completely
metrizable space is strongly `α`-favorable for every compatible metric. This is the tactic
constructed for `TbeOp2247` (`TbeOp2247.all_metrics`); see that file for the argument and its
provenance. Not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2699

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2

/-- The Wijsman hyperspace of every completely metrizable space is strongly α-favorable. -/
theorem proved : CaoCompletelyMetrizableWijsmanStronglyAlphaFavorable :=
  TbeOp2247.all_metrics

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2699

