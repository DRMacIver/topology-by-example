/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Maps
public import TopologyByExample.Spaces.VanMill.Powers

/-!
# The complete profiles of van Mill's group and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.VanMill

/-- Finitely many orbits and a torsion homeomorphism group do not imply
countability of that group, even for a connected metrizable space. -/
public theorem counterexample :
    T1Space Carrier ∧ FinitelyManyOrbitsSpace Carrier ∧ TorsionHomeomorphismGroup Carrier ∧
      ¬CountableHomeomorphismGroup Carrier := by
  have : HomogeneousSpace Carrier := HomeoGroups.uniquelyHomogeneous_homogeneous
  exact ⟨inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits, inferInstance,
    uncountable_group⟩

end TopologyByExample.VanMill
