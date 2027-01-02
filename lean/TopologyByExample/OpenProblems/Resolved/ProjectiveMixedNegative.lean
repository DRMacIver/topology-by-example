/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.EscapingSpace
import TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The escaping contact topology of a projective square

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

/-- TBE-OP-6382. The projective square in characteristic zero. -/
public theorem op6382 : HomeomorphismProfile00100011001110001101000 := by
  let X := EscapingContact
    (projective (AlgebraicClosure ℚ) × projective (AlgebraicClosure ℚ))
    (ProjectiveProduct (Option (AlgebraicClosure ℚ)) (AlgebraicClosure ℚ))
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    EscapingContact.fixed_point (ProjectiveProduct.fixed ProjectiveAction.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X,
    EscapingContact.not_torsion (ProjectiveProduct.infinite_order _ _),
    EscapingContact.not_compactOpen, inferInstance, inferInstance, inferInstance,
    EscapingContact.bihomogeneous (ProjectiveProduct.swap ProjectiveProduct.line_swap),
    EscapingContact.not_strongly_two ProjectiveProduct.not_two⟩

/-- TBE-OP-6418. The projective square in characteristic three. -/
public theorem op6418 : HomeomorphismProfile00101011001110001101000 := by
  let X := EscapingContact
    (projective TorsionAction.F × projective TorsionAction.F)
    (ProjectiveProduct (Option TorsionAction.F) TorsionAction.F)
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    EscapingContact.fixed_point (ProjectiveProduct.fixed ProjectiveAction.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X,
    EscapingContact.torsion
      (ProjectiveProduct.periodic TorsionAction.projective_period TorsionAction.projective_period),
    EscapingContact.not_compactOpen, inferInstance, inferInstance, inferInstance,
    EscapingContact.bihomogeneous (ProjectiveProduct.swap ProjectiveProduct.line_swap),
    EscapingContact.not_strongly_two ProjectiveProduct.not_two⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
