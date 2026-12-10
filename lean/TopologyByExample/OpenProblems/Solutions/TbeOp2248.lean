/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.Local

/-!
# Strong Choquet Wijsman hyperspaces for all compatible metrics

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017); arXiv:1609.03119), Question 3.10, asks whether a metrizable space `X` must be
completely metrizable when its Wijsman hyperspace `(2^X, T_W(d))` of nonempty closed sets is
strongly Choquet for every compatible metric `d`; Piątkiewicz and Zsilinszky proved this for
locally separable `X`. The answer is yes in general. If `X` is not completely metrizable, there
are disjoint closed sets `P` (discrete) and `Y` (not completely metrizable) and a map `P → Y`
with dense range (`exists_probe_target`). Using the points of `P` as distance probes one builds a
compatible metric for which `y ↦ {y}` embeds `Y` as a `G_δ` subspace of the Wijsman hyperspace
(`exists_probe_metric`, `singleton_target`). A `G_δ` subspace of a strongly Choquet space is
strongly Choquet (`stronglyChoquet_of_embedding`), and a metrizable strongly Choquet space is
completely metrizable (`complete_of_stronglyChoquet`), a contradiction.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found; it may well be known. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-- If every compatible Wijsman hyperspace is strongly Choquet, the underlying metrizable
space is completely metrizable. -/
theorem proved : QagtPartQ2.CaoWijsmanStronglyChoquetImpliesCompletelyMetrizable := by
  intro X t hm h
  let _ := metrizableSpaceMetric X
  by_contra hbad
  obtain ⟨P, Y, hP, hY, hd, _, hbadY, c, hc⟩ := exists_probe_target hbad
  exact hbadY (complete_target hP hY hd c hc h)

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
