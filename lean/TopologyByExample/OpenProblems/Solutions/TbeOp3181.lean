/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1086

/-!
# TBE-OP-3181: no Fréchet–Urysohn `C_p(X)` with second-countable `X` is discretely `g`-selective

We disprove `QagtPartQ3.TkachukSecondCountableFrechetCpDiscretelyGSelective`, V. V. Tkachuk's
question (*`C_p`-theory in 2022*, Questions and Answers in General Topology 41 (2023),
Problem 48; the survey, read after this file was first written, agrees with the formalized
reading) whether some second-countable Tychonoff space `X` has `C_p(X)`
Fréchet–Urysohn and discretely `g`-selective. This is the special case of TBE-OP-1086: the main
theorem of the imported module shows that no nonempty `X` with Fréchet–Urysohn `C_p(X)` has
`C_p(X)` discretely `g`-selective, with no assumption on the weight of `X`. See that module for
the sources and for which parts of the argument are the agents' own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3181

open TopologyByExample.OpenProblems

/-- **TBE-OP-3181** (negative answer): there is no nonempty second-countable Tychonoff space `X`
such that `C_p(X)` is Fréchet–Urysohn and discretely `g`-selective. -/
theorem disproved : ¬ QagtPartQ3.TkachukSecondCountableFrechetCpDiscretelyGSelective := by
  rintro ⟨X, _, hne, -, -, hFU, hsel⟩
  exact @TbeOp1086.not_isDiscretelyGSelective X _ hne hFU hsel

end TopologyByExample.OpenProblems.Solutions.TbeOp3181
