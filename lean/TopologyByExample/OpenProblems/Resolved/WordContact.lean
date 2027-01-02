/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.MarkedSpace
import TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
import TopologyByExample.Spaces.ContactRigid.Consequences
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# The marked contact topology on words times a projective line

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

/-- TBE-OP-6396. Some homeomorphism has infinite order. -/
public theorem op6396 : HomeomorphismProfile00100110001110001101000 := by
  let X := MarkedContact
    (FinitaryWords.G × projective (AlgebraicClosure ℚ))
    (ProjectiveProduct FinitaryWords.Word (AlgebraicClosure ℚ))
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    MarkedContact.fixed_point (ProjectiveProduct.fixed FinitaryWords.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X, MarkedContact.not_torsion (ProjectiveProduct.infinite_order _ _),
    MarkedContact.compactOpen, inferInstance, inferInstance, inferInstance,
    inferInstance,
    MarkedContact.not_bihomogeneous (ProjectiveProduct.no_swap FinitaryWords.unswappable)⟩

/-- TBE-OP-6430. Every homeomorphism has finite order. -/
public theorem op6430 : HomeomorphismProfile00101110001110001101000 := by
  let X := MarkedContact
    (FinitaryWords.G × projective TorsionAction.F)
    (ProjectiveProduct FinitaryWords.Word TorsionAction.F)
  have : Infinite X := MarkedContact.infinite
  have : HomogeneousSpace X := MarkedContact.homogeneous
  have : CountableHomeomorphismGroup X := MarkedContact.countable_homeo
  have : HomeomorphismFixedPointProperty X :=
    MarkedContact.fixed_point (ProjectiveProduct.fixed FinitaryWords.fixed)
  exact ⟨X, inferInstance, inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits,
    not_abelian_of_fixed_point X,
    MarkedContact.torsion
      (ProjectiveProduct.periodic FinitaryWords.periodic TorsionAction.projective_period),
    MarkedContact.compactOpen, inferInstance, inferInstance, inferInstance,
    inferInstance,
    MarkedContact.not_bihomogeneous (ProjectiveProduct.no_swap FinitaryWords.unswappable)⟩

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
