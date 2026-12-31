---
name: 'Locally countable open families in star-Lindelöf $G_\delta$ spaces'
kind: general
concerns:
  properties: [star-lindelof, gdelta-space]
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countable_subfamily
---
## Statement

In a [star-Lindelöf](../properties/star-lindelof.md)
[$G_\delta$ space](../properties/gdelta-space.md), every family
$\mathcal B$ of open sets such that each point has a neighbourhood
meeting only countably many members of $\mathcal B$ has a countable
subfamily with the same union.

## Proof

Write $\bigcup\mathcal B=\bigcup_{n\in\mathbb N}F_n$ with each $F_n$
closed, using the [$G_\delta$ condition](../properties/gdelta-space.md)
on the complement. For each $n$ take a
[countable subfamily covering $F_n$](star-lindelof-locally-countable-cover.md).
The union of these subfamilies is countable and covers
$\bigcup\mathcal B$. $\blacksquare$
