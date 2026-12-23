---
name: "The double-power-continuum indiscrete product has no large closed discrete set"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.IndiscreteProducts.no_closedDiscreteContinuum
---
## Statement

No [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak{c}}}}$ has [a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

A closed set containing $(x,i)$ contains $(x,j)$ for every $j$, and a discrete set contains no two indistinguishable points. As the factor has at least two points, the only closed discrete set is empty. $\blacksquare$
