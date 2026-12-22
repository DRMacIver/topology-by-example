---
name: "The continuum indiscrete product of a nonempty space is not locally countable"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~result.locally-countable, arg1.empty-space-property]
status: lean
lean: TopologyByExample.IndiscreteProducts.continuum_not_locallyCountable
---
## Statement

If $X$ is nonempty, then its [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak{c}}$ is not [locally countable](../properties/locally-countable.md).

## Proof

Every neighbourhood of $(x,i)$ contains $\{x\}\times I_{\mathfrak{c}}$, which is uncountable. $\blacksquare$
