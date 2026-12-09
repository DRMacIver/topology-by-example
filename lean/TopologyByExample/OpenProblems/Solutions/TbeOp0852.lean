/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.Bridge
public import TopologyByExample.OpenProblems.Solutions.Wallace.ParatopologicalCone

/-!
# A Hausdorff countably compact paratopological group that is not a topological group, in ZFC

Problem TBE-OP-0852 (Arhangel'skii–Tkachenko, Open Problem 2.4.1, first part; Guran's question)
asks for a ZFC example of a Hausdorff countably compact paratopological group that is not a
topological group.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

Banakh and Ravsky constructed it under their hypothesis TT; Fraga and Rodrigues observe that their
theorem gives TT in ZFC (their corollary on paratopological groups).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0852

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A Hausdorff countably compact paratopological group that is not a topological group exists. -/
theorem proved : At241ZfcHausdorffCountablyCompactParaNotGroup :=
  continuumOrderedLimitTopology.at241_para

end TopologyByExample.OpenProblems.Solutions.TbeOp0852
