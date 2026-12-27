---
name: "The countable chain condition is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-ccc, result.countable-chain-condition]
status: lean
lean: TopologyByExample.LocallyCCCSpace.power
---
## Statement

If a [countable power](../operators/countable-power.md) [is locally ccc](../properties/locally-ccc.md),
then it [satisfies the countable chain condition](../properties/countable-chain-condition.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[is a continuous image of this neighbourhood](countable-power-neighbourhood-retract.md).
Pairwise disjoint nonempty open sets in the power have pairwise
disjoint nonempty open preimages under this surjection. There can be
only countably many of them. $\blacksquare$
