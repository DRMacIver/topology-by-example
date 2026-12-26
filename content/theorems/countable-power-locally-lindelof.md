---
name: "The Lindelöf property is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-lindelof, result.lindelof]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.power
---
## Statement

If a [countable power](../operators/countable-power.md) [is locally Lindelöf](../properties/locally-lindelof.md),
then it [is Lindelöf](../properties/lindelof.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[is a continuous image of this neighbourhood](countable-power-neighbourhood-retract.md).
Pull back an open cover along this surjection and take a countable
subcover of the neighbourhood. Its corresponding members cover the power. $\blacksquare$
