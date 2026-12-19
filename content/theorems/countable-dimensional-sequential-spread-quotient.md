---
name: Counting distinguishable points in countable-dimensional sequential spaces of countable spread
kind: general
concerns:
  properties: [sequential, countable-dimensional, countable-spread, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SpreadDimension.sequential_quotient
---
## Statement

Let $X$ be [sequential](../properties/sequential.md),
[countable-dimensional](../properties/countable-dimensional.md) and of
[countable spread](../properties/countable-spread.md).
Its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The quotient is [sequential](kolmogorov-quotient-sequential.md).
Choosing one representative of each class of indistinguishable
points identifies the quotient with a subspace of $X$. Hence it
inherits countable spread. Intersecting a countable cover of $X$
by zero-dimensional subspaces with this subspace also gives a
countable cover by zero-dimensional subspaces, since clopen bases
restrict to clopen bases. Apply the
[$T_0$ bound](countable-dimensional-sequential-spread-t0-continuum.md)
to the quotient. $\blacksquare$
