/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5688: the one-point compactification of `ℚ` has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchOpcRationalsHasAbelianHomeomorphismGroup`. Every
homeomorphism of `ℚ` extends to a homeomorphism of `OnePoint ℚ` fixing the point at infinity
(`Homeomorph.onePointCongr`). The extensions of the translation `q ↦ q + 1` and of the negation
`q ↦ -q` do not commute: composed in one order they send `0` to `-1`, in the other to `1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5688

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5688 fails: the homeomorphism group of `OnePoint ℚ` is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchOpcRationalsHasAbelianHomeomorphismGroup := by
  intro h
  have hc := congrArg (fun k : OnePoint ℚ ≃ₜ OnePoint ℚ ↦ k ((0 : ℚ) : OnePoint ℚ))
    (h.out (Homeomorph.addRight (1 : ℚ)).onePointCongr (Homeomorph.neg ℚ).onePointCongr)
  simp only [Homeomorph.trans_apply, Homeomorph.onePointCongr_apply] at hc
  change Option.map Neg.neg (Option.map (fun x : ℚ ↦ x + 1) (some 0)) =
    Option.map (fun x : ℚ ↦ x + 1) (Option.map Neg.neg (some 0)) at hc
  norm_num at hc

end TopologyByExample.OpenProblems.Solutions.TbeOp5688
