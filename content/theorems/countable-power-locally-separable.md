---
name: "Separability is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-separable, result.separable]
status: lean
lean: TopologyByExample.LocallySeparableSpace.power
---
## Statement

If a [countable power](../operators/countable-power.md) [is locally separable](../properties/locally-separable.md),
then it [is separable](../properties/separable.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[is a continuous image of this neighbourhood](countable-power-neighbourhood-retract.md).
The continuous image of a countable dense subset of the
neighbourhood is dense in the power. $\blacksquare$
