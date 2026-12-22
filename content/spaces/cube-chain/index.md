---
name: Jones chain of the product of a dense convex set with the continuum cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CubeChain
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: the Jones chain of the product of a dense convex set with the continuum cube
---
## Definition

Let $C\times Q$ be the [product of a dense countably compact convex set with the continuum cube](../dense-convex-cube-product/index.md), where $C$ is a proper subset of $Q$. Fix a point $q\in Q\setminus C$ and let
$$H=C\times\{q\},\qquad K=\{(x,x):x\in C\}.$$
These sets are disjoint and closed in $C\times Q$. The space is the [Jones chain](../../glossary/jones-chain.md) $J(C\times Q,H,K)$. It consists of copies of $C\times Q$ indexed by the integers and of two ends $-\infty$ and $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is $T_1$ and [regular](regular.md), [separable](separable.md) and [countably compact](countably-compact.md). It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It is [not functionally Hausdorff](functionally-hausdorff.md) and [not completely regular](completely-regular.md), because every continuous real function takes the same value at the two ends. It is [not sequentially compact](sequentially-compact.md) and [not first countable](first-countable.md).
