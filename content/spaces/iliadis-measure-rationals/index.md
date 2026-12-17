---
name: Iliadis absolute of the Lebesgue measure algebra Stone space times the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IliadisSpaces.IliadisMeasureRationals
  module: TopologyByExample.Spaces.IliadisSpaces
forms:
  subject: the Iliadis absolute of the Lebesgue measure algebra Stone space times the rationals
---
## Definition

Let $K$ be the [Stone space of the Lebesgue measure algebra](../measure-algebra-stone-space/index.md), and form the product $Y = K \times \mathbb{Q}$. The space is the Iliadis absolute (Gleason cover) $E(Y)$, realised as the closed subspace of $Y \times \operatorname{Stone}(\operatorname{RO}(Y))$ consisting of pairs $(y, u)$ where $u$ is a Boolean ultrafilter on the complete Boolean algebra $\operatorname{RO}(Y)$ of regular open subsets of $Y$ containing every regular open neighbourhood of $y$.

## Description

Because the projection $\pi : E(Y) \to Y$ is a perfect, irreducible continuous surjection and $E(Y)$ embeds densely into the compact extremally disconnected Stone space of $\operatorname{RO}(Y)$, the space $E(Y)$ is [Hausdorff](../../properties/t2.md), [regular](../../properties/regular.md), [extremally disconnected](../../properties/extremally-disconnected.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [meagre](../../properties/second-category.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), is [non-separable](../../properties/separable.md), contains a copy of $\beta\mathbb{N}$, and has [cardinality at most $2^{\mathfrak{c}}$](../../properties/cardinality-at-most-2-to-c.md).
