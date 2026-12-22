---
name: "When the power-continuum indiscrete product has cardinality $2^{\\mathfrak{c}}$"
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [~result.cardinality-2-to-c, ~arg1.empty-space-property]
  - [~result.cardinality-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, arg1.empty-space-property, result.cardinality-2-to-c]
status: lean
lean: TopologyByExample.IndiscreteProducts.power_powerContinuum
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X\times I_{2^{\mathfrak{c}}}$ has [cardinality $2^{\mathfrak{c}}$](../properties/cardinality-2-to-c.md) if and only if $X$ is nonempty and $|X|\le 2^{\mathfrak{c}}$.

## Proof

We have $|X\times I|=|X|\cdot 2^{\mathfrak{c}}$. For nonempty $X$ this equals $2^{\mathfrak{c}}$ exactly when $|X|\le 2^{\mathfrak{c}}$. $\blacksquare$
