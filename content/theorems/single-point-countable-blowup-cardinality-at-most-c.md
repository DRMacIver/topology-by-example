---
name: "The countable single-point blow-up and cardinality at most $\\mathfrak{c}$"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.IndiscreteProducts.blowCountable_atMostContinuum
---
## Statement

The [countable single-point blow-up](../operators/single-point-countable-blowup.md) $\hat X$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+\aleph_0$. The summand $\aleph_0$ is smaller than the infinite cardinal $\mathfrak{c}$, and for such a summand $\kappa$ one has $\lambda+\kappa \le \mathfrak{c}$ exactly when $\lambda \le \mathfrak{c}$. $\blacksquare$
