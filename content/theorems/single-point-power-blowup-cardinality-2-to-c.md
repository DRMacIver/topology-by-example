---
name: "When the power-continuum single-point blow-up has cardinality $2^{\\mathfrak{c}}$"
kind: transfer
operator: single-point-power-blowup
clauses:
  - [~result.cardinality-2-to-c, ~arg1.empty-space-property]
  - [~result.cardinality-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, arg1.empty-space-property, result.cardinality-2-to-c]
status: lean
lean: TopologyByExample.IndiscreteProducts.blowPower_powerContinuum
---
## Statement

The [power-continuum single-point blow-up](../operators/single-point-power-blowup.md) $\hat X$ has [cardinality $2^{\mathfrak{c}}$](../properties/cardinality-2-to-c.md) if and only if $X$ is nonempty and $|X|\le 2^{\mathfrak{c}}$.

## Proof

We have $|\hat X|=|X|+2^{\mathfrak{c}}$ when $X$ is nonempty, and $\hat X$ is empty when $X$ is. For nonempty $X$ this equals $2^{\mathfrak{c}}$ exactly when $|X|\le 2^{\mathfrak{c}}$. $\blacksquare$
