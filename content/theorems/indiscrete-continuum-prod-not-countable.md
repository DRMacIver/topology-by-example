---
name: "Continuum indiscrete product of a nonempty space is uncountable"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [arg1.empty-space-property, ~result.countable]
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.not_countable_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{\mathfrak{c}}$ is not [countable](../properties/countable.md).

## Proof

It contains an uncountable fibre of cardinality $\mathfrak{c}$. $\blacksquare$
