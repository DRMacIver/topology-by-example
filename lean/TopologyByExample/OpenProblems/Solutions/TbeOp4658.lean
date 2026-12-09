/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4759

/-!
# TBE-OP-4658: Existence of spaces `Y, Z` with `t_co^Z ≠ t_co` on `C(Y, Z)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZCompactOpenDistinctCompactOpen`,
answering Question 3.1 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General
Topology* 32 (2014), p. 31) affirmatively as an immediate consequence of `TbeOp4759` (with
`Z = Bool`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4658

/-- **TBE-OP-4658** holds: taking `Z = Bool` and `Y = ZTopologyCounterexample.Space` gives
`zCompactOpenTopology Y Z ≠ ContinuousMap.compactOpen`. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZCompactOpenDistinctCompactOpen := by
  obtain ⟨Y, tY, h⟩ := TbeOp4759.proved
  exact ⟨Y, Bool, tY, inferInstance, h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4658
