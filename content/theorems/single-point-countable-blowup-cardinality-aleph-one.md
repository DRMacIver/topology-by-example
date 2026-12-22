---
name: "The countable single-point blow-up and cardinality $\\aleph_1$"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.IndiscreteProducts.blowCountable_alephOne
---
## Statement

The [countable single-point blow-up](../operators/single-point-countable-blowup.md) $\hat X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+\aleph_0$. The summand $\aleph_0$ is smaller than the infinite cardinal $\aleph_1$, and for such a summand $\kappa$ one has $\lambda+\kappa = \aleph_1$ exactly when $\lambda = \aleph_1$. $\blacksquare$
