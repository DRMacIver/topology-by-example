/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.IntervalSuspension

/-!
# Locally injectively path connected, unique sequential limits, not KC (TBE-OP-8685)

The suspension `TopologyByExample.IntervalSuspension.Pt` of continuum many open intervals is
locally injectively path connected and has unique sequential limits, but is not KC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.IntervalSuspension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8685

/-- `Curated100Frontier8685` holds: the suspension of uncountably many spines, with countable
exceptions at the bottom pole and finite exceptions at the top pole, is locally injectively path
connected,
has unique sequential limits, and is not KC. -/
theorem curated100Frontier8685 : OpenProblems.FrontierMined.Curated100Frontier8685 :=
  ⟨Pt, inferInstance, locallyInjectivelyPathConnectedSpace, uniqueSequentialLimitsSpace, notKCSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8685
