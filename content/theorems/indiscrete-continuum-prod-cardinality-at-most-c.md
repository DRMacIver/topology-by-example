---
name: "The continuum indiscrete product and cardinality at most $\\mathfrak{c}$"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.IndiscreteProducts.continuum_atMostContinuum
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak{c}}$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

We have $|X\times I_{\mathfrak{c}}|=|X|\cdot \mathfrak{c}$. The factor $\mathfrak{c}$ is not zero and is at most the infinite cardinal $\mathfrak{c}$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa \le \mathfrak{c}$ exactly when $\lambda \le \mathfrak{c}$. $\blacksquare$
