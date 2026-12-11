/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part20

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part20

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint240

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint241

private def block240 : List (ℕ × ℕ) :=
  [(287, 276), (287, 277), (287, 278), (287, 279), (287, 280), (287, 281), (287, 282), (287,
    283), (287, 284), (287, 285), (287, 286), (287, 288), (287, 289), (287, 290), (287,
    292)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step240 :
    FixedPointLRAT.Problem.pruneFrom problem first block240 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block240

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  exact step240

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part20
