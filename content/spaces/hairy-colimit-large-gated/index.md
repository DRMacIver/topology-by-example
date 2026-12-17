---
name: Iterated hairy colimit of the large gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBig.HairyColimitSpace
  module: TopologyByExample.Spaces.GatedBig
forms:
  subject: the iterated hairy colimit of the large gated continuum
---
## Definition

Let $K$ be the [large gated continuum](../large-gated-continuum/index.md) with basepoint $x_0 \in K$. Form the countable direct limit $\varinjlim_{n \in \mathbb{N}} S_n$ where $S_0 = K$ and $S_{n+1}$ attaches a copy of $K$ at every point of $S_n$ with the compact hairy topology, equipped with the final topology.

## Description

This is a [normal](../../properties/normal.md), [Hausdorff](../../properties/t2.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [meagre](../../properties/second-category.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space that [fails the countable chain condition](../../properties/countable-chain-condition.md), contains a copy of $\beta\mathbb{N}$, and has cardinality strictly greater than $2^{\mathfrak{c}}$.
