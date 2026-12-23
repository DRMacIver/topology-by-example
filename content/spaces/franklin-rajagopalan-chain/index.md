---
name: Jones chain of the Franklin–Rajagopalan plank
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.FranklinRajagopalanChain.not_completelyRegularSpace)"}
lean:
  type: TopologyByExample.FranklinRajagopalanChain
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md), let $X^*$ be its [one-point compactification](../../operators/one-point-compactification.md) with new point $\infty$, and let $Y=X\times X^*$ be the [product](../franklin-rajagopalan-plank/index.md). Let
$$H=X\times\{\infty\},\qquad K=\{(x,x):x\in X\}.$$
These sets are disjoint and closed in $Y$. The space is the [Jones chain](../../glossary/jones-chain.md) $J(Y,H,K)$. It consists of copies of $Y$ indexed by the integers and of two ends $-\infty$ and $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is $T_1$ and [regular](regular.md), [separable](separable.md) and [sequentially compact](sequentially-compact.md). It is [not functionally Hausdorff](functionally-hausdorff.md) and [not completely regular](completely-regular.md), because every continuous real function takes the same value at the two ends. For the same reason it is [not totally separated](totally-separated.md), although it is [totally disconnected](totally-disconnected.md). It is [not first countable](first-countable.md).

The [upper half of the chain](../half-franklin-rajagopalan-chain/index.md) is totally separated and not completely regular.
