/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5608: the Fort space of cardinality `2^𝔠` has uncountably many autohomeomorphisms

We prove `¬ FrontierMined.PartialMatchFortTwoToCHasCountableHomeomorphismGroup`. The Fort space
of cardinality `2^𝔠` is the one-point compactification of the discrete space on `Set ℝ`. Every
permutation of a discrete space is a homeomorphism, and it extends to a homeomorphism of the
one-point compactification fixing the point at infinity. Since `Set ℝ` is uncountable, there are
uncountably many such homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5608

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

private instance : Uncountable (WithDiscreteTopology (Set ℝ)) :=
  have : Uncountable (Set ℝ) := Set.singleton_injective.uncountable
  (WithTopology.equiv (Set ℝ) ⊥).symm.injective.uncountable

/-- TBE-OP-5608 fails: the Fort space of cardinality `2^𝔠` does not have a countable
homeomorphism group, since every permutation of its isolated points is a homeomorphism. -/
theorem disproved : ¬FrontierMined.PartialMatchFortTwoToCHasCountableHomeomorphismGroup :=
  not_countable_of_perm
    (fun σ ↦ (HomeoGroups.discreteHomeomorph σ).onePointCongr) OnePoint.some
    OnePoint.coe_injective (fun _ _ ↦ rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp5608
