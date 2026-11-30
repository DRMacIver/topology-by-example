---
name: An indiscrete space with two points is not T₀
kind: general
status: lean
lean: TopologyByExample.IndiscreteTopology.not_t0Space
concerns:
  properties: [t0]
---
## Statement

A space $X$ with the indiscrete topology, whose only open sets are $\emptyset$
and $X$, and with at least two points, is not [T₀](../properties/t0.md).

## Proof

Let $x \ne y$ be two points of $X$. Every open set containing one of them is $X$,
which contains the other. $\blacksquare$
