---
name: "Double-power-continuum indiscrete product has uncountably many homeomorphisms"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.countable-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteHomeo.not_countable
---
## Statement

For nonempty $X$, the homeomorphism group of the [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$ is [uncountable](../properties/countable-homeomorphism-group.md).

## Proof

Over a fixed $x\in X$ every permutation of the fibre, extended by the identity elsewhere, is a homeomorphism, since every open set contains all of the fibre or none of it. The fibre is infinite, so there are uncountably many such permutations. $\blacksquare$
