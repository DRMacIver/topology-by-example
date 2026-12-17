---
name: Iliadis absolute of $\beta D(\mathfrak{c})$ times the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IliadisSpaces.IliadisBetaUncountableRationals
  module: TopologyByExample.Spaces.IliadisSpaces
forms:
  subject: the Iliadis absolute of $\beta D(\mathfrak{c})$ times the rationals
---
## Definition

Let $K = \beta D(\mathfrak{c})$ be the [Stone–Čech compactification of a discrete space of cardinality $\mathfrak{c}$](../stone-cech-uncountable/index.md), and form $Y = K \times \mathbb{Q}$. The space is the Iliadis absolute $E(Y)$ of $Y$.

## Description

The space $E(Y)$ is [Hausdorff](../../properties/t2.md), [regular](../../properties/regular.md), [extremally disconnected](../../properties/extremally-disconnected.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [meagre](../../properties/second-category.md), [fails the countable chain condition](../../properties/countable-chain-condition.md), contains a copy of $\beta\mathbb{N}$, and has cardinality strictly greater than $2^{\mathfrak{c}}$.
