/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

/-!
# TBE-OP-5668: the modified Fort space on ℝ has finitely many homeomorphism orbits

The modified Fort space on `ℝ` is `ℝ ⊕ Bool`, where a set is open when, if it contains one of
the two new points, it contains all but finitely many reals; its topology does not involve the
topology of `ℝ`. So any bijection of `ℝ` together with any permutation of the two new points is a
homeomorphism.
Transpositions of the reals and of the two new points then show that every point lies in the
orbit of `0` or of one of the new points, so there are at most two orbits. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5668

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5668 holds: the modified Fort space on `ℝ` has finitely many homeomorphism orbits. -/
theorem proved : FrontierMined.PartialMatchModifiedFortHasFinitelyManyOrbits := by
  classical
  refine finitelyManyOrbitsSpace_of_reps
    (![ModifiedFort.some (0 : ℝ), ModifiedFort.infty false] : Fin 2 → ModifiedFort ℝ) ?_
  intro x
  induction x with
  | coe x =>
    refine ⟨0, modifiedFortHomeomorph (Equiv.swap 0 x) (Equiv.refl Bool), ?_⟩
    simp
  | infty b =>
    refine ⟨1, modifiedFortHomeomorph (Equiv.refl ℝ) (Equiv.swap false b), ?_⟩
    simp

end TopologyByExample.OpenProblems.Solutions.TbeOp5668
