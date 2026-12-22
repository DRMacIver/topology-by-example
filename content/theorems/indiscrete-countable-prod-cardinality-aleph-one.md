---
name: "The countable indiscrete product and cardinality $\\aleph_1$"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.IndiscreteProducts.countable_alephOne
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) if and only if $X$ does.

## Proof

We have $|X\times I_{\aleph_0}|=|X|\cdot \aleph_0$. The factor $\aleph_0$ is not zero and is smaller than the infinite cardinal $\aleph_1$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa = \aleph_1$ exactly when $\lambda = \aleph_1$. $\blacksquare$
