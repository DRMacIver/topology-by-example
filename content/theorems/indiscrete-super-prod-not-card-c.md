---
name: "Double-power-continuum indiscrete product of a nonempty space does not have cardinality c"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [arg1.empty-space-property, ~result.cardinality-c]
status: lean
lean: TopologyByExample.IndiscreteSuperProd.not_card_eq_continuum_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{2^{2^{\mathfrak{c}}}}$ does not have [cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

Its cardinality is at least $2^{2^{\mathfrak{c}}} > \mathfrak{c}$. $\blacksquare$
