---
name: "The indiscrete double has no large closed discrete set"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.IndiscreteProducts.double_no_closedDiscreteContinuum
---
## Statement

No [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

A closed set containing $(x,i)$ contains $(x,j)$ for every $j$, and a discrete set contains no two indistinguishable points. As the factor has at least two points, the only closed discrete set is empty. $\blacksquare$
