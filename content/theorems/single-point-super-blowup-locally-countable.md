---
name: "The double-power-continuum single-point blow-up of a nonempty space is not locally countable"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~result.locally-countable, arg1.empty-space-property]
status: lean
lean: TopologyByExample.IndiscreteProducts.superBlow_not_locallyCountable
---
## Statement

If $X$ is nonempty, then its [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$ is not [locally countable](../properties/locally-countable.md).

## Proof

Every neighbourhood of an added point contains all $2^{2^{\mathfrak{c}}}$ added points. $\blacksquare$
