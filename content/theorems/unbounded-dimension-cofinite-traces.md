---
name: Closed sets with cofinite traces of neighbourhoods force infinite covering dimension
kind: general
concerns: {properties: [finite-dimensional]}
status: lean
lean: TopologyByExample.SpreadClosure.unbounded_of_cofinite
---
## Statement

Suppose $X$ has pairwise disjoint closed sets $(H_i)_{i\in\mathbb N}$
and an infinite set $D$ such that every open neighbourhood of any
one $H_i$ contains all but finitely many points of $D$. Then $X$ is
not [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Any finitely many of these neighbourhoods have a common point since
their union of exceptions in $D$ is finite. Apply the
[closed family obstruction](unbounded-dimension-closed-families.md). $\blacksquare$
