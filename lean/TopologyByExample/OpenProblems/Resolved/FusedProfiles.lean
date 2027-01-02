/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.FusedSpace
import TopologyByExample.Spaces.ContactRigid.Groups.LineActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Homogeneity without interchange on non-Hausdorff T₁ spaces

Use the fused contact topologies on words times a projective line.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

open TopologyByExample.ContactRigid

/-- TBE-OP-6377. The group contains a translation of infinite order. -/
public theorem op6377 : HomeomorphismProfile00100010001110001001000 := by
  let X := FusedContact (AlgebraicClosure ℚ)
  have : Infinite X := FusedContact.infinite
  have : HomogeneousSpace X := FusedContact.homogeneous
  have : HomeomorphismFixedPointProperty X := FusedContact.fixed_point
  exact ⟨X, inferInstance, FusedContact.countable_homeo,
    HomeoGroups.homogeneous_finitelyManyOrbits, not_abelian_of_fixed_point X,
    FusedContact.not_torsion, FusedContact.not_compactOpen,
    inferInstance, FusedContact.not_t2, inferInstance, inferInstance, FusedContact.not_compact,
    inferInstance, FusedContact.not_bihomogeneous, FusedContact.not_slh⟩

/-- TBE-OP-6413. All homeomorphisms have finite order. -/
public theorem op6413 : HomeomorphismProfile00101010001110001001000 := by
  let X := FusedContact TorsionAction.F
  have : Infinite X := FusedContact.infinite
  have : HomogeneousSpace X := FusedContact.homogeneous
  have : HomeomorphismFixedPointProperty X := FusedContact.fixed_point
  exact ⟨X, inferInstance, FusedContact.countable_homeo,
    HomeoGroups.homogeneous_finitelyManyOrbits, not_abelian_of_fixed_point X,
    FusedContact.torsion TorsionAction.projective_period, FusedContact.not_compactOpen,
    inferInstance, FusedContact.not_t2, inferInstance, inferInstance, FusedContact.not_compact,
    inferInstance, FusedContact.not_bihomogeneous, FusedContact.not_slh⟩

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
