/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

/-!
# TBE-OP-5599: the either–or space has uncountably many homeomorphisms

The either–or space is represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`.
Every permutation of the discrete reals is a homeomorphism, and extends (fixing the new point) to
a homeomorphism of the open extension, since the open sets there are the open sets of the
discrete reals and the whole space; together with any permutation of `Bool` this gives a
homeomorphism of the sum.
The translations `x ↦ x + r` therefore give an injective family of homeomorphisms indexed by
`ℝ`, so the homeomorphism group is uncountable. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5599

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- The homeomorphism induced by translating the reals by `r`. -/
private noncomputable def tr (r : ℝ) :
    OpenExtension DiscreteReal ⊕ Bool ≃ₜ OpenExtension DiscreteReal ⊕ Bool :=
  eitherOrHomeomorph (discreteRealEquiv (Equiv.addRight r)) (Equiv.refl Bool)

private theorem tr_injective : Function.Injective tr := by
  intro r s hrs
  have h := congrArg (fun g ↦ g (Sum.inl (OpenExtension.some ((WithTopology.equiv ℝ ⊥).symm 0))))
    hrs
  simpa [tr, OpenExtension.some_inj] using h

/-- TBE-OP-5599 fails: the either–or space has uncountably many autohomeomorphisms. -/
theorem disproved : ¬ FrontierMined.PartialMatchEitherOrHasCountableHomeomorphismGroup := by
  intro h
  have := h.out
  exact not_countable (α := ℝ) tr_injective.countable

end TopologyByExample.OpenProblems.Solutions.TbeOp5599
