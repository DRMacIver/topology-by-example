/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4517

/-!
# A Ball-topology selector on a nonseparable metric space

Problem TBE-OP-4518 (V. Gutev, *Selections and hyperspaces*, Recent Progress in General Topology
III, Problem 5.31, Ball case) asks for a strongly zero-dimensional nonseparable metric space
`(X, d)` such that `ℱ(X)` has a `τ_{B(d)}`-continuous selection. The space and selector built for
the Ball-proximal case (TBE-OP-4517) answer it: that selector is also continuous for the Ball
topology (`TbeOp4517.continuous_ball`), because the only miss-sets it needs are complements of a
single closed ball of positive radius.

The space, the selector and the proof of `TbeOp4517.continuous_ball` were written by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this
file is a direct corollary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4518

/-- The ordered metric on the labelled levels of TBE-OP-4517 has a Ball-continuous selection. -/
theorem proved : GutevNonseparableMetricBallSelection :=
  ⟨TbeOp4517.Point true, inferInstance, TbeOp4517.stronglyZeroDimensional true,
    TbeOp4517.not_separableSpace true, TbeOp4517.selectPoint, TbeOp4517.continuous_ball,
    TbeOp4517.selectPoint_mem⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4518
