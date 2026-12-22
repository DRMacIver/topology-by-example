---
name: Countable chain of the pathless circle cone over the Franklin–Rajagopalan–slalom product
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PathlessCircleConeChains.Slalom
  module: TopologyByExample.Spaces.PathlessCircleConeChains
forms:
  subject: the countable chain of the pathless circle cone over the Franklin–Rajagopalan–slalom product
---
## Definition

Let $X$ be the product of the [one-point compactification of the Franklin–Rajagopalan space](../compact-franklin-rajagopalan/index.md) and the [slalom compactum](../slalom-compactum/index.md), and let $K = C_P(X)$ be its [pathless circle cone](../../operators/pathless-circle-cone.md) with apex $a$ and a chosen base point $b \ne a$. Form the quotient of $\mathbb{N} \times K$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

This chain is a [locally compact](locally-compact.md), [$\sigma$-compact](sigma-compact.md), [non-compact](compact.md), [Hausdorff](t2.md), [normal](normal.md), [connected](connected.md), [totally path-disconnected](totally-path-disconnected.md) space of [cardinality $\mathfrak{c}$](cardinality-c.md) that satisfies the [countable chain condition](countable-chain-condition.md) while failing [separability](separable.md), [countable tightness](countable-tightness.md), [complete normality](completely-normal.md), and [local connectedness](locally-connected.md).
