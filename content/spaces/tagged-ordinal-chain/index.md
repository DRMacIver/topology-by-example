---
name: Tagged ordinal layers under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedChain.Space
  module: TopologyByExample.Spaces.UpperChain.Tagged
forms:
  subject: the tagged ordinal layers under a Scott chain
---
## Definition

Let $K$ be the open subspace of the ordinal layers over $\beta\mathbb N$
[obtained by retaining the intervals reached from neighbourhood families](../ordinal-layer-chain/index.md).
Choose a well-order $\le$ of $K$ of the least possible order type.
Take two disjoint copies $A=\{a_x:x\in K\}$ and $B=\{b_x:x\in K\}$,
both disjoint from $K$. In $L=K\cup A\cup B$ a set $U$ is open if

1. $U\cap K$ is open in $K$,
2. $a_x\in U$ implies $x\in U$, and
3. $b_x\in U$ implies $a_y\in U$ for every $y\le x$.

These conditions pass to arbitrary unions and finite intersections.
Thus $K$ is an open subspace and $A$ and $B$ are discrete subspaces.

Adjoin a disjoint [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$. The open sets of $X=L\cup T$ are
$\varnothing$, the rays $R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\}$,
and $V\cup T$ for $V$ open in $L$. This leaves $L$ closed and $T$
open, each with its given topology.

## Description

The specializations between the two sets of tags recover the well-order
of $K$. This forces every homeomorphism to fix $L$ pointwise and gives
a [topological group for the compact-open topology](compact-open-homeo-group.md).
The space is [pseudoradial](pseudoradial.md),
[compactly generated](k2-space.md) and
[countable-dimensional](countable-dimensional.md), and
[contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
