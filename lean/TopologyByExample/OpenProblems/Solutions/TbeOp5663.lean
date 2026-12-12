/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

public import TopologyByExample.OpenProblems.Solutions.TbeOp5662

/-!
# TBE-OP-5663: Misra's space `E₀` does not have a finite homeomorphism group

We prove `¬ FrontierMined.PartialMatchMisraE0HasFiniteHomeomorphismGroup`.
Every permutation of the countable ordinals, applied to the cells of every row of both
sheets at once and fixing the rows and the apexes, is a homeomorphism of Misra's space `E₀`: the
open sets are described by countability of sets of cell indices in each row.
So the homeomorphism group is uncountable (TBE-OP-5662), and in particular infinite. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5663

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

/-- TBE-OP-5663 fails: Misra's space `E₀` does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasFiniteHomeomorphismGroup :=
  not_finite_of_not_countable TbeOp5662.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp5663
