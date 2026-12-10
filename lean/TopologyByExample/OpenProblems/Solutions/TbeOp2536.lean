/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248
public import TopologyByExample.OpenProblems.Solutions.TbeOp2536.Presentations

/-!
# Strong Choquet Wijsman hyperspaces in the survey presentation

Cao's Question 3.10 (strongly Choquet form) appears twice in the catalogue, with two
presentations of the Wijsman hyperspace and of the strong Choquet game. The two hyperspaces are
homeomorphic by the identity on closed sets and a strategy for list histories gives one for tuple
histories (`TbeOp2536.Presentations`), so the answer of `TbeOp2248` transfers.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2536

/-- Strong Choquet favorability for every compatible Wijsman topology implies that the
original space admits a complete compatible metric. -/
theorem proved : SpmAndArxivSurveys.CaoWijsmanAlwaysStronglyChoquetImpliesCompletelyMetrizable := by
  intro X t hm h
  apply TbeOp2248.proved X hm
  intro m he
  subst t
  obtain ⟨e⟩ := @same_hyperspace X m
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.wijsmanTopology X
  exact TbeOp2248.stronglyChoquet_of_embedding e.isEmbedding
    (e.surjective.range_eq ▸ IsGδ.univ) (tuple_strategy (h m rfl))

end TopologyByExample.OpenProblems.Solutions.TbeOp2536
