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
# The marked contact topology of the rational affine group

The homeomorphism group is doubly transitive, and its operations are continuous for the
compact-open topology.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.AffineProfile

open TopologyByExample.ContactRigid

/-- TBE-OP-6401. Connected and doubly transitive with continuous group operations. -/
public theorem op6401 : HomeomorphismProfile00100111101100001101000 := by
  let X := MarkedContact (AffineProfile.affine ℚ) ℚ
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := MarkedContact.strongly_two AffineProfile.two
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_two X, MarkedContact.not_torsion AffineProfile.infinite_order,
    MarkedContact.compactOpen,
    MarkedContact.not_fixed_point AffineProfile.free_element, inferInstance, inferInstance, two⟩

end TopologyByExample.OpenProblems.Resolved.AffineProfile
