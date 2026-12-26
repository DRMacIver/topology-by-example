---
name: "Existence of a countable network is local on countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.locally-countable-network, result.countable-network]
status: lean
lean: TopologyByExample.LocallyCountableNetwork.power
---
## Statement

If a [countable power](../operators/countable-power.md) [locally has a countable network](../properties/locally-countable-network.md),
then it [has a countable network](../properties/countable-network.md).

## Proof

If the power is empty, the conclusion holds. Otherwise choose a point
and a neighbourhood as in the hypothesis. The power
[embeds in this neighbourhood](countable-power-neighbourhood-retract.md).
The traces on the embedded copy of the members of a countable
network form a countable network there. $\blacksquare$
