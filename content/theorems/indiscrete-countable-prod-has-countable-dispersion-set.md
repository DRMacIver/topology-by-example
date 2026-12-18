---
name: "Countable indiscrete product has a countable dispersion set iff the space is countable"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~arg1.countable, result.has-countable-dispersion-set]
  - [~result.has-countable-dispersion-set, arg1.countable]
status: lean
lean: TopologyByExample.IndiscreteProd.hasCountableDispersionSet_iff_countable_clause
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ is [countable](../properties/countable.md).

## Proof

Every fibre $\{x\} \times I_{\aleph_0}$ contains connected pairs, so any dispersion set must meet every fibre; hence its projection covers $X$. Conversely, if $X$ is countable then $X \times I_{\aleph_0}$ is countable. $\blacksquare$
