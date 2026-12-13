/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

/-!
# TBE-OP-5666: the modified Fort space on ℝ has a non-abelian homeomorphism group

The modified Fort space on `ℝ` is `ℝ ⊕ Bool`, where a set is open when, if it contains one of
the two new points, it contains all but finitely many reals; its topology does not involve the
topology of `ℝ`. So any bijection of `ℝ` together with any permutation of the two new points is a
homeomorphism.
The homeomorphisms induced by `x ↦ x + 1` and `x ↦ -x` do not commute (at `0` one composite
gives `-1` and the other `1`). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5666

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5666 fails: the homeomorphism group of the modified Fort space on `ℝ` is not
abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchModifiedFortHasAbelianHomeomorphismGroup := by
  intro h
  have := congrArg (fun g ↦ g (ModifiedFort.some (0 : ℝ)))
    (h.out (modifiedFortHomeomorph (Equiv.addRight (1 : ℝ)) (Equiv.refl Bool))
      (modifiedFortHomeomorph (Equiv.neg ℝ) (Equiv.refl Bool)))
  simp only [Homeomorph.trans_apply, modifiedFortHomeomorph_some, ModifiedFort.some_inj] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5666
