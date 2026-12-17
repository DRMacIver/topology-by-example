---
name: Countable chain of the compact hairy large gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBig.ChainHairySpace
  module: TopologyByExample.Spaces.GatedBig
forms:
  subject: the countable chain of the compact hairy large gated continuum
---
## Definition

Let $H$ be the compact hairy construction with base and fibre both equal to the [large gated continuum](../large-gated-continuum/index.md) $K$. Choose two distinct points $a \ne b$ on the base section of $H$, and form the countable chain obtained from $\mathbb{N} \times H$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

This is a [locally compact](../../properties/locally-compact.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space that [fails the countable chain condition](../../properties/countable-chain-condition.md), contains a copy of $\beta\mathbb{N}$, and has cardinality strictly greater than $2^{\mathfrak{c}}$.
