/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.MarkedSpace
import TopologyByExample.Spaces.ContactRigid.Groups.LineActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The marked contact topology of a projective line

Over the algebraic closure of the rationals every homeomorphism has a fixed point, while the
homeomorphism group is doubly transitive. Its operations are continuous for the compact-open
topology.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles
open TopologyByExample.ProjectiveAction (projective)

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveAction

open TopologyByExample.ContactRigid

/-- TBE-OP-6402. Doubly transitive with fixed points and continuous group operations. -/
public theorem op6402 : HomeomorphismProfile00100111101110001101000 := by
  let X := MarkedContact (projective (AlgebraicClosure ℚ)) (Option (AlgebraicClosure ℚ))
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := MarkedContact.strongly_two ProjectiveAction.two
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_two X, MarkedContact.not_torsion ProjectiveAction.infinite_order,
    MarkedContact.compactOpen,
    MarkedContact.fixed_point ProjectiveAction.fixed, inferInstance, inferInstance, two⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveAction
