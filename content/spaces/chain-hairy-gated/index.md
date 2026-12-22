---
name: Countable chain of the compact hairy gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactChainSpaces.ChainHairyGated
  module: TopologyByExample.Spaces.CompactChainSpaces
forms:
  subject: the countable chain of the compact hairy gated continuum
---
## Definition

Let $H$ be the compact hairy construction with base and fibre both equal to the [gated continuum](../gated-continuum/index.md) $K$ (so $H$ is the set $K \times K$ equipped with the compact Hausdorff topology in which every fibre $\{x\} \times (K \setminus \{p\})$ is open). Choose two distinct points $a \ne b$ on the base section $K \times \{p\}$ and form the countable chain obtained from $\mathbb{N} \times H$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

Because $H$ is compact, Hausdorff, connected, locally connected, sequentially discrete, of cardinality $2^{\mathfrak{c}}$, and fails the countable chain condition via the uncountable family of disjoint open punctured fibres $\{x\} \times (K \setminus \{p\})$, the countable chain of $H$ is [locally compact](../../properties/locally-compact.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md), of [cardinality $2^{\mathfrak{c}}$](../../properties/cardinality-2-to-c.md), and [fails the countable chain condition](../../properties/countable-chain-condition.md).
