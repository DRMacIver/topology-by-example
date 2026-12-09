/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3187.Kernel
public import TopologyByExample.OpenProblems.Solutions.TbeOp3187.Game

/-!
# TBE-OP-3187: `C_p(X, [0, 1])` is discretely `g`-selective for uncountable first-countable compacta

We prove `QagtPartQ3.TkachukUncountableFirstCountableCompactCpIDiscretelyGSelective`, the
question of V. V. Tkachuk (*`C_p`-theory in 2022*, Questions and Answers in General Topology 41
(2023), Problem 49) whether, for every uncountable first-countable compact space `X`, Player P
has a winning strategy in the discrete selection game `CD(C_p(X, [0, 1]))` of Definition 5.35 of
the same survey. The answer is yes.

The condensation points of `X` form a nonempty set without isolated points
(`condensationPoints_nonempty`, `exists_mem_condensationPoints_ne`), and every point has a
countable neighbourhood base, so `isDiscretelyGSelective_of_crowded` applies. That theorem adapts
the proof of Theorem 5.49 of the survey, which treats zero-dimensional crowded pseudocompact
spaces: the adequate-set bookkeeping, the enlargement step `(∗)` and the final compactness
argument are taken from it, while the use of closed neighbourhoods of points of a crowded set in
place of clopen pieces, the Urysohn functions used for the answers, and the condensation-point
argument are the agents' own. No source that was read states this answer. The argument has not
been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

open TopologyByExample.OpenProblems

/-- **TBE-OP-3187** (positive answer): for every uncountable first-countable compact Hausdorff
space `X`, the space `C_p(X, [0, 1])` is discretely `g`-selective. -/
theorem proved : QagtPartQ3.TkachukUncountableFirstCountableCompactCpIDiscretelyGSelective := by
  intro X _ _ _ hX _
  obtain ⟨p, hp⟩ := condensationPoints_nonempty hX
  exact isDiscretelyGSelective_of_crowded hp fun x hx U hU ↦
    exists_mem_condensationPoints_ne hx hU

end TopologyByExample.OpenProblems.Solutions.TbeOp3187
