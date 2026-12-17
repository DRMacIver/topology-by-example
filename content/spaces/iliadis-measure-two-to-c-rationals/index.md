---
name: Iliadis absolute of the $2^{\mathfrak{c}}$-cube measure algebra Stone space times the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IliadisSpaces.IliadisMeasureTwoToCRationals
  module: TopologyByExample.Spaces.IliadisSpaces
forms:
  subject: the Iliadis absolute of the $2^{\mathfrak{c}}$-cube measure algebra Stone space times the rationals
---
## Definition

Let $K$ be the [Stone space of the measure algebra on $\{0, 1\}^{2^{\mathfrak{c}}}$](../measure-algebra-two-to-c/index.md), and form the product $Y = K \times \mathbb{Q}$. The space is the Iliadis absolute $E(Y)$ of $Y$.

## Description

Like the absolute over the Lebesgue measure algebra, $E(Y)$ is [Hausdorff](../../properties/t2.md), [regular](../../properties/regular.md), [extremally disconnected](../../properties/extremally-disconnected.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [meagre](../../properties/second-category.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), is [non-separable](../../properties/separable.md), and contains a copy of $\beta\mathbb{N}$, but its cardinality exceeds $2^{\mathfrak{c}}$ because it surjects onto $K$.
