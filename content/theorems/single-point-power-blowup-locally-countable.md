---
name: "The power-continuum single-point blow-up of a nonempty space is not locally countable"
kind: transfer
operator: single-point-power-blowup
clauses:
  - [~result.locally-countable, arg1.empty-space-property]
status: lean
lean: TopologyByExample.IndiscreteProducts.powerBlow_not_locallyCountable
---
## Statement

If $X$ is nonempty, then its [power-continuum single-point blow-up](../operators/single-point-power-blowup.md) $\hat X$ is not [locally countable](../properties/locally-countable.md).

## Proof

Every neighbourhood of an added point contains all $2^{\mathfrak{c}}$ added points. $\blacksquare$
