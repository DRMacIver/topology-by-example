/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5660: Misra's space `E₀` has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchMisraE0HasAbelianHomeomorphismGroup`.
Every permutation of the countable ordinals, applied to the cells of every row of both
sheets at once and fixing the rows and the apexes, is a homeomorphism of Misra's space `E₀`: the
open sets are described by countability of sets of cell indices in each row.
Two transpositions of countable ordinals sharing one point give homeomorphisms that do not
commute. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5660

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms Order

/-- TBE-OP-5660 fails: Misra's space `E₀` does not have an abelian homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMisraE0HasAbelianHomeomorphismGroup :=
  not_abelian_of_perm MisraE0.lift (TopologyByExample.MisraE0.cell false ⊥)
    (fun _ _ h ↦ (TopologyByExample.MisraE0.cell.inj h).2.2) (fun _ _ ↦ rfl)
    (a := (⊥ : OmegaOne)) (b := succ ⊥) (c := succ (succ ⊥))
    (lt_succ _).ne (lt_succ _).ne ((lt_succ _).trans (lt_succ _)).ne

end TopologyByExample.OpenProblems.Solutions.TbeOp5660
