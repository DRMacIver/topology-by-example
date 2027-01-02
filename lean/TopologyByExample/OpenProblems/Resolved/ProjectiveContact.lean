/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.EscapingSpace
import TopologyByExample.Spaces.ContactRigid.Groups.LineActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The escaping contact topology of a projective line

Over the algebraic closure of the rationals every homeomorphism has a fixed point, while the
homeomorphism group is doubly transitive. All compact sets are finite, so continuous composition
for the compact-open topology would make addition continuous on the affine line. This contradicts
connectedness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles
open TopologyByExample.ProjectiveAction (projective)

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveAction

open TopologyByExample.ContactRigid

/-- TBE-OP-6384. Doubly transitive with fixed points and discontinuous composition. -/
public theorem op6384 : HomeomorphismProfile00100011101110001101000 := by
  let X := EscapingContact (projective (AlgebraicClosure ℚ)) (Option (AlgebraicClosure ℚ))
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := EscapingContact.strongly_two ProjectiveAction.two
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_two X, EscapingContact.not_torsion ProjectiveAction.infinite_order,
    ProjectiveAction.escaping_not_compactOpen,
    EscapingContact.fixed_point ProjectiveAction.fixed, inferInstance, inferInstance, two⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveAction
