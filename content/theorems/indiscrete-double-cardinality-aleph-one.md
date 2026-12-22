---
name: "The indiscrete double and cardinality $\\aleph_1$"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: cardinality-aleph-one
status: lean
lean: TopologyByExample.IndiscreteProducts.double_alephOne
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) if and only if $X$ does.

## Proof

We have $|X\times I_2|=|X|\cdot 2$. The factor $2$ is not zero and is smaller than the infinite cardinal $\aleph_1$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa = \aleph_1$ exactly when $\lambda = \aleph_1$. $\blacksquare$
