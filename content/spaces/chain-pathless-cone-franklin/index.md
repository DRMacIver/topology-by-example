---
name: Countable chain of the pathless circle cone over the Franklin compactum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PathlessCircleConeChains.Franklin
  module: TopologyByExample.Spaces.PathlessCircleConeChains
forms:
  subject: the countable chain of the pathless circle cone over the Franklin compactum
---
## Definition

Let $K = C_P(F)$ be the [pathless circle cone](../../operators/pathless-circle-cone.md) over the [Franklin compactum](../franklin-compact/index.md), with apex $a$ and a chosen base point $b \ne a$. Form the quotient of $\mathbb{N} \times K$ by identifying $(n, b)$ with $(n + 1, a)$ for every $n \in \mathbb{N}$.

## Description

Joining countably many copies of $C_P(F)$ end to end yields a [locally compact](locally-compact.md), [$\sigma$-compact](sigma-compact.md), [non-compact](compact.md), [Hausdorff](t2.md), [normal](normal.md), [separable](separable.md), [sequential](sequential.md), [connected](connected.md), [totally path-disconnected](totally-path-disconnected.md) space of [cardinality $\mathfrak{c}$](cardinality-c.md) that is [not Fréchet–Urysohn](frechet-urysohn.md), [not completely normal](completely-normal.md), and [not locally connected](locally-connected.md).
