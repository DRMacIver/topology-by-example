---
name: 'Continuous maps out of a cofinite layer extension'
kind: general
concerns: {operators: [cofinite-layer], properties: [unique-sequential-limits]}
status: lean
lean: TopologyByExample.CofiniteLayer.constant_of_continuous
---
## Statement

Let $D$ be an infinite set adjoined to a space $X$ as a
[cofinite layer](../operators/cofinite-layer.md). Every continuous map
from $X\cup D$ to a space with [unique sequential limits](../properties/unique-sequential-limits.md)
is constant.

## Proof

Choose a sequence of distinct points of $D$. Each nonempty open set
contains all but finitely many terms, so the sequence converges to
every point of $X\cup D$. Its image under a continuous map converges to
every point of the image. Uniqueness of limits makes these points equal. $\blacksquare$
