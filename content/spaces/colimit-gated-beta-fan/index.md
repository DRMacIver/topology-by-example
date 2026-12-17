---
name: The colimit power of the gated βℕ-fan
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBetaFan.ColimitFan
  module: TopologyByExample.Spaces.GatedBetaFan
forms:
  subject: the colimit power of the gated βℕ-fan
---
## Definition

Let $F$ be the [gated $\beta\mathbb{N}$-fan](../gated-beta-fan/index.md) with apex $a \in F$. For
each $n \in \mathbb{N}$, identify $F^n$ with the subset $X_n$ of sequences $f : \mathbb{N} \to F$
satisfying $f(k) = a$ for all $k \ge n$. The **colimit power of the gated $\beta\mathbb{N}$-fan** is
the direct limit
$$
X = \varinjlim_{n \in \mathbb{N}} F^n = \bigcup_{n \in \mathbb{N}} X_n,
$$
where a subset $U \subseteq X$ is open if and only if $U \cap X_n$ is open in $F^n$ for every $n$.

## Description

As a countable direct limit of finite powers of the compact Hausdorff space $F$ with non-isolated
basepoint $a$, $X$ is [$\sigma$-compact](sigma-compact.md), [Hausdorff](t2.md),
[normal](normal.md), [meagre in itself](second-category.md), [not compact](compact.md),
[separable](separable.md), [connected](connected.md), and
[sequentially discrete](sequentially-discrete.md), of
[cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md) and
[containing a copy of $\beta\mathbb{N}$](contains-beta-nat.md). Because the zeroth coordinate
projection $X \to F$ is a continuous open surjection and $F$ is not locally connected, $X$ is
[not locally connected](locally-connected.md).
