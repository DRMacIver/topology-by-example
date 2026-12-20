---
name: Nonempty products reflect the Pytkeev property
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.pytkeev, arg1.pytkeev]
  - [~result.pytkeev, arg2.pytkeev]
status: lean
lean: TopologyByExample.PytkeevSpace.factors
---
## Statement

If a nonempty [product](../operators/product.md) $X\times Y$ has
the [Pytkeev property](../properties/pytkeev.md), so does each factor.

## Proof

For $y\in Y$ the subspace $X\times\{y\}$ is homeomorphic to $X$.
Thus $X$ inherits the property by [heredity](pytkeev-subspaces.md).
Fixing a point of $X$ gives the other factor. $\blacksquare$
