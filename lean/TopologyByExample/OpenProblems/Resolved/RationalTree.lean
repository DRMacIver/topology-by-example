/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.RationalTree
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.LocalHomotopy

/-!
# A homogeneous contractible space without local connectedness

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-9275 is realised by the countable tree of rational choices. -/
theorem homogeneous_contractible_not_locallyConnected :
    FrontierMined.Curated100Frontier9275 :=
  ⟨RationalTree, inferInstance, inferInstance, inferInstance, RationalTree.not_locallyConnected⟩

/-- TBE-OP-11479 follows with a single homeomorphism orbit. -/
theorem openOrbits_semiContractible_not_locallyConnected :
    FrontierMined.RankedTriple0892 :=
  ⟨RationalTree, inferInstance, RationalTree.not_locallyConnected,
    HomeoGroups.homogeneous_openOrbits, LocalHomotopy.semi_of_weak
      LocalHomotopy.weak_of_contractible⟩

end TopologyByExample.OpenProblems.Resolved
