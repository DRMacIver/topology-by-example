---
name: "Double-power-continuum indiscrete product of a nonempty space is uncountable"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [arg1.empty-space-property, ~result.countable]
status: lean
lean: TopologyByExample.IndiscreteSuperProd.not_countable_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{2^{2^{\mathfrak{c}}}}$ is not [countable](../properties/countable.md).

## Proof

It contains a fibre of cardinality $2^{2^{\mathfrak{c}}}$. $\blacksquare$
