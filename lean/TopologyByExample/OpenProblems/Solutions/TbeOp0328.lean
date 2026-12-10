/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp0328.Topology

/-!
# TBE-OP-0328: a totally disconnected topological field need not be zero-dimensional

Shell's question, as posed by Comfort (van Mill–Reed, *Open Problems in Topology*, 1990, Chapter 21,
Question 3M.3, pp. 337–338): is every totally disconnected topological field zero-dimensional?
The answer is no, in ZFC. The witness is the field `ℚ(X_α : α < 𝔠)` with the topology induced by
an embedding into `ℝ × ℂ` whose values on the generators are chosen by transfinite recursion so
that the image meets the boundary of every open set `V ∋ 0` inside the unit ball
(`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Construction`); the first coordinate of the
embedding is injective with image missing the dense set `c + ℚ` for a fixed transcendental `c`,
which makes the field totally disconnected
(`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Topology`).

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; it is not taken from a published source that was
read. The agents re-derived and simplified it: a fixed real `c` transcendental over `ℚ` replaces the
proposal's `√2` as the excluded value of the first coordinate, the boundary point is found on a
connected segment rather than as the first exit point of a ray, and the final separation uses
complete normality of `ℝ × ℂ` instead of explicit distance functions. M. I. Ursul (*On dimension
theory of topological fields*, Izv. Akad. Nauk Mold. SSR, Ser. Fiz.-Tekh. Mat. Nauk 1987, no. 3,
47–48) announced totally disconnected separable metrizable topological fields of positive inductive
dimension; only the zbMATH review of that note (Zbl 0659.12020) was read, not the note itself. The
statement of the question on pp. 337–338 of van Mill–Reed was read. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- **TBE-OP-0328 is disproved.** There is a totally disconnected Hausdorff topological field that
is not zero-dimensional. -/
theorem disproved : ¬ TopologicalGroups.ShellTotallyDisconnectedTopologicalFieldZeroDim :=
  fun h => not_zeroDimensional_K (h K inferInstance continuous_add_K continuous_neg_K
    continuous_mul_K continuousOn_inv_K totallyDisconnected_K)

end TopologyByExample.OpenProblems.Solutions.TbeOp0328
