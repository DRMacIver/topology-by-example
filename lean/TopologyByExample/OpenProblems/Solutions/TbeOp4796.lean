/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-!
# TBE-OP-4796: `t_co^{OnePoint ℕ}` can differ from `t_co` on `C(Y, OnePoint ℕ)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouConvergentSequenceCompactOpenDiffers`,
answering Question 11(i) of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in
General Topology* 32 (2014), p. 32) affirmatively via the locally compact Tychonoff space
`ZTopologyCounterexample.Space`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4796

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4796** holds: on `C(ZTopologyCounterexample.Space, OnePoint ℕ)`, the
`(OnePoint ℕ)`-compact-open topology differs from the compact-open topology. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouConvergentSequenceCompactOpenDiffers := by
  have : TotallyDisconnectedSpace (OnePoint ℕ) := totallyDisconnectedSpace_onePoint_nat
  exact ⟨Space, inferInstance,
    zCompactOpenTopology_ne_compactOpen (OnePoint ℕ) (0 : ℕ) OnePoint.infty
      (isOpen_singleton_onePoint_nat 0) (OnePoint.coe_ne_infty 0).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4796
