/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-!
# TBE-OP-4759: `t_co^{Bool}` can differ from `t_co` on `C(Y, Bool)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteCompactOpenDiffers`,
answering Question 10(i) of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in
General Topology* 32 (2014), p. 32) affirmatively via the locally compact Tychonoff space
`ZTopologyCounterexample.Space`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4759

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4759** holds: on `C(ZTopologyCounterexample.Space, Bool)`, the `Bool`-compact-open
topology differs from the compact-open topology. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteCompactOpenDiffers :=
  ⟨Space, inferInstance,
    zCompactOpenTopology_ne_compactOpen Bool true false (isOpen_discrete _) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4759
