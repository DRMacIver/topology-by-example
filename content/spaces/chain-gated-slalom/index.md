---
name: Countable chain of the gated slalom continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedSlalom.ChainSpace
  module: TopologyByExample.Spaces.GatedSlalom
forms:
  subject: the countable chain of the gated slalom continuum
---
## Definition

Let $K$ be the [gated slalom continuum](../gated-slalom-continuum/index.md) with two distinct points $a \ne b \in K$. Form the quotient of $\mathbb{N} \times K$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

The countable chain is [locally compact](../../properties/locally-compact.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), is [non-separable](../../properties/separable.md), contains a copy of $\beta\mathbb{N}$, and has [cardinality $2^{\mathfrak{c}}$](../../properties/cardinality-2-to-c.md).
