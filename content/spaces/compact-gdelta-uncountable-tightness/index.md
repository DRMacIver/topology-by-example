---
name: 'A compact $G_\delta$ space of uncountable tightness'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NonseparableTip.Space TopologyByExample.InitialChains.Space
  module: TopologyByExample.Spaces.CompactGDeltaTightness
forms:
  subject: 'the compact $G_\delta$ space of uncountable tightness'
---
## Definition

Let $X$ be the [space of initial chains of an Aronszajn tree](../initial-chains/index.md)
and give $\mathbb N$ the cofinite topology. Adjoin a point $p$ to
$X\times\mathbb N$, keeping the product as an open subspace. A
neighbourhood base at $p$ consists of the sets
$$
\{p\}\cup\bigl((X\setminus\overline A)\times(\mathbb N\setminus F)\bigr)
$$
for countable $A\subseteq X$ and finite $F\subseteq\mathbb N$. Each of
these sets meets the product in an open set. The sets given by $(A,F)$
and $(B,G)$ intersect in the set given by $(A\cup B,F\cup G)$, so this
defines a topology.

## Description

Every neighbourhood of $p$ meets the product, although
[no countable subset of the product accumulates at $p$](countable-tightness.md).
The space is [compact](compact.md) and [$T_1$](t1.md), and
[every closed set is a $G_\delta$](gdelta-space.md).
