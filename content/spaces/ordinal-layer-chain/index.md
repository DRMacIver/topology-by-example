---
name: Ordinal layers over $\beta\mathbb N$ under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalLayerChain.Space
  module: TopologyByExample.Spaces.UpperChain.OrdinalLayers
forms:
  subject: the ordinal layers under a Scott chain
---
## Definition

Let $K$ be the [extension of $\beta\mathbb N$ by ordinal intervals](../ordinal-layers/index.md)
and $T$ a disjoint copy of the [Scott chain](../nat-top-scott/index.md)
on $\mathbb N\cup\{\top\}$. Write
$R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\}$.

Take as open sets of $X=K\cup T$ the empty set, the rays $R_n$, and all
sets $V\cup T$ with $V$ open in $K$. These form a topology since every
ray is contained in every set of the last kind. The two subspaces have
their original topologies, with $K$ closed and $T$ open.

## Description

The chain gives a [countable $\pi$-base](countable-pi-weight.md) and
removes all [isolated points](has-isolated-point.md). The resulting
space is [compactly generated](k2-space.md), [pseudoradial](pseudoradial.md)
and [countable-dimensional](countable-dimensional.md), and still
[contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
