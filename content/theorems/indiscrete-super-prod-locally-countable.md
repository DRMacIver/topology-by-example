---
name: "The double-power-continuum indiscrete product of a nonempty space is not locally countable"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.locally-countable, arg1.empty-space-property]
status: lean
lean: TopologyByExample.IndiscreteProducts.super_not_locallyCountable
---
## Statement

If $X$ is nonempty, then its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak{c}}}}$ is not [locally countable](../properties/locally-countable.md).

## Proof

Every neighbourhood of $(x,i)$ contains $\{x\}\times I_{2^{2^{\mathfrak{c}}}}$, which is uncountable. $\blacksquare$
