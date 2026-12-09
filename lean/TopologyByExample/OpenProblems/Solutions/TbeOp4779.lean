/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.Comb

/-!
# TBE-OP-4779: Alexandroff `T₀`-spaces with `ind = m` and `dim_q = n`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim` (Question 6.12 of the
source): for all positive integers `m, n` there is an Alexandroff `T₀`-space with `ind = m` and
quasi covering dimension `dim_q = n`. The answer is yes, by a short construction: the "broom"
with `n + 1` minimal points below the bottom of a chain of `m` points, with the upper-set
topology. Its height is `m`, so `ind = m`; its width is `n + 1` and its `n + 1` minimal points
form an antichain with dense upper closure below the top of the chain, so `dim_q = n`
(`AlexPoset.Comb` with `ℓ = 0`).

The question is Question 6.12 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The answer follows quickly from two facts recorded in that
survey: `ind` of an Alexandroff `T₀`-space is the height of its specialization order, and `dim_q` is
the supremum of the covering dimensions of the open dense subspaces.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4779

/-- Every pair `(ind, dim_q) = (m, n)` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim := fun m n hm hn =>
  ⟨Comb (n + 1) m (fun _ => 0), inferInstance, isAlexandroffSpace, inferInstance,
    Comb.ind_exact (Nat.succ_pos n) hm rfl, (Comb.quasi_exact n hm rfl fun _ _ => hm).1,
    ((Comb.quasi_exact n hm rfl fun _ _ => hm).2.resolve_left (by omega))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4779
