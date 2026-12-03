---
name: Uncountable closed discrete subspaces obstruct countable extent
kind: general
status: lean
lean: TopologyByExample.not_countableExtent_of_uncountable_closed_discrete
concerns:
  properties: [countable-extent, discrete, countable]
---
## Statement

A space containing an uncountable closed discrete subspace does not have
[countable extent](../properties/countable-extent.md).

## Proof

Let $D \subseteq Y$ be an uncountable closed discrete subspace. Every point of $Y \setminus D$ has the open neighbourhood $Y \setminus D$ missing $D$, and every point $x \in D$ has an open neighbourhood meeting $D$ only in $x$. Thus $D$ has no accumulation point in $Y$, contradicting [countable extent](../properties/countable-extent.md). $\blacksquare$
