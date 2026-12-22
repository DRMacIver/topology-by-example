---
name: "The countable indiscrete product and cardinality at most $\\mathfrak{c}$"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.IndiscreteProducts.countable_atMostContinuum
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

We have $|X\times I_{\aleph_0}|=|X|\cdot \aleph_0$. The factor $\aleph_0$ is not zero and is smaller than the infinite cardinal $\mathfrak{c}$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa \le \mathfrak{c}$ exactly when $\lambda \le \mathfrak{c}$. $\blacksquare$
