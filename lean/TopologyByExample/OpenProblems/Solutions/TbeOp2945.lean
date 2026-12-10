/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1835
public import TopologyByExample.OpenProblems.Solutions.TbeOp2536.Presentations

/-!
# Baire Wijsman hyperspaces for all compatible metrics force a Baire space (survey form)

Zsilinszky's question (Question 4.7 of J. Cao, *Three open problems on the Wijsman topology*)
asks whether a metrizable space `X` is Baire whenever its Wijsman hyperspace of nonempty closed
sets is Baire for every compatible metric. The catalogue records it twice, with two presentations
of the Wijsman hyperspace: `QagtPartQ2.CaoZsilinszkyAllWijsmanBaireImpliesBaire` (answered in
`TbeOp1835`) and `SpmAndArxivSurveys.CaoWijsmanAlwaysBaireImpliesSpaceBaire`, treated here. The
two hyperspaces are homeomorphic by the identity on underlying closed sets
(`TbeOp2536.same_hyperspace`), so the answer transfers.

The argument of `TbeOp1835` was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean; this file only transports it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2945

/-- A metrizable space whose Wijsman hyperspace (in the survey presentation) is Baire for every
compatible metric is itself Baire. -/
theorem proved : SpmAndArxivSurveys.CaoWijsmanAlwaysBaireImpliesSpaceBaire := by
  intro X t hm h
  apply TbeOp1835.proved X hm
  intro m he
  subst t
  obtain ⟨e⟩ := @TbeOp2536.same_hyperspace X m
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.wijsmanTopology X
  have := h m rfl
  exact e.isOpenEmbedding.baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2945
