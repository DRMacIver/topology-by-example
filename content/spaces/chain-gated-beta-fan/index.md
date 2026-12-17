---
name: Countable chain of the gated $\beta\mathbb{N}$ fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactChainSpaces.ChainGatedFan
  module: TopologyByExample.Spaces.CompactChainSpaces
forms:
  subject: the countable chain of the gated $\beta\mathbb{N}$ fan
---
## Definition

Let $F$ be the [gated $\beta\mathbb{N}$ fan](../gated-beta-fan/index.md), with apex $a$ and a second point $b \ne a$. Form the quotient of $\mathbb{N} \times F$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

This is a [locally compact](../../properties/locally-compact.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [separable](../../properties/separable.md), [connected](../../properties/connected.md), [sequentially discrete](../../properties/sequentially-discrete.md) space of [cardinality $2^{\mathfrak{c}}$](../../properties/cardinality-2-to-c.md) that is [not locally connected](../../properties/locally-connected.md) because $F \setminus \{a, b\}$ embeds as an open subspace containing a non-locally-connected free-ultrafilter fibre.
