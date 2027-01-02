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

/-!
# Torsion homeomorphism groups with continuous operations

Use the marked contact topologies of the affine and projective groups over the algebraic
closure of the field with three elements. Only the projective example has the homeomorphism
fixed point property.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.TorsionAction

open TopologyByExample.ContactRigid
open ProjectiveAction (projective)

/-- TBE-OP-6362. The affine line over a countable field of positive characteristic. -/
public theorem op6362 : HomeomorphismProfile00101111101100001101000 := by
  let X := MarkedContact (AffineProfile.affine TorsionAction.F) TorsionAction.F
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := MarkedContact.strongly_two AffineProfile.two
  obtain ⟨hcpt, hmet, hslh, hcdh, hgrp⟩ := excluded X
  exact ⟨X, inferInstance, two, MarkedContact.torsion TorsionAction.affine_period, hcpt,
    inferInstance, inferInstance, hmet,
    inferInstance, MarkedContact.compactOpen,
    MarkedContact.not_fixed_point AffineProfile.free_element, hslh, hcdh, hgrp⟩

/-- TBE-OP-6365. The projective line, where every homeomorphism fixes a point. -/
public theorem op6365 : HomeomorphismProfile00101111101110001101000 := by
  let X := MarkedContact (projective TorsionAction.F) (Option TorsionAction.F)
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have two : StronglyTwoHomogeneousSpace X := MarkedContact.strongly_two ProjectiveAction.two
  obtain ⟨hcpt, hmet, hslh, hcdh, _⟩ := excluded X
  exact ⟨X, inferInstance, two, MarkedContact.torsion TorsionAction.projective_period, hcpt,
    inferInstance, inferInstance, hmet,
    inferInstance, MarkedContact.compactOpen, MarkedContact.fixed_point ProjectiveAction.fixed,
    hslh, hcdh⟩

end TopologyByExample.OpenProblems.Resolved.TorsionAction
