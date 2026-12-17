---
name: Colimit power of the large gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBig.ColimitSpace
  module: TopologyByExample.Spaces.GatedBig
forms:
  subject: the colimit power of the large gated continuum
---
## Definition

Let $K$ be the [large gated continuum](../large-gated-continuum/index.md) with a basepoint $x_0 \in K$. The space is the direct limit $\varinjlim_{n \in \mathbb{N}} K^n$ under padding by $x_0$, equipped with the final topology.

## Description

This is a [normal](../../properties/normal.md), [Hausdorff](../../properties/t2.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [meagre](../../properties/second-category.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space satisfying the [countable chain condition](../../properties/countable-chain-condition.md), containing a copy of $\beta\mathbb{N}$, and of cardinality strictly greater than $2^{\mathfrak{c}}$.
