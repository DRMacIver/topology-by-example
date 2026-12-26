/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.ReducedRationalTree

/-!
# A homogeneous contractible space without local connectedness

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-9275 is realised by the countable tree of rational choices. -/
theorem homogeneous_contractible_not_locallyConnected :
    FrontierMined.Curated100Frontier9275 :=
  ⟨ReducedRationalTree, inferInstance, inferInstance, inferInstance,
    ReducedRationalTree.not_locallyConnected⟩

end TopologyByExample.OpenProblems.Resolved
