---
name: Jones chain of the convex extension of Vaughan's space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConvexVaughanChain
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: the Jones chain of the convex extension of Vaughan's space
---
## Definition

Let $E$ be the [convex extension](../convex-vaughan-extension/index.md) of [Vaughan's space](../vaughan-space/index.md) $V$, which contains $V$ as a [closed subspace](../convex-vaughan-extension/results/vaughan-closed-copy.md). Let $H$ and $K$ be the disjoint sets of points outside the columns of $V$ that are described on the page of $V$. They are [closed in $V$](../vaughan-space/results/h-and-k-closed.md), hence in $E$. The space is the [Jones chain](../../glossary/jones-chain.md) $J(E,H,K)$. It consists of copies of $E$ indexed by the integers and of two ends $-\infty$ and $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is $T_1$ and [regular](regular.md), [first countable](first-countable.md) and [sequentially compact](sequentially-compact.md). It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It is [not functionally Hausdorff](functionally-hausdorff.md) and [not completely regular](completely-regular.md), because every continuous real function takes the same value at the two ends. It is [not separable](separable.md).
