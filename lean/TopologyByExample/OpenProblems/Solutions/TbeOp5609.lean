/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5609: the fortissimo space glued to Sierpiński space has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup`. Every
permutation of the countable ordinals, acting on the isolated points `pt a` and fixing `p` and `q`,
is a homeomorphism of the space, because the open sets are described by membership of `p` and `q`
and by countability of a set of indices. Two transpositions of countable ordinals sharing one point
do not commute. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5609

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms Order

/-- TBE-OP-5609 fails: the fortissimo space glued to Sierpiński space does not have an abelian
homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup :=
  not_abelian_of_perm FortissimoSierpinski.lift TopologyByExample.FortissimoSierpinski.pt
    TopologyByExample.FortissimoSierpinski.pt_injective (fun _ _ ↦ rfl)
    (a := (⊥ : OmegaOne)) (b := succ ⊥) (c := succ (succ ⊥))
    (lt_succ _).ne (lt_succ _).ne ((lt_succ _).trans (lt_succ _)).ne

end TopologyByExample.OpenProblems.Solutions.TbeOp5609
