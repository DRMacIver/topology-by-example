/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CountableClosureRefinement

/-!
# A hereditarily separable sequentially discrete space that is not countably metacompact
(TBE-OP-10252)

Split the real line into levels: for `k ≥ 0` the level `k + 1` is the countable dense set `ℚ + (k +
1) √2`, and level `0` is the rest. The witness is the refined real line
`TopologyByExample.CountableClosureRefinement.Refined` in which the basic neighbourhoods of `x`
contain only points of level at most the level of `x`. It is sequentially discrete. It is
hereditarily separable, since within a single level the neighbourhoods are those of the refined real
line. The sets of points of level at most `n` form a countable open cover. Given a point-finite open
refinement, the members of the refinement containing the points of level `n + 1` cover, near each
such point, all points of level `0` outside a set with countable closure; by the Baire category
theorem some point of level `0` lies in such members for every `n`, and these members are pairwise
distinct for large `n`, contradicting point-finiteness.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10252

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-10252 has a positive answer: the refined real line with levels. -/
theorem curated100Frontier10252 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10252 :=
  ⟨LevelledLine, inferInstance,
    Refined.hereditarilySeparableSpaceOfPieces injective_id level fun _ _ h ↦ h.le,
    Refined.sequentiallyDiscreteSpace injective_id, notCountablyMetacompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10252
