/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4760

/-!
# TBE-OP-4659: Existence of spaces `Y, Z` with `t_1^Z ≠ t_Is` on `C(Y, Z)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZIsbellDistinctIsbell`,
answering Question 3.2 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General
Topology* 32 (2014), p. 31) affirmatively as an immediate consequence of `TbeOp4760` (with
`Z = Bool`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4659

/-- **TBE-OP-4659** holds: taking `Z = Bool` and `Y = ZTopologyCounterexample.Space` gives
`zIsbellTopology Y Z ≠ stdIsbellTopology Y Z`. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZIsbellDistinctIsbell := by
  obtain ⟨Y, tY, h⟩ := TbeOp4760.proved
  exact ⟨Y, Bool, tY, inferInstance, h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4659
