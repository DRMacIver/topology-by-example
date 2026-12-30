---
name: 'Countable subsets of locally countable $T_1$ spaces are $G_\delta$ sets'
kind: general
concerns: {properties: [locally-countable, t1, gdelta-points]}
status: lean
lean: TopologyByExample.Independence.gdelta_countable
---
## Statement

In a [locally countable](../properties/locally-countable.md)
[$T_1$](../properties/t1.md) space every countable set is a $G_\delta$.

## Proof

Cover the countable set $A$ by a countable open set $V$, taking one
countable open neighbourhood for each of its points. Remove the
countably many points of $V\setminus A$ one by one. Their singletons
are closed, so $A$ is the intersection of $V$ with countably many
open sets. $\blacksquare$
