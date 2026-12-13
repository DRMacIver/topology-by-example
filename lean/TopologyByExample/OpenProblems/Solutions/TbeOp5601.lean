/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

/-!
# TBE-OP-5601: the either–or space has finitely many homeomorphism orbits

The either–or space is represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`.
Every permutation of the discrete reals is a homeomorphism, and extends (fixing the new point) to
a homeomorphism of the open extension, since the open sets there are the open sets of the
discrete reals and the whole space; together with any permutation of `Bool` this gives a
homeomorphism of the sum.
Transpositions of the reals and of `Bool` then show that every point lies in the orbit of the new
point, of one fixed real, or of one fixed point of `Bool`, so there are at most three orbits. A
short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5601

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms
open Set


/-- TBE-OP-5601 holds: the either–or space has finitely many homeomorphism orbits. -/
theorem proved : FrontierMined.PartialMatchEitherOrHasFinitelyManyOrbits := by
  classical
  let w₀ : DiscreteReal := (WithTopology.equiv ℝ ⊥).symm 0
  refine finitelyManyOrbitsSpace_of_reps
    (![Sum.inl OpenExtension.point, Sum.inl (OpenExtension.some w₀), Sum.inr false] :
      Fin 3 → OpenExtension DiscreteReal ⊕ Bool) ?_
  rintro (z | b)
  · induction z with
    | point => exact ⟨0, Homeomorph.refl _, rfl⟩
    | coe w =>
      refine ⟨1, eitherOrHomeomorph (Equiv.swap w₀ w) (Equiv.refl Bool), ?_⟩
      simp
  · refine ⟨2, eitherOrHomeomorph (Equiv.refl _) (Equiv.swap false b), ?_⟩
    simp

end TopologyByExample.OpenProblems.Solutions.TbeOp5601
