---
name: Marked levels of branch tails
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedBranchLevels.Point
  module: TopologyByExample.Spaces.MarkedBranchLevels
forms:
  subject: the space of marked levels of branch tails
---
## Definition

Take disjoint copies $L_n$ of the [branch tails space](../branch-tails/index.md),
one for each $n\in\mathbb N$, and add distinct points $m_n$ called markers.
A nonempty set $U$ is open if it satisfies the following three conditions.

* $U\cap L_n$ is open in $L_n$ for every $n$.
* If $m_n\in U$ then $U$ contains $m_j$ and all of $L_j$ for every $j\le n$.
* $U$ contains $L_n$ for all sufficiently large $n$.

These conditions persist under nonempty unions and under finite intersections
that are nonempty. Each level has its original topology, since an open set in
one level can be extended by including all other levels and no markers.

## Description

The space has [no infinite discrete subspace](no-infinite-discrete-subspace.md).
It is of [pointwise countable type](pointwise-countable-type.md) but not of
[countable type](countable-type.md).
