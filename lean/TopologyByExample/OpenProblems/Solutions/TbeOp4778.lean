/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.Comb

/-!
# TBE-OP-4778: Alexandroff `T₀`-spaces with `ind = m` and `dim = n`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim` (Question 4.35 of the
source): for all positive integers `m, n` there is an Alexandroff `T₀`-space with `ind = m` and
`dim = n`. The answer is yes, by a short construction: the "broom" with `n + 1` minimal points
below the bottom of a chain of `m` points, with the upper-set topology. Its height is `m`, so
`ind = m`, and all `n + 1` minimal points lie below the top of the chain, so `dim = n`
(`AlexPoset.Comb` with `ℓ = 0`).

The question is Question 4.35 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The answer follows quickly from two facts recorded in that
survey: `ind` of an Alexandroff `T₀`-space is the height of its specialization order, and the
covering dimension of a finite space is determined by its minimal open sets.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4778

/-- Every pair `(ind, dim) = (m, n)` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim := fun m n hm _ =>
  ⟨Comb (n + 1) m (fun _ => 0), inferInstance, isAlexandroffSpace, inferInstance,
    Comb.ind_exact (Nat.succ_pos n) hm rfl, Comb.dim_exact n hm rfl fun _ _ => hm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4778
