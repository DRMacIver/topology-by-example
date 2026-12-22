---
name: Jones chain of the product of the long ray with the compactified strip
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongConeChain
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: the Jones chain of the product of the long ray with the compactified strip
---
## Definition

Let $L$ be the [long ray](../long-ray/index.md), let $M$ be the one-point compactification of $L\times(0,1]$ with new point $\infty$, and let $L\times M$ be their [product](../long-cone-product/index.md). Let
$$H=L\times\{\infty\},\qquad K=\{(x,(x,1)):x\in L\}.$$
These sets are disjoint and closed in $L\times M$. The space is the [Jones chain](../../glossary/jones-chain.md) $J(L\times M,H,K)$. It consists of copies of $L\times M$ indexed by the integers and of two ends $-\infty$ and $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is $T_1$ and [regular](regular.md), and [sequentially compact](sequentially-compact.md). It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It is [not functionally Hausdorff](functionally-hausdorff.md) and [not completely regular](completely-regular.md), because every continuous real function takes the same value at the two ends. It is [not first countable](first-countable.md) and [not separable](separable.md).
