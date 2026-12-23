---
name: Upper half of the Jones chain of the Franklin–Rajagopalan plank
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.HalfFranklinRajagopalanChain.not_completelyRegularSpace)"}
lean:
  type: TopologyByExample.HalfFranklinRajagopalanChain
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: the upper half of the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md), let $X^*$ be its [one-point compactification](../../operators/one-point-compactification.md) with new point $\infty$, and let $Y=X\times X^*$ be the [product](../franklin-rajagopalan-plank/index.md). Let
$$H=X\times\{\infty\},\qquad K=\{(x,x):x\in X\}.$$
These sets are disjoint and closed in $Y$. The space is the upper half $J_+(Y,H,K)$ of the [Jones chain](../../glossary/jones-chain.md) of $Y$. It consists of copies of $Y$ indexed by the natural numbers and of one end $+\infty$. Consecutive copies are glued alternately along $H$ and along $K$.

## Description

The space is a closed subspace of the [whole chain](../franklin-rajagopalan-chain/index.md). So it is $T_1$ and [regular](regular.md), and [sequentially compact](sequentially-compact.md). It is also [separable](separable.md). It is [totally separated](totally-separated.md) and [not completely regular](completely-regular.md): the end $+\infty$ and the copy of $H$ in level $0$ are not separated by a continuous real function. It is [not first countable](first-countable.md).
