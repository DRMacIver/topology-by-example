/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-!
# TBE-OP-4730: Composition need not be continuous in `Z`-Isbell topologies

We disprove
`TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompositionContinuousZIsbellZCoreCompact`,
answering Question 7 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General
Topology* 32 (2014), p. 31) negatively: taking `X = ZTopologyCounterexample.Space`,
`Y = X ⊕ Unit`, and `Z = Bool`, the space `Y` is `Bool`-corecompact (indeed `Bool`-compact),
yet composition `C(X, Y) × C(Y, Z) → C(X, Z)` fails to be continuous for the `Z`-Isbell
topologies.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4730

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4730** fails: `Space ⊕ Unit` is `Bool`-corecompact, yet composition
`C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool) → C(Space, Bool)` is not continuous for the
`Z`-Isbell topologies. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompositionContinuousZIsbellZCoreCompact :=
  fun h ↦ not_continuous_comp_zIsbell
    (@h Space (Space ⊕ Unit) Bool _ _ _ isZCoreCompact_sum_unit_bool)

end TopologyByExample.OpenProblems.Solutions.TbeOp4730
