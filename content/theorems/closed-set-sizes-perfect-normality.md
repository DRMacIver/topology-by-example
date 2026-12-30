---
name: 'Normal locally countable $T_1$ spaces whose closed sets are countable or cocountable are perfectly normal'
kind: general
concerns: {properties: [locally-countable, normal, perfectly-normal]}
status: lean
lean: TopologyByExample.Independence.ClosedSizes.perfectlyNormal
---
## Statement

Let $X$ be a [normal](../properties/normal.md)
[locally countable](../properties/locally-countable.md)
[$T_1$](../properties/t1.md) space in which each closed set is
countable or has countable complement. Then $X$ is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

Countable subsets are [$G_\delta$ sets](locally-countable-small-sets-gdelta.md).
Sets with countable complement are $G_\delta$ since points are closed.
Together these cases cover all closed sets. $\blacksquare$
