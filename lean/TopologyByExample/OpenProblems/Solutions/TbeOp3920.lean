/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.Bridge
public import TopologyByExample.OpenProblems.Solutions.Wallace.ParatopologicalCone

/-!
# Hausdorff countably compact paratopological groups need not be topologically periodic

Problem TBE-OP-3920 (Arhangel'skii–Tkachenko, Open Problem 2.4.1, second part) asks whether every
Hausdorff countably compact paratopological group is topologically periodic.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

It is not topologically periodic: for a basis vector `e_j`, the open set `e_j + S` contains no
multiple `n e_j` with `n ≥ 2`. Banakh and Ravsky note this property of any such example (after
their Problem 3.23); the direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3920

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Not every Hausdorff countably compact paratopological group is topologically periodic. -/
theorem disproved : ¬ At241HausdorffCountablyCompactParaTopologicallyPeriodic :=
  continuumOrderedLimitTopology.not_at241_periodic

end TopologyByExample.OpenProblems.Solutions.TbeOp3920
