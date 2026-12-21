---
name: Splitting compactum under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitChain.Point
  module: TopologyByExample.Spaces.UpperChain.Example
forms:
  subject: the splitting compactum under a Scott chain
---
## Definition

Let $K$ be the [splitting compactum](../split-compactum/index.md).
Take a disjoint copy of the [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$, whose nonempty open sets are the rays
$$
R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\},\qquad n\in\mathbb N.
$$
On $X=K\cup T$ take the open sets to be the open subsets of $T$ together
with the sets $V\cup T$ for $V$ open in $K$. This family is closed under
arbitrary unions and finite intersections. The subspaces $K$ and $T$ have
their original topologies, with $K$ closed and $T$ open.

## Description

The space is [compact](compact.md) and [compactly generated](k2-space.md).
It has [a countable $\pi$-base](countable-pi-weight.md) and
[no isolated points](has-isolated-point.md). It satisfies
[$\alpha_3$](alpha-3.md) and
[contains no copy of $\beta\mathbb N$](contains-beta-nat.md), yet is
[not pseudoradial](pseudoradial.md).
