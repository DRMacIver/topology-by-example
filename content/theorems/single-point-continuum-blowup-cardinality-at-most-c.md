---
name: "The continuum single-point blow-up and cardinality at most $\\mathfrak{c}$"
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.IndiscreteProducts.blowContinuum_atMostContinuum
---
## Statement

The [continuum single-point blow-up](../operators/single-point-continuum-blowup.md) $\hat X$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+\mathfrak{c}$. The summand $\mathfrak{c}$ is at most the infinite cardinal $\mathfrak{c}$, and for such a summand $\kappa$ one has $\lambda+\kappa \le \mathfrak{c}$ exactly when $\lambda \le \mathfrak{c}$. $\blacksquare$
