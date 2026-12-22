---
name: "The double-power-continuum indiscrete product preserves topological group structures"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.admits-topological-group-structure, result.admits-topological-group-structure]
status: lean
lean: TopologyByExample.IndiscreteProducts.topologicalGroup
---
## Statement

If $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md), then so does its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak{c}}}}$.

## Proof

The open sets of $X\times I$ are the sets $U\times I$ with $U$ open in $X$, so two points with the same first coordinate are indistinguishable, and a bijection of $X\times I$ of the form $(x,i)\mapsto(h(x),\sigma_x(i))$, with $h$ a homeomorphism of $X$ and each $\sigma_x$ a permutation of $I$, is a homeomorphism. Choose a group structure on the set $I$. With the indiscrete topology it is a topological group, and so is its product with a topological group $X$. $\blacksquare$
