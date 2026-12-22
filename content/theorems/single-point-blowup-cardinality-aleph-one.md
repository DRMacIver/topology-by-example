---
name: "The single-point indiscrete blow-up and cardinality $\\aleph_1$"
kind: transfer
operator: single-point-blowup
rule: iff-all
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.IndiscreteProducts.blowOne_alephOne
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\hat X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+1$. The summand $1$ is smaller than the infinite cardinal $\aleph_1$, and for such a summand $\kappa$ one has $\lambda+\kappa = \aleph_1$ exactly when $\lambda = \aleph_1$. $\blacksquare$
