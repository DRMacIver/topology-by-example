---
name: Splitting compactum with negative tests under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NegativeChain.Space
  module: TopologyByExample.Spaces.NegativeSplit.Chain
forms:
  subject: the splitting compactum with negative tests under a Scott chain
---
## Definition

Let $L$ be the [splitting compactum with negative coordinate tests](../negative-split/index.md).
Adjoin a disjoint copy of the [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$. In $X=L\cup T$ take the open sets to be
the empty set, the rays
$$
R_n=\{\top\}\cup\{m\in\mathbb N:m\ge n\}
$$
and the sets $T\cup V$ for $V$ open in $L$. This family is closed
under finite intersections and arbitrary unions. It induces the
given topologies on $T$ and $L$, with $T$ open and $L$ closed.

## Description

Every nonempty open set contains a ray and hence both a natural
number of the chain and its greatest element.
Thus $X$ is [hyperconnected](hyperconnected.md) and has
[no isolated points](has-isolated-point.md).
It is [compactly generated](k2-space.md) and
[countably tight](countable-tightness.md), while the closed
subspace $L$ prevents [pseudoradiality](pseudoradial.md).
