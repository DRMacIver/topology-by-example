/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.MarkedSpace
import TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The marked contact topology of a projective square

Any two points can be interchanged, but agreement of first coordinates is an invariant of an
ordered pair.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveMixed

open TopologyByExample.ContactRigid
open ProjectiveAction (projective)

/-- TBE-OP-6400. The projective square in characteristic zero. -/
public theorem op6400 : HomeomorphismProfile00100111001110001101000 := by
  let X := MarkedContact
    (projective (AlgebraicClosure ℚ) × projective (AlgebraicClosure ℚ))
    (ProjectiveProduct (Option (AlgebraicClosure ℚ)) (AlgebraicClosure ℚ))
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    MarkedContact.fixed_point (ProjectiveProduct.fixed ProjectiveAction.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X, MarkedContact.not_torsion (ProjectiveProduct.infinite_order _ _),
    MarkedContact.compactOpen, inferInstance, inferInstance, inferInstance,
    MarkedContact.bihomogeneous (ProjectiveProduct.swap ProjectiveProduct.line_swap),
    MarkedContact.not_strongly_two ProjectiveProduct.not_two⟩

/-- TBE-OP-6434. The projective square in characteristic three. -/
public theorem op6434 : HomeomorphismProfile00101111001110001101000 := by
  let X := MarkedContact
    (projective TorsionAction.F × projective TorsionAction.F)
    (ProjectiveProduct (Option TorsionAction.F) TorsionAction.F)
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    MarkedContact.fixed_point (ProjectiveProduct.fixed ProjectiveAction.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X,
    MarkedContact.torsion
      (ProjectiveProduct.periodic TorsionAction.projective_period TorsionAction.projective_period),
    MarkedContact.compactOpen, inferInstance, inferInstance, inferInstance,
    MarkedContact.bihomogeneous (ProjectiveProduct.swap ProjectiveProduct.line_swap),
    MarkedContact.not_strongly_two ProjectiveProduct.not_two⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
