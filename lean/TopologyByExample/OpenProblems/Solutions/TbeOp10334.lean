/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.RationalEndTree

/-!
# A homogeneous ultraconnected space that is not locally path connected (TBE-OP-10334)

The space `TopologyByExample.RationalEndTree` of representatives of the vertices of the tree with
levels indexed by `ℤ` and children labelled by the rationals is homogeneous and ultraconnected,
and not locally path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.RationalEndTree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10334

/-- `TBE-OP-10334` has a positive answer. -/
theorem curated100Frontier10334 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10334 :=
  ⟨RationalEndTree, inferInstance, homogeneousSpace, ultraconnectedSpace,
    not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10334
