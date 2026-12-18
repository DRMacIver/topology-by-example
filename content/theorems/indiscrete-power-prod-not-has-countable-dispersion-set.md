---
name: "Power-continuum indiscrete product of a nonempty space has no countable dispersion set"
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [arg1.empty-space-property, ~result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.IndiscretePowerProd.not_hasCountableDispersionSet_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{2^{\mathfrak{c}}}$ does not [have a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Removing any countable set from an uncountable indiscrete fibre leaves at least two points, which form a non-singleton connected subset. $\blacksquare$
