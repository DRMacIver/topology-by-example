/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.Kernel

/-!
# TBE-OP-4951: exact number of closed sets of maximal `Ind_F`

We prove `QagtPartQ3.GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo` (follow-up to `TBE-OP-4780`
with `n ≥ 2`): for all integers `m ≥ 1` and `n ≥ 2` there is an Alexandroff `T₀`-space `X` with
`Ind(X) = m` and exactly `n` closed sets `F` with `Ind_F(X) = m`.

The space is `Tail 1 (n - 2)` for `m = 1` and `Tail m (n - 1)` for `m ≥ 2`. `Tail m c` is the
partial order with teeth `p 0, …, p m`, a spine `q 0 < ⋯ < q (m - 1)` with `p i < q j` iff
`i - 1 ≤ j`, and a chain `r 0 < ⋯ < r (c - 1)` above `p m` only, with the upper-set topology. In an
upper-set space the upper closure `↑F` is the smallest open set containing `F`, so
`Ind_F(X) ≤ k + 1` exactly when the frontier of `↑F` has `Ind ≤ k`. For `m ≥ 2` the closed sets with
`Ind_F = m` are `{p m} ∪ {r k : k < t}`, `t ≤ c`; for `m = 1` there is also `{p 0}`.

The question is Question 3.38 of the survey *Dimension theory and Alexandroff topological spaces*
by D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General
Topology 42 (2024)), read and compared with the statement; the survey asks it for all positive
`m, n`; this problem and its companion are the catalogue's split of that question around the
pair `(1, 1)`, which is impossible (`TBE-OP-4780`). No published answer was found by one
bibliographic search.
The family was found by the agents by computer search over small finite posets (exhaustive
enumeration of posets up to isomorphism, with a program computing the dimension functions as
defined in this library) and then proved in general. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4951

/-- Positive answer to `TBE-OP-4951`. -/
theorem proved : GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo :=
  AlexPoset.exists_of_two_le_card

end TopologyByExample.OpenProblems.Solutions.TbeOp4951
