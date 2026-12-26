/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Spaces.RationalTree

/-!
# A homogeneous contractible space without local connectedness

The rational tree has one homeomorphism orbit and contracts to a point.
The current label prevents small connected neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- The rational tree witnesses TBE-OP-11479. -/
theorem op11479 : FrontierMined.RankedTriple0892 := by
  have := RationalTree.homogeneous
  have := RationalTree.contractible
  exact ⟨RationalTree, inferInstance, RationalTree.not_locallyConnected,
    HomeoGroups.homogeneous_openOrbits,
    LocalHomotopy.semi_of_weak LocalHomotopy.weak_of_contractible⟩

end TopologyByExample.OpenProblems.Resolved
