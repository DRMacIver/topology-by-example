/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.RationalTree

/-!
# A homogeneous contractible example

The contraction of the rational tree coexists with a transitive action
by homeomorphisms and failure of local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- The rational tree witnesses TBE-OP-9275. -/
public theorem op9275 : FrontierMined.Curated100Frontier9275 :=
  ⟨RationalTree, inferInstance, RationalTree.contractible,
    RationalTree.homogeneous, RationalTree.not_locallyConnected⟩

end TopologyByExample.OpenProblems.Resolved
