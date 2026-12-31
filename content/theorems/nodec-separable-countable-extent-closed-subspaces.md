---
name: 'Closed subspaces of separable nodec spaces of countable extent are separable'
kind: general
concerns:
  properties: [nodec, separable, countable-extent]
status: lean
lean: TopologyByExample.NodecDensity.closed_separable
---
## Statement

In a [separable](../properties/separable.md)
[nodec](../properties/nodec.md) space $X$ of
[countable extent](../properties/countable-extent.md), every closed
subspace is separable.

## Proof

For a closed $F\subseteq X$, the boundary $F\setminus\operatorname{int}F$
is nowhere dense, hence closed discrete by the nodec property, hence
countable. Add to it the intersection of a countable dense set of $X$
with $\operatorname{int}F$. This gives a countable dense set of $F$. $\blacksquare$
