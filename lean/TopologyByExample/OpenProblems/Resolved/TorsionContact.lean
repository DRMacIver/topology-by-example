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

/-!
# Torsion homeomorphism groups with discontinuous composition

Use the escaping contact topologies of the affine and projective groups over the algebraic
closure of the field with three elements. Only the projective example has the homeomorphism
fixed point property. All compact sets are finite, so continuous composition for the compact-open
topology would make addition continuous on the affine line. This contradicts connectedness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.TorsionAction

open TopologyByExample.ContactRigid
open ProjectiveAction (projective)

/-- TBE-OP-6356. The affine line over a countable field of positive characteristic. -/
public theorem op6356 : HomeomorphismProfile00101011101100001101000 := by
  let X := EscapingContact (AffineProfile.affine TorsionAction.F) TorsionAction.F
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := EscapingContact.strongly_two AffineProfile.two
  obtain ⟨hcpt, hmet, hslh, hcdh, hgrp⟩ := excluded X
  exact ⟨X, inferInstance, two, EscapingContact.torsion TorsionAction.affine_period, hcpt,
    inferInstance, inferInstance, hmet,
    inferInstance, AffineProfile.escaping_not_compactOpen,
    EscapingContact.not_fixed_point AffineProfile.free_element, hslh, hcdh, hgrp⟩

/-- TBE-OP-6359. The projective line, where every homeomorphism fixes a point. -/
public theorem op6359 : HomeomorphismProfile00101011101110001101000 := by
  let X := EscapingContact (projective TorsionAction.F) (Option TorsionAction.F)
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := EscapingContact.strongly_two ProjectiveAction.two
  obtain ⟨hcpt, hmet, hslh, hcdh, _⟩ := excluded X
  exact ⟨X, inferInstance, two, EscapingContact.torsion TorsionAction.projective_period, hcpt,
    inferInstance, inferInstance, hmet,
    inferInstance, ProjectiveAction.escaping_not_compactOpen,
    EscapingContact.fixed_point ProjectiveAction.fixed, hslh, hcdh⟩

end TopologyByExample.OpenProblems.Resolved.TorsionAction
