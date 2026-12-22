---
name: "The indiscrete double and cardinality at most $\\mathfrak{c}$"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.IndiscreteProducts.double_atMostContinuum
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

We have $|X\times I_2|=|X|\cdot 2$. The factor $2$ is not zero and is smaller than the infinite cardinal $\mathfrak{c}$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa \le \mathfrak{c}$ exactly when $\lambda \le \mathfrak{c}$. $\blacksquare$
