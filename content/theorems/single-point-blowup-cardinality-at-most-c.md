---
name: "The single-point indiscrete blow-up and cardinality at most $\\mathfrak{c}$"
kind: transfer
operator: single-point-blowup
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.IndiscreteProducts.blowOne_atMostContinuum
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\hat X$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+1$. The summand $1$ is smaller than the infinite cardinal $\mathfrak{c}$, and for such a summand $\kappa$ one has $\lambda+\kappa \le \mathfrak{c}$ exactly when $\lambda \le \mathfrak{c}$. $\blacksquare$
