/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-!
# Strongly `α`-favorable Wijsman hyperspaces for all compatible metrics

The stationary-tactic form of Question 3.10 of J. Cao, *Three open problems on the Wijsman
topology* (Questions and Answers in General Topology 35 (2017); arXiv:1609.03119): if the
Wijsman hyperspace `(2^X, T_W(d))` of a metrizable space `X` is strongly `α`-favorable for every
compatible metric `d`, must `X` be completely metrizable? Yes. A winning tactic, applied to the
last move of a finite history, is a winning strategy (`IsStronglyAlphaFavorable.isStronglyChoquet`),
so this is a corollary of the strongly Choquet form answered in `TbeOp2248`.

The argument of `TbeOp2248` was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by the agents and by Lean; the reduction in this file is elementary. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2701

open QagtPartQ2

/-- A winning tactic in the strong Choquet game gives a winning strategy: answer the last move of
the history. -/
theorem IsStronglyAlphaFavorable.isStronglyChoquet {X : Type} [TopologicalSpace X]
    (h : IsStronglyAlphaFavorable X) : IsStronglyChoquet X := by
  obtain ⟨t, legal, win⟩ := h
  exact ⟨fun n history ↦ t (history (Fin.last n)).1 (history (Fin.last n)).2,
    fun x U ↦ ⟨fun n hU _ ↦ legal _ _ (hU n le_rfl).1 (hU n le_rfl).2, win x U⟩⟩

/-- If every compatible Wijsman hyperspace of a metrizable space is strongly `α`-favorable, the
space is completely metrizable. -/
theorem proved : CaoWijsmanStronglyAlphaFavorableImpliesCompletelyMetrizable := by
  intro X t hm h
  refine TbeOp2248.proved X hm fun m he ↦ ?_
  subst t
  exact @IsStronglyAlphaFavorable.isStronglyChoquet _ (wijsmanTopology X) (h m rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp2701
