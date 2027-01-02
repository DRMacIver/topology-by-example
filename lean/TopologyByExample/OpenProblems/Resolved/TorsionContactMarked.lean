/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.Groups.TorsionProfile
import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveProfile
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# Torsion examples with continuous composition

Use the affine and projective actions over the algebraic closure of the
field with three elements. Only the projective example has the homeomorphism
fixed point property.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.TorsionAction

open TopologyByExample.TorsionAction

/-- TBE-OP-6362. The affine example on a countable field of positive characteristic. -/
public theorem op6362 : HomeomorphismProfile00101111101100001101000 := by
  have : Countable F := countable_field
  obtain ⟨t, ht, hp, hc, he, hco⟩ := ContactRigid.marked_action
    (AffineProfile.affine F) F AffineProfile.two AffineProfile.finite_fixed
  obtain ⟨htwo, htor, hnc, hnm, hcnt, hslh, hcdh, hgrp⟩ :=
    properties AffineProfile.two AffineProfile.finite_fixed affine_period hc he
  exact ⟨F, t, htwo, htor, hnc, ht, hp, hnm, hcnt,
    hco, affine_free hc, hslh, hcdh, hgrp⟩

/-- TBE-OP-6365. The projective example with the fixed point property for homeomorphisms. -/
public theorem op6365 : HomeomorphismProfile00101111101110001101000 := by
  have : Countable F := countable_field
  have : NeZero (2 : F) := two_ne
  obtain ⟨t, ht, hp, hc, he, hco⟩ := ContactRigid.marked_action
    (ProjectiveAction.projective F) (Option F) ProjectiveAction.two ProjectiveAction.finite_fixed
  obtain ⟨htwo, htor, hnc, hnm, hcnt, hslh, hcdh, _⟩ :=
    properties ProjectiveAction.two ProjectiveAction.finite_fixed projective_period hc he
  exact ⟨Option F, t, htwo, htor, hnc, ht, hp, hnm, hcnt,
    hco, projective_fixed he, hslh, hcdh⟩

end TopologyByExample.OpenProblems.Resolved.TorsionAction
