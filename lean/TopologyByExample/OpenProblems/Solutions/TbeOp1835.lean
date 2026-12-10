/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Solutions.TbeOp1835.Construction

/-!
# A metrizable space whose Wijsman hyperspaces are all Baire is Baire

Let `X` be a metrizable space such that the hyperspace of nonempty closed subsets of `X` with the
Wijsman topology of `d` is a Baire space for every compatible metric `d`. Then `X` is a Baire
space. Contrapositively, if `X` is not Baire, a nonempty open set of `X` is meagre, and a
compatible metric built from it makes the Wijsman hyperspace non-Baire.

The problem is Question 4.7 (posed by Zsilinszky) of J. Cao, Three open problems on the Wijsman
topology, Questions and Answers in General Topology 35 (2017), 49–58 (read). The survey records
the answer for almost locally separable `X` (Zsilinszky; Theorem 4.10 there; Zsilinszky's paper
was not read). No published source recording the general answer was found. The argument (a
compatible metric built from a meagre open set) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed
as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

/-- A metrizable space whose Wijsman hyperspaces are Baire for every compatible metric is itself a
Baire space. -/
theorem proved : CaoZsilinszkyAllWijsmanBaireImpliesBaire := by
  intro X t hmet hyp
  by_contra hX
  obtain ⟨m, htop, hnb⟩ := @TopologyByExample.OpenProblems.Solutions.TbeOp1835.exists_bad_metric X
    (TopologicalSpace.metrizableSpaceMetric X) hX
  exact hnb (hyp m htop)

end TopologyByExample.OpenProblems.Solutions.TbeOp1835
