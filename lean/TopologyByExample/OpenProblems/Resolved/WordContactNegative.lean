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
# The escaping contact topology on words times a projective line

The word coordinate prevents interchange of some pair, while the projective coordinate controls
periodicity. Every homeomorphism fixes some point.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

open TopologyByExample.ContactRigid
open ProjectiveAction (projective)

/-- TBE-OP-6378. Some homeomorphism has infinite order. -/
public theorem op6378 : HomeomorphismProfile00100010001110001101000 := by
  let X := EscapingContact
    (FinitaryWords.G × projective (AlgebraicClosure ℚ))
    (ProjectiveProduct FinitaryWords.Word (AlgebraicClosure ℚ))
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    EscapingContact.fixed_point (ProjectiveProduct.fixed FinitaryWords.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X,
    EscapingContact.not_torsion (ProjectiveProduct.infinite_order _ _),
    EscapingContact.not_compactOpen, inferInstance, inferInstance, inferInstance,
    inferInstance,
    EscapingContact.not_bihomogeneous (ProjectiveProduct.no_swap FinitaryWords.unswappable)⟩

/-- TBE-OP-6414. Every homeomorphism has finite order. -/
public theorem op6414 : HomeomorphismProfile00101010001110001101000 := by
  let X := EscapingContact
    (FinitaryWords.G × projective TorsionAction.F)
    (ProjectiveProduct FinitaryWords.Word TorsionAction.F)
  have : Infinite X := EscapingContact.infinite
  have : HomogeneousSpace X := EscapingContact.homogeneous
  have : CountableHomeomorphismGroup X := EscapingContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    EscapingContact.fixed_point (ProjectiveProduct.fixed FinitaryWords.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X,
    EscapingContact.torsion
      (ProjectiveProduct.periodic FinitaryWords.periodic TorsionAction.projective_period),
    EscapingContact.not_compactOpen, inferInstance, inferInstance, inferInstance,
    inferInstance,
    EscapingContact.not_bihomogeneous (ProjectiveProduct.no_swap FinitaryWords.unswappable)⟩

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
