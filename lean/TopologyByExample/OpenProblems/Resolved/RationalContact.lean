/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ContactRigid.EscapingSpace
import TopologyByExample.Spaces.ContactRigid.Groups.LineActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The escaping contact topology of the rational affine group

The homeomorphism group is doubly transitive. All compact sets are finite, so continuous
composition for the compact-open topology would make addition continuous on the affine line. This
contradicts connectedness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.AffineProfile

open TopologyByExample.ContactRigid

/-- TBE-OP-6383. Connected and doubly transitive with discontinuous composition. -/
public theorem op6383 : HomeomorphismProfile00100011101100001101000 := by
  let X := EscapingContact (AffineProfile.affine ℚ) ℚ
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := EscapingContact.strongly_two AffineProfile.two
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_two X, EscapingContact.not_torsion AffineProfile.infinite_order,
    AffineProfile.escaping_not_compactOpen,
    EscapingContact.not_fixed_point AffineProfile.free_element, inferInstance, inferInstance, two⟩

/-- TBE-OP-11653. A countably infinite homeomorphism group can be doubly transitive
on a Hausdorff space. -/
public theorem op11653 : HomeomorphismObstructionRowMUA11653 := by
  let X := EscapingContact (AffineProfile.affine ℚ) ℚ
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  exact ⟨X, inferInstance, inferInstance, not_finite_homeo X, inferInstance,
    EscapingContact.strongly_two AffineProfile.two, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.AffineProfile
