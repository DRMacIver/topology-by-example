---
name: "Double-power-continuum indiscrete product of a nonempty space has cardinality > 2^c"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [arg1.empty-space-property, ~result.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.IndiscreteSuperProd.not_card_le_two_pow_continuum_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{2^{2^{\mathfrak{c}}}}$ does not have [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Its cardinality is at least $2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$. $\blacksquare$
