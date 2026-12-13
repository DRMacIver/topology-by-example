/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

/-!
# TBE-OP-5597: the either–or space has a non-abelian homeomorphism group

The either–or space is represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`.
Every permutation of the discrete reals is a homeomorphism, and extends (fixing the new point) to
a homeomorphism of the open extension, since the open sets there are the open sets of the
discrete reals and the whole space; together with any permutation of `Bool` this gives a
homeomorphism of the sum.
The homeomorphisms induced by `x ↦ x + 1` and `x ↦ -x` do not commute (at `0` one composite
gives `-1` and the other `1`). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5597

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5597 fails: the homeomorphism group of the either–or space is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchEitherOrHasAbelianHomeomorphismGroup := by
  intro h
  have := congrArg (fun g ↦ g (Sum.inl (OpenExtension.some ((WithTopology.equiv ℝ ⊥).symm 0))))
    (h.out (eitherOrHomeomorph (discreteRealEquiv (Equiv.addRight 1)) (Equiv.refl Bool))
      (eitherOrHomeomorph (discreteRealEquiv (Equiv.neg ℝ)) (Equiv.refl Bool)))
  simp only [Homeomorph.trans_apply, eitherOrHomeomorph_inl_some, Sum.inl.injEq,
    OpenExtension.some_inj, discreteRealEquiv_symm_apply, EmbeddingLike.apply_eq_iff_eq] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5597
