/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.Bridge
public import TopologyByExample.OpenProblems.Solutions.Wallace.SemigroupCone

/-!
# A regular countably compact cancellative semigroup with non-countably-compact square, in ZFC

Problem TBE-OP-2335 (Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open
Problem 2.5.3) asks for a ZFC example of a regular `T₁` countably compact cancellative topological
semigroup whose square is not countably compact.

Take the Hausdorff countably compact group topology of Fraga and Rodrigues (arXiv:2608.17317,
preprint) on the free abelian group `G` on the initial ordinal of `𝔠`, and the cone `T` of
elements whose coefficient at the largest coordinate of their support is positive (together
with `0`), with the subspace topology. Every injective sequence in `T` has a subsequence
converging along a free ultrafilter to a basis vector above its coordinates, which lies in `T`,
so `T` is countably compact. In `T × T` the pairs `(x, y)` with `x + y = e_{i₀}`, where `i₀` is
the second element of the index order, form a closed set whose first projection is countable and
infinite. Were `T × T` countably compact, that projection would be a countable countably compact
subset of `G`, hence finite, since in `G` every convergent sequence is eventually constant.

The argument for the square is the agents' own: no published source stating this answer was
found, and it is not claimed as new. The cone is the negative of the cone used by Banakh and
Ravsky (arXiv:1003.5343, Example 3.22).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2335

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A regular `T₁` countably compact cancellative topological semigroup whose square is not
countably compact exists in ZFC. -/
theorem proved : At253ZfcRegularCountablyCompactCancelSemigroupNonCcSquare :=
  continuumOrderedLimitTopology.at253 exists_lt_iic_countable

end TopologyByExample.OpenProblems.Solutions.TbeOp2335
