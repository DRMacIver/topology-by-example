---
name: Countable chain of the large gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBig.ChainSpace
  module: TopologyByExample.Spaces.GatedBig
forms:
  subject: the countable chain of the large gated continuum
---
## Definition

Let $K$ be the [large gated continuum](../large-gated-continuum/index.md) with two distinct points $a \ne b \in K$. Form the quotient of $\mathbb{N} \times K$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

This is a [locally compact](../../properties/locally-compact.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space satisfying the [countable chain condition](../../properties/countable-chain-condition.md), containing a copy of $\beta\mathbb{N}$, and of cardinality strictly greater than $2^{\mathfrak{c}}$.
