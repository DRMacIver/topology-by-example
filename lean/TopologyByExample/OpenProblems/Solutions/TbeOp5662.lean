/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5662: Misra's space `E₀` has uncountably many autohomeomorphisms

We prove `¬ FrontierMined.PartialMatchMisraE0HasCountableHomeomorphismGroup`.
Every permutation of the countable ordinals, applied to the cells of every row of both
sheets at once and fixing the rows and the apexes, is a homeomorphism of Misra's space `E₀`: the
open sets are described by countability of sets of cell indices in each row.
The transpositions exchanging `0` with each countable ordinal give uncountably many distinct
homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5662

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

/-- TBE-OP-5662 fails: Misra's space `E₀` does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasCountableHomeomorphismGroup :=
  not_countable_of_perm MisraE0.lift (TopologyByExample.MisraE0.cell false ⊥)
    (fun _ _ h ↦ (TopologyByExample.MisraE0.cell.inj h).2.2) (fun _ _ ↦ rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp5662
