---
name: "Continuum indiscrete product of a nonempty space of cardinality c has cardinality c"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [arg1.empty-space-property, ~arg1.cardinality-c, result.cardinality-c]
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.card_eq_continuum_of_eq_clause
---
## Statement

If $X$ is nonempty and has [cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md), then $X \times I_{\mathfrak{c}}$ has [cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

Both $\mathfrak{c} + \mathfrak{c}$ and $\mathfrak{c} \cdot \mathfrak{c}$ equal $\mathfrak{c}$. $\blacksquare$
