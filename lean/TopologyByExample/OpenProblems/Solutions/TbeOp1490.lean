/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.Bridge
public import TopologyByExample.OpenProblems.Solutions.Wallace.ParatopologicalCone

/-!
# A Hausdorff countably compact paratopological group with non-countably-compact square

Problem TBE-OP-1490 (Arhangel'skii–Tkachenko, Open Problem 2.4.4) asks for a ZFC example of a
Hausdorff countably compact paratopological group `G` such that `G × G` is not countably
compact.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

Its square is not countably compact: the antidiagonal `{(g, -g)}` is closed, infinite, and
discrete, since `S ∩ (-S) = {0}`. Banakh and Ravsky note that the square of any such example
fails to be countably compact (after their Problem 3.23); the direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1490

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A Hausdorff countably compact paratopological group whose square is not countably compact
exists. -/
theorem proved : At244HausdorffCountablyCompactParaNonCountablyCompactSquare :=
  continuumOrderedLimitTopology.at244

end TopologyByExample.OpenProblems.Solutions.TbeOp1490
