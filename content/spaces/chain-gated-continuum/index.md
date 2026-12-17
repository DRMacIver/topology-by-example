---
name: Countable chain of the gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactChainSpaces.ChainGated
  module: TopologyByExample.Spaces.CompactChainSpaces
forms:
  subject: the countable chain of the gated continuum
---
## Definition

Let $K$ be the [gated continuum](../gated-continuum/index.md) with two distinct points $a \ne b \in K$. Form the quotient of $\mathbb{N} \times K$ (where $\mathbb{N}$ is discrete) by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

Each copy of $K$ embeds as a compact clopen-interior link meeting only its immediate neighbours, so the chain is [locally compact](../../properties/locally-compact.md), [$\sigma$-compact](../../properties/sigma-compact.md), [Hausdorff](../../properties/t2.md), and [non-compact](../../properties/compact.md). It inherits [separability](../../properties/separable.md), [connectedness](../../properties/connected.md), [local connectedness](../../properties/locally-connected.md), [sequential discreteness](../../properties/sequentially-discrete.md), a copy of $\beta\mathbb{N}$, and [cardinality $2^{\mathfrak{c}}$](../../properties/cardinality-2-to-c.md) from $K$.
