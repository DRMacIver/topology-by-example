/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-!
# TBE-OP-4760: `t_1^{Bool}` can differ from `t_Is` on `C(Y, Bool)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteIsbellDiffers`,
answering Question 10(ii) of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in
General Topology* 32 (2014), p. 32) affirmatively via the locally compact Tychonoff space
`ZTopologyCounterexample.Space`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4760

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4760** holds: on `C(ZTopologyCounterexample.Space, Bool)`, the `Bool`-Isbell
topology differs from the standard Isbell topology. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteIsbellDiffers :=
  ⟨Space, inferInstance,
    zIsbellTopology_ne_stdIsbellTopology Bool true false (isOpen_discrete _) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4760
