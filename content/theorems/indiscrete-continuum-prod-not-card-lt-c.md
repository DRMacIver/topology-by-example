---
name: "Continuum indiscrete product of a nonempty space does not have cardinality < c"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [arg1.empty-space-property, ~result.cardinality-less-than-c]
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.not_card_lt_continuum_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{\mathfrak{c}}$ does not have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

Its cardinality is at least $\mathfrak{c}$. $\blacksquare$
