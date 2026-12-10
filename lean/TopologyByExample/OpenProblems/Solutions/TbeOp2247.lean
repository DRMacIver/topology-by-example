/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Game

/-!
# The strong Choquet game on a Wijsman hyperspace

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017); arXiv:1609.03119), Question 3.9, asks whether `(2^X, T_W(d))` must be strongly
Choquet or strongly `α`-favorable for every compatible metric `d` on a completely metrizable space
`X`; Piątkiewicz and Zsilinszky proved this for locally separable `X`. The answer is yes in
general: player `α` has a winning tactic (`TbeOp2247.all_metrics`, giving also `TbeOp2699`). Fix a
complete compatible metric `ρ`. Given a move `(A, U)`, `α` answers with a neighbourhood `W` of `A`
cut out by a finite lower-distance test and the requirement to hit finitely many small `ρ`-balls
centred in `A`; every finite set with one point in each ball lies in `W`, so a later move forced
inside `W` must contain a whole earlier ball. The radii are chosen from `(A, U)` alone so that the
forced balls shrink geometrically; following them gives `ρ`-Cauchy sequences of centres, and the
closure of the set of eventual centres lies in every move.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found; it may well be known. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2

/-- A compatible complete metric gives a winning strategy on the Wijsman hyperspace. -/
theorem proved : CaoCompleteMetricWijsmanStronglyChoquet := by
  intro Y d h
  obtain ⟨σ, legal, win⟩ := all_metrics Y h
  refine ⟨fun n history ↦ σ (history (Fin.last n)).1 (history (Fin.last n)).2,
    fun A U ↦ ⟨fun n hU _ ↦ legal _ _ (hU n le_rfl).1 (hU n le_rfl).2, win A U⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

