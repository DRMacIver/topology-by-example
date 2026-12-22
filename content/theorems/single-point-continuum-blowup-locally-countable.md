---
name: "The continuum single-point blow-up of a nonempty space is not locally countable"
kind: transfer
operator: single-point-continuum-blowup
clauses:
  - [~result.locally-countable, arg1.empty-space-property]
status: lean
lean: TopologyByExample.IndiscreteProducts.continuumBlow_not_locallyCountable
---
## Statement

If $X$ is nonempty, then its [continuum single-point blow-up](../operators/single-point-continuum-blowup.md) $\hat X$ is not [locally countable](../properties/locally-countable.md).

## Proof

Every neighbourhood of an added point contains all $\mathfrak{c}$ added points. $\blacksquare$
