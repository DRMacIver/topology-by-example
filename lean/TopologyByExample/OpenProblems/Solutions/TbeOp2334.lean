/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.Bridge
public import TopologyByExample.OpenProblems.Solutions.Wallace.ParatopologicalCone

/-!
# Hausdorff countably compact paratopological groups need not be left precompact

Problem TBE-OP-2334 (Guran; Arhangel'skii–Tkachenko, Open Problem 2.4.3) asks whether every
Hausdorff countably compact paratopological group is left precompact.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

It is not left precompact: for a finite set `F`, a basis vector `e_i` with `i` above all
coordinates of `F` does not lie in `F + S`. Banakh and Ravsky state that their example is not
left ω-precompact, and Fraga and Rodrigues record the negative answer to Guran's question; the
direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2334

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Not every Hausdorff countably compact paratopological group is left precompact. -/
theorem disproved : ¬ At243GuranHausdorffCountablyCompactParaPrecompact :=
  continuumOrderedLimitTopology.not_at243

end TopologyByExample.OpenProblems.Solutions.TbeOp2334
