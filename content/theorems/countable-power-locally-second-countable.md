---
name: "Second countability is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-second-countable, result.second-countable]
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.power
---
## Statement

If a [countable power](../operators/countable-power.md) [is locally second countable](../properties/locally-second-countable.md),
then it [is second countable](../properties/second-countable.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[embeds in this neighbourhood](countable-power-neighbourhood-retract.md).
Intersect a countable base of the neighbourhood with the embedded
copy of the power. $\blacksquare$
